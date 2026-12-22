# Setup e uso operativo — TerrainTechDemo

## Prerequisiti

- CMake 3.22.1 o superiore; build obbligatoria a 64 bit.
- Windows: Visual Studio 2026 con toolset MSVC v145 e componente CMake. Le librerie `godot-cpp` precompilate richieste sono `libgodot-cpp.windows.editor.x86_64.lib` e `libgodot-cpp.windows.template_release.x86_64.lib`.
- Linux: CLion con toolchain CMake oppure GCC/Clang e CMake da terminale. Librerie `godot-cpp` precompilate: `libgodot-cpp.linux.template_debug.x86_64.a` e `libgodot-cpp.linux.template_release.x86_64.a`.
- `godot-cpp` è un checkout esterno nella directory superiore a `TerrainTechDemo` (default `../../godot-cpp` rispetto a `build/`) o indicato con `THEWORLD_GODOT_CPP_DIR`.
- Per compilare PROJ serve `sqlite3`: su Windows in `DipendenzeEsterne\sqlite3.exe` oppure nel `PATH`; su Linux installare il pacchetto `sqlite3`.
- Per eseguire l'editor Godot serve il binario Godot (default `../godot/bin/...` rispetto a `TerrainTechDemo` oppure `GODOT_BIN`).
- I submodule applicativi e le dipendenze esterne devono essere presenti nelle directory sorelle previste da `build/CMakeLists.txt` (`TheWorld_Utils`, `TheWorld_MapManager`, `TheWorld_GDN_Viewer`, `TheWorld_Viewer`, `TheWorld_Utils_UnitTest`, `TheWorld_MapManager_UnitTest`, `eigen`, `GSL`, `jsoncpp`, `plog`, `PROJ`, `cmake`).

## Build Linux

```bash
cmake -S build -B build/out/cmake-linux -DCMAKE_BUILD_TYPE=Debug
cmake --build build/out/cmake-linux --target TerrainTechDemo --parallel
ctest --test-dir build/out/cmake-linux --output-on-failure
```

Per la Release usare `-DCMAKE_BUILD_TYPE=Release`. È possibile usare un altro generatore CMake (per esempio Ninja) purché la build resti in una directory separata da `build/`.

## Build Windows (Visual Studio 2026 / MSVC)

Da PowerShell:

```powershell
cmake -S .\build -B .\build\out\cmake -A x64
cmake --build .\build\out\cmake --config Debug --target TerrainTechDemo --parallel
ctest --test-dir .\build\out\cmake -C Debug --output-on-failure
```

Per la Release usare `--config Release` e `-C Release`. In CLion configurare `build/CMakeLists.txt` come file CMake del progetto e scegliere Debug o Release.

La solution `build/TerrainTechDemo.sln` e i file `.vcxproj` sono allineati a CMake nelle configurazioni (`Debug|x64` e `Release|x64`), opzioni MSVC, definizioni, include/link e sorgenti; tutti i progetti, inclusi `jsoncpp` e `proj`, vengono costruiti nelle configurazioni `x64`.

## Output, deploy e variabili CMake

Le librerie vengono generate in `build/x64` (o nella directory impostata da `THEWORLD_LIB_DIR`):

- Windows: `TheWorld_GDN_Viewer.dll`, `TheWorld_MapManager.dll`, `TheWorld_Utils.dll` (con suffisso `_d` in Debug).
- Linux: `TheWorld_GDN_Viewer.so`, `TheWorld_MapManager.so`, `TheWorld_Utils.so` (con suffisso `_d` in Debug; `RPATH=$ORIGIN`).

Dopo il link CMake copia automaticamente le librerie correnti in `TheWorld_Viewer/TheWorld/addons/twviewer/native`.

| Variabile CMake | Significato |
|---|---|
| `THEWORLD_EXTERNAL_ROOT` | Directory che contiene i progetti sorelle e le dipendenze esterne (default: root di `TerrainTechDemo`) |
| `THEWORLD_GODOT_CPP_DIR` | Checkout di `godot-cpp` (default: `../../godot-cpp` rispetto a `build/`) |
| `THEWORLD_GODOT_CPP_LIB_DIR` | Directory delle librerie precompilate `godot-cpp` |
| `THEWORLD_GODOT_CPP_DEBUG_LIB` / `THEWORLD_GODOT_CPP_RELEASE_LIB` | Percorsi espliciti delle librerie `godot-cpp` Debug/Release |
| `THEWORLD_LIB_DIR` | Directory di output delle librerie (default: `build/x64`) |
| `THEWORLD_DEPLOY_NATIVE` | Abilita/disabilita la copia nell'addon (`ON` di default) |
| `THEWORLD_NATIVE_DIR` | Destinazione del deploy (default: `TheWorld_Viewer/TheWorld/addons/twviewer/native`) |

