# Architettura — TerrainTechDemo

## Panoramica

`TerrainTechDemo` è un superprogetto C++20 che ospita un viewer di terreno 3D per Godot 4 e i relativi moduli nativi. Il superprogetto non contiene codice applicativo proprio: orchestra la build CMake dei submodule, gli script di avvio e la documentazione; il programma eseguibile è il progetto Godot `TheWorld_Viewer/TheWorld`, che carica l'estensione GDExtension `TheWorld_GDN_Viewer` e le librerie condivise `TheWorld_MapManager` e `TheWorld_Utils`.

I componenti sono mantenuti in repository Git separati (submodule), con dipendenze a strati: utilità di base → gestione dati/mappa → binding Godot → progetto Godot.

## Mappa dei repository

| Componente / percorso | Tipo | Responsabilità | Dipendenze |
|---|---|---|---|
| `build/CMakeLists.txt` | Configurazione CMake | Entry point della build: valida prerequisiti, aggiunge i sotto-progetti e definisce il deploy delle librerie | Tutti i submodule e `godot-cpp` esterno |
| `TheWorld_Utils/` | Libreria condivisa C++20/C11 | Tipi e utility comuni: buffer, half float, tempo, profiler, `WorldModifier`, `TerrainEditValues`, parametri e portabilità | `GSL`, `plog`, `eigen` (read-only) |
| `TheWorld_MapManager/` | Libreria condivisa C++20/C11 | Persistenza e gestione dei dati del mondo: `MapManager`, `WorldDefiner`, interfaccia DB con backend JSON e SQLite, cache e hash delle texture; include amalgama SQLite e shapelib | `TheWorld_Utils`, `jsoncpp`, `PROJ` (read-only), librerie di sistema |
| `TheWorld_GDN_Viewer/TheWorld_GDN_Viewer/` | GDExtension C++20 | Binding Godot 4, nodi `GDN_TheWorld_*`, viewer 3D e mappa 2D, quadtree/chunk/LOD, mesh cache, collisioni, camera, editing, HUD, client bridge verso MapManager | `TheWorld_Utils`, `TheWorld_MapManager`, `jsoncpp`, `godot-cpp` esterno |
| `TheWorld_Viewer/TheWorld/` | Progetto Godot 4.8 | Scena principale `StartingScene.tscn` → `Main.tscn`, script GDScript, plugin/addon `twviewer`, `compass`, `debug_running_game`, shader, materiali, modelli e asset | Librerie native in `addons/twviewer/native` |
| `TheWorld_Viewer/TheWorld/addons/twviewer/` | Addon Godot | Plugin `twviewer_plugin.gd`, tipo custom `TWViewer` (`tw_viewer.gd`), costanti, HUD/info panel, editor integration, shader e materiali | Nodi GDExtension e scena Godot |
| `TheWorld_Utils_UnitTest/` | Test nativi | Eseguibile CTest per `TheWorld_Utils` (`NamedDataBufferTest`, `HalfFloatTest`, `Uint16HeightFloatTest`) | `TheWorld_Utils` |
| `TheWorld_MapManager_UnitTest/` | Test nativi | Eseguibile CTest per `TheWorld_MapManager` (`WorldDefiner` e operazioni MapManager) | `TheWorld_MapManager`, `TheWorld_Utils` |
| `TheWorld_Viewer/index.html` | Demo web autonoma | Piccola pagina HTML/Canvas indipendente (non usa la build C++) | Nessuna |

Directory e repository in sola lettura: `eigen`, `GSL`, `jsoncpp`, `plog`, `PROJ` (submodule) e i checkout esterni `../godot`, `../godot-cpp`.

## Build e deploy

- Entry point: `build/CMakeLists.txt` (non esiste un `CMakeLists.txt` nella root). Richiede una directory di build separata per non sporcare `TerrainTechDemo.sln`.
- Requisiti verificati in configurazione: Windows MSVC 64-bit oppure Linux; CMake 3.22.1+; directory sorelle/include di `GSL`, `plog`, `TheWorld_Utils`, `TheWorld_MapManager`, `eigen`, `jsoncpp` e `PROJ`; due librerie precompilate `godot-cpp` (Debug ed editor/release) in `godot-cpp/bin`.
- Moduli aggiunti dal root: `cmake/jsoncpp` (target `lib_json`), `cmake/proj` (target `proj`), `TheWorld_Utils`, `TheWorld_MapManager`, `TheWorld_Utils_UnitTest`, `TheWorld_MapManager_UnitTest` e target `TheWorld_GDN_Viewer` (sorgenti elencate esplicitamente in `build/CMakeLists.txt`).
- Target aggregato `TerrainTechDemo`: dipende da `TheWorld_GDN_Viewer`, `TheWorld_MapManager`, `TheWorld_Utils`, `jsoncpp_static`, `proj`, `TheWorld_Utils_UnitTest` e `TheWorld_MapManager_UnitTest`.
- Librerie prodotte in `${THEWORLD_LIB_DIR}` (default `build/x64`): `TheWorld_GDN_Viewer`, `TheWorld_MapManager`, `TheWorld_Utils`, con suffisso `_d` in Debug su Windows e Linux; su Linux `RPATH`/`INSTALL_RPATH` sono `$ORIGIN`.
- Deploy post-build: copia le tre librerie correnti in `TheWorld_Viewer/TheWorld/addons/twviewer/native` (controllabile con `THEWORLD_DEPLOY_NATIVE` e `THEWORLD_NATIVE_DIR`). `TheWorld_GDN_Viewer` ha `DEBUG_POSTFIX "_d"` e output senza prefisso `lib`.
- GDExtension: `TheWorld_Viewer/TheWorld/addons/twviewer/native/twmain.gdextension` dichiara `entry_symbol = "tw_main_library_init"`, `compatibility_minimum = 4.3` e librerie Windows/Linux x86_64 Debug/Release; le dipendenze runtime includono MapManager, Utils, il JSON di configurazione di MapManager e il JSON di GDN Viewer.
- `build/CMakeLists.txt` imposta anche i test CTest tramite i `CMakeLists.txt` dei due progetti UnitTest; `cmake/PortableTest.h` fornisce l'harness portabile `TEST_CLASS`/`TEST_METHOD`/`Assert`.

