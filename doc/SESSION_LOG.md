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