Per disabilitare la copia: `-DTHEWORLD_DEPLOY_NATIVE=OFF`.

## Configurazione degli asset



## Avvio dell'editor e del gioco

Da `TerrainTechDemo`:

- Linux: `./scripts/startEditor.sh` avvia l'editor; `./scripts/startEditor.sh noedit` esegue il gioco; `./scripts/startEditor.sh noedit noproject` avvia Godot senza caricare il progetto.
- Linux (template): `./scripts/startTemplateDebug.sh` e `./scripts/startTemplateRelease.sh` eseguono il progetto con i binari template e i parametri `--WorldDepthQuads`/`--WorldCacheQuads` predefiniti.
- Windows: `scripts\!startEditor.bat` (con `noedit` per il gioco), `scripts\!startTemplateDebug.bat`, `scripts\!startTemplateRelease.bat`.
- Gli script `startEditor*.sh` copiano le `.so` presenti in `build/x64` nella cartella `native` dell'addon e scrivono il log in `TheWorld_Viewer/godot_log.txt`.
- `GODOT_BIN` sovrascrive l'eseguibile Godot; in alternativa deve esistere il binario di default in `../godot/bin`.

Il progetto Godot attivo è `TheWorld_Viewer/TheWorld` (Godot 4.8, Forward Plus), con scena principale `res://StartingScene.tscn`.

## Configurazione dei dati MapManager

`TheWorld_MapManager.json` deve trovarsi accanto alla libreria `TheWorld_MapManager` (cartella `native` dell'addon) e contiene:

```json
{
  "DataPathWin": "D:\\TheWorld\\TerrainTechDemo\\TheWorld_MapManager\\Data",
  "DataPathLinux": "$HOME/Devel/TerrainTechDemo/TheWorld_MapManager/Data"
}
```

`TheWorld_MapManager` legge `DataPathWin` su Windows e `DataPathLinux` su Linux; le variabili d'ambiente (`$HOME`, `${HOME}`, `%USERPROFILE%`, ...) vengono espanse e i percorsi relativi sono risolti rispetto alla cartella del JSON. Le chiavi `DataPath` legacy restano supportate come fallback.

La directory `TheWorld_MapManager/Data` contiene `Conf/DBJson.json`, `Conf/DBSQLLite.json`, `DBJson/`, `DBSqlite/`, `Cache/`, `SQL/` e gli script di supporto. Per cambiare mappa aggiornare `Data/Conf/DBJson.json` e i file referenziati, come descritto in `TheWorld_MapManager/Data/readme.txt`.

Per i test, `TheWorld_MapManager_UnitTest` copia automaticamente `TheWorld_MapManager.json` dalla cartella `native` dell'addon in `build/x64`.

## Test

```bash
# Linux
ctest --test-dir build/out/cmake-linux --output-on-failure

# Eseguire solo un progetto
ctest --test-dir build/out/cmake-linux -R '^TheWorld_Utils_UnitTest$' --output-on-failure
ctest --test-dir build/out/cmake-linux -R '^TheWorld_MapManager_UnitTest$' --output-on-failure
```

Su Windows aggiungere `-C Debug` (o `-C Release`). I test nativi usano `cmake/PortableTest.h`. `TheWorld_MapManager_UnitTest` include `TestMethodAddAndEraseWD1..3`, che modificano dati MapManager e richiedono un database configurato e **disposable**; `TestMethodCreateWD` non dipende dal database.

## Dipendenze di terze parti e aggiornamenti

`eigen`, `GSL`, `jsoncpp`, `plog` e `PROJ` sono submodule di terze parti in sola lettura: non vanno modificati né aggiornati automaticamente. `../godot` e `../godot-cpp` sono checkout esterni condivisi: non modificarli e non ricompilare `godot-cpp` salvo richiesta esplicita.

## Script di supporto

La cartella `scripts/` contiene script Linux (`.sh`) e Windows (`.bat`/`.cmd`) duplicati: avvio editor/template, stato Git/branch/tag, commit/push collettivo. Gli script di commit collettivo usano `git add *` e iterano più repository: non usarli senza autorizzazione esplicita per tutti i progetti coinvolti; vedere `AGENTS.md` per la sequenza corretta tra submodule e root.