## Flusso runtime

1. **Avvio Godot**: `project.godot` imposta `StartingScene.tscn` come scena principale, Forward Plus e gli autoload `Globals` e `CacheCleaner`; gli addon abilitati includono `twviewer`.
2. **Plugin e scena**: il plugin `twviewer` registra il tipo custom `TWViewer` (`tw_viewer.gd`). `Main.tscn` compone il nodo viewer, UI, giocatore, ambiente e oggetti; lo script `main.gd` collega la visibilità dello script `World_Main` alla scena.
3. **Inizializzazione GDExtension**: Godot carica `TheWorld_GDN_Viewer` tramite `twmain.gdextension`; `register_types.cpp` esporta `tw_main_library_init`, registra al livello `MODULE_INITIALIZATION_LEVEL_SCENE` le classi `GDN_TheWorld_Globals`, `GDN_TheWorld_Viewer`, `GDN_TheWorld_MainNode`, `GDN_TheWorld_Camera`, `GDN_TheWorld_Quadrant`, `GDN_TheWorld_Edit` (con overlay), `GDN_TheWorld_MapModder`, `GDN_TheWorld_Drawer`, `GDN_TheWorld_Gizmo3d`, `GDN_TheWorld_HudControls`, le classi della mappa 2D (`GDN_TheWorld_MapViewer`, `MapViewportContainer`, `MapViewport`, `Map`, `MapCamera` e relative override) e gli helper `SegmentLine3D`, `DynamicTrail3D`, `DynamicTube3D`.
4. **Nodo principale e stato globale**: `GDN_TheWorld_MainNode` è il nodo di coordinamento (`GDN_TW_Main`), crea e collega `GDN_TheWorld_Globals` e il viewer. `GDN_TheWorld_Globals` mantiene stato applicativo (`TheWorldStatus`), parametri di performance, livello di debug/log via `plog`, configurazione e il client `GDN_TheWorld_Globals_Client` che inoltra le richieste al MapManager attraverso `ClientServer`.
5. **Viewer 3D**: `GDN_TheWorld_Viewer` gestisce il mondo a quadranti e alberi quadtree (`WorldQuadrantsMap`), i chunk e il loro LOD, la `MeshCache`, i materiali/shader, la camera e la modalità editing; riceve dal MapManager i buffer di quadranti e texture e richiama operazioni come `MapManagerGetQuadrantBuffer`, `MapManagerSync`, `MapManagerDeployWorld`/`Level`, `MapManagerUploadQuadrantBuffer`, `MapManagerUploadTextureRects` e `MapManagerCheckTextureRects`. La mappa 2D usa `GDN_TheWorld_Map` e le sue viste/override per visualizzare e modificare i quadranti.
6. **Dati e persistenza**: `TheWorld_MapManager` legge prima `TheWorld_MapManager.json` accanto alla libreria (percorsi `DataPathWin`/`DataPathLinux`, espansione variabili d'ambiente, fallback `DataPath`). `DBFactory` seleziona `DBJson` o `DBSQLLite`; `Data/Conf/DBJson.json` e `Data/Conf/DBSQLLite.json` scelgono rispettivamente directory JSON, nome mappa e file SQLite. `MapManager` espone vertici dei quadranti, intervalli, cache, texture e `WorldDefiner` (elevator/depressor/flattener) al viewer; i dati risiedono in `TheWorld_MapManager/Data/{DBJson,DBSqlite,Cache,Conf,SQL}`.
7. **Editing e collisioni**: `GDN_TheWorld_Edit` e `GDN_TheWorld_MapModder` gestiscono overlay e modifiche in editor/gioco; `Collider`, `Chunk` e `QuadTree` mantengono le rappresentazioni di collisione e il livello di dettaglio.

## Configurazione dati

- `TheWorld_Viewer/TheWorld/addons/twviewer/native/TheWorld_MapManager.json`: configurazione letta da MapManager e copiata anche nella directory di build dal test `TheWorld_MapManager_UnitTest`.
- `TheWorld_GDN_Viewer/_must_be_copied_in_the_bin_folder_as_TheWorld_GDN_Viewer.json` (nell'addon come `native/TheWorld_GDN_Viewer.json`): impostazioni GDN come `GroundTexturesDir`.
- `TheWorld_MapManager/Data/Conf/DBJson.json` e `DBJson/<MapName>.json`: mappa e parametri (`MapName`, `GrowingBlockVertexNumberShift`, `GridStepInWU`, `HeightsFormatInQuadrantBuffer`).
- `TheWorld_MapManager/Data/Conf/DBSQLLite.json` e `Data/DBSqlite/*.db`: backend SQLite e database di mappa.

## Note architetturali

- Il progetto mantiene due flussi di build per i moduli nativi: CMake e i file Visual Studio `.vcxproj`/`.sln`, allineati su configurazioni `Debug|x64`/`Release|x64`, opzioni MSVC, definizioni, include, librerie e liste sorgenti; ogni modifica va mantenuta coerente in entrambi.
- `TheWorld_GDN_Viewer` include anche `gdlibrary.cpp` come residuo del vecchio binding Godot 3/GDNative, non usato dal target CMake.
- Le librerie di terze parti dentro il repository non sono soggette a modifiche: vanno trattate come dipendenze esterne read-only.
