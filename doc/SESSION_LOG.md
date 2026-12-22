# SESSION LOG — TerrainTechDemo

Archivio cronologico append-only delle sessioni e degli sviluppi.

## 2026-12-22 11:02 — Creazione AGENTS.md e documenti standard

- Aggiunti `AGENTS.md`, `doc/ARCHITETTURA.md`, `doc/STATO.md`, `doc/SESSION_LOG.md` e `doc/SETUP.md`.
- Documentata la struttura multi-repository, la sequenza commit/merge/push tra submodule e superprogetto, il vincolo di sola lettura su `../godot`, `../godot-cpp` e sui submodule `eigen`, `GSL`, `jsoncpp`, `plog`, `PROJ`.
- Verifiche: solo documentazione, nessuna build o test eseguito.
- Commit: modifiche non committate, in attesa di autorizzazione; branch di lavoro `docs/agents-e-documenti-standard`.

## 2026-12-22 11:36 — Encoding UTF-8, fine riga LF e regole editor

- Aggiunti `.gitattributes` (normalizzazione LF, eccezioni CRLF per `.bat`/`.cmd`/`.sln`/`.vcxproj`, binari espliciti) e `.editorconfig` in `TerrainTechDemo`, `TheWorld_Utils`, `TheWorld_MapManager`, `TheWorld_GDN_Viewer`, `TheWorld_Viewer`, `TheWorld_Utils_UnitTest` e `TheWorld_MapManager_UnitTest`; i due `.gitattributes` preesistenti di MapManager e UnitTest sono stati allineati.
- Convertiti da Windows-1252 a UTF-8 `GDN_TheWorld_Viewer.cpp`, `GDN_TheWorld_Viewer.h` e `QuadTree.cpp` in `TheWorld_GDN_Viewer`.
- Aggiunto `/utf-8` agli opzioni MSVC del target `TheWorld_GDN_Viewer` in `build/CMakeLists.txt` e nelle configurazioni del relativo `.vcxproj`.
- Verifiche: configure e build Linux Debug di `TerrainTechDemo` riusciti; `TheWorld_Utils_UnitTest_d` 3/3 test passati. Test `TheWorld_MapManager_UnitTest` non eseguiti (richiedono database disposable).
- Commit: modifiche non committate sui branch `chore/encoding-e-line-endings`, in attesa di autorizzazione.

## 2026-12-22 11:41 — Allineamento solution e progetti Visual Studio a CMake

- Riscritta `build/TerrainTechDemo.sln` con sole configurazioni `Debug|x64` e `Release|x64`; tutti i progetti (inclusi `jsoncpp` e `proj`) ora hanno `ActiveCfg` e `Build.0` per entrambe; aggiunte le dipendenze di `TheWorld_MapManager_UnitTest` da `TheWorld_MapManager` e `TheWorld_Utils`.
- Rimossi `Win32` e `DebugOptimized` da tutti i `.vcxproj`; allineate le opzioni MSVC a `/W3 /sdl /permissive- /Zc:__cplusplus /utf-8` (aggiunto `/utf-8` anche a `Utils`, `MapManager` e UnitTest nei rispettivi `CMakeLists.txt`), definizioni `UNICODE`/`_UNICODE`, runtime library, include e dipendenze; i due UnitTest sono ora eseguibili Console (`Application`) con `PortableTest.h` via `..\cmake`.
- Verifiche: file XML validi; riconfigurazione e build Linux Debug di `TerrainTechDemo` riuscite; `TheWorld_Utils_UnitTest_d` 3/3 test passati. Build Windows/Visual Studio non eseguita.

## 2026-12-22 15:21 — Fix click pannelli UI di edit su Linux

- Corretto `TheWorld_GDN_Viewer/GDN_TheWorld_Edit.cpp`: rimosso l'uso di `typeid(T).name()` in `createControl` (su GCC/Clang restituisce il nome mangled) e usato `control->get_class()`; allineati i confronti in `voidSignalManager` a `"Button"` per i toggle delle sezioni (Terrain Info, Server Info, Noise/Terrain Generation, Terrain Blending, Quadrant Texture Edit).
- Verifiche: build Linux Debug di `TerrainTechDemo` riuscita; `TheWorld_Utils_UnitTest` 1/1 (3/3 test interni) passato; test `TheWorld_MapManager_UnitTest` non eseguiti (richiedono database disposable). Verifica manuale del click nell'editor non eseguita.
- Commit: modifiche non committate sui branch `fix/click-pannelli-ui-edit` in `TheWorld_GDN_Viewer` e `TerrainTechDemo`, in attesa di autorizzazione.

## 2026-12-22 15:59 — Commit e push correzione UI di edit

- Committata la correzione in `TheWorld_GDN_Viewer` (`10b3eb2`) e aggiornato il gitlink/documentazione nel root (`9d36bf8`), incluso l'allineamento `const` di `resetDesideredMinHeight` in `GDN_TheWorld_Edit.h`.
- Verifiche: build Linux Debug di `TerrainTechDemo` rieseguita con successo dopo le modifiche.
- Commit e push: eseguiti su `fix/click-pannelli-ui-edit` in entrambi i repository, con push del submodule prima del root.

## 2026-12-22 16:14 — Regole di build e qualità del codice in AGENTS.md

- Aggiunta in `AGENTS.md` la sezione `Controlli di build e qualità del codice`: comandi di build dalla root CMake, uso di `clang-tidy` solo su file C/C++ modificati con `compile_commands.json`, `codespell` opzionale con whitelist ed esclusioni, criterio "nessun nuovo warning" rispetto al baseline e regole sui refusi negli identificativi.
- Verifiche: solo documentazione, nessuna build o test eseguito.
- Commit: modifica non committata sul branch `docs/regole-build-e-qualita-codice`, in attesa di autorizzazione.
