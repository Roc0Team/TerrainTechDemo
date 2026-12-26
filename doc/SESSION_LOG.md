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

## 2026-12-22 16:31 — Clang-tidy Fase 1: rimozione bloccanti di parsing

- In `TheWorld_Utils`, `TheWorld_MapManager` e `TheWorld_GDN_Viewer` sostituiti i 314 usi di `enum class` come elaborated type specifier con `enum` (definizioni invariate; 28 file), mantenendo `enum class QuadType;` come dichiarazione opaca in `Chunk.h`.
- In `GDN_TheWorld_Globals.h` spostata fuori da `namespace godot` la forward declaration di `TheWorld_MapManager::MapManager`.
- Verifiche: build Linux Debug di `TerrainTechDemo` riuscita; `TheWorld_Utils_UnitTest` 1/1 passato; audit clang-tidy diagnostico sui moduli nativi senza errori di parsing (restano i warning di Fase 2); `TheWorld_MapManager_UnitTest` non eseguito (richiede database disposable).
- Commit: modifiche non committate sui branch `fix/clang-tidy-bloccanti` in `TheWorld_Utils`, `TheWorld_MapManager`, `TheWorld_GDN_Viewer` e `TerrainTechDemo`, in attesa di autorizzazione.

## 2026-12-22 16:40 — Clang-tidy Fase 2: warning diagnostici

- Eliminati i warning diagnostici clang-tidy nei moduli nativi:
  - aggiunte `override` alle dichiarazioni in `GDN_TheWorld_Edit.h` e `GDN_TheWorld_Viewer.h`;
  - aggiunte graffe ai rami `if`/`else` interessati (dangling-else) in `GDN_TheWorld_Camera.cpp`, `GDN_TheWorld_Edit.cpp`, `GDN_TheWorld_MainNode.cpp`, `GDN_TheWorld_Globals.h`, `GDN_TheWorld_Viewer.cpp`, `QuadTree.h`, `MapManager_Utils.h`, `Utils.cpp`;
  - resi espliciti/default i casi mancanti negli `switch` in `Chunk.cpp`, `QuadTree.cpp`, `GDN_TheWorld_Viewer.cpp`, `TerrainEditValues.cpp`, `Utils.cpp`;
  - corretto `abs` su float in `Viewer_Utils.h` (`std::abs` + `<cmath>`), rimosso temporaneo dangling in `to_string`, corretta concatenazione stringa+int in `GDN_TheWorld_Globals.cpp`, separato `#include`/`#pragma` in `Tools.cpp`;
  - rimosso il distruttore vuoto di `TerrainNeighbourQuadrantInfo` per rendere `TerrainEdit` trivially copyable e legittimare il `memcpy` in `TerrainEdit::deserialize`.
- Verifiche: build Linux Debug di `TerrainTechDemo` riuscita; `TheWorld_Utils_UnitTest` 1/1 passato; audit clang-tidy diagnostico su 44 TU dei moduli nativi con 0 errori e 0 warning; `TheWorld_MapManager_UnitTest` non eseguito (richiede database disposable).
- Commit: modifiche non committate sui branch `fix/clang-tidy-bloccanti` in `TheWorld_Utils`, `TheWorld_MapManager`, `TheWorld_GDN_Viewer` e `TerrainTechDemo`, in attesa di autorizzazione.

## 2026-12-22 16:53 — Clang-tidy Fase 3: triage clang-analyzer e fix bug

- Fix in `TheWorld_Utils`: `NamedDataBuffer::~NamedDataBuffer` chiama `deinitialize()` (perdita di memoria); guardia di auto-assegnazione e `memcpy` solo se `size > 0` in `MemoryBuffer`/`NamedDataBuffer`; guardia divisione per zero in `LevelCurve::Track::Square::getSquareRowColFromIndex`.
- Fix in `TheWorld_GDN_Viewer`: guardia divisione per zero in `numChunksPerHeightmapSide`; chiamate virtuali qualificate in costruttori/distruttori (`Chunk`, `DebugTerrainChunk`, `ClientInterface`, `ServerInterface`); guardie null in `Tools.cpp` e `QuadTree.cpp`; formato immagine sentinella gestito come intero in `loadGroundImage`/`loadGroundTexture`; contatori interi nei loop float di `MeshCache.cpp`/`Tools.cpp`.
- Fix in `TheWorld_MapManager` e `TheWorld_MapManager_UnitTest`: aggiunto `notSet = -1` a `WDType`/`WDFunctionType` e usato al posto dei cast `(WDFunctionType)-1`.
- Verifiche: build Linux Debug di `TerrainTechDemo` riuscita; `TheWorld_Utils_UnitTest` 1/1 passato; clang-tidy diagnostico 0 errori/0 warning; `clang-analyzer` ridotto ai soli 248 `DeadStores` (triage non bloccante), 8 falsi positivi `std::variant`, 3 padding e 1 `ArrayBound` in header esterno; `TheWorld_MapManager_UnitTest` non eseguito (database disposable).
- Commit: modifiche non committate sui branch `fix/clang-tidy-bloccanti` in `TheWorld_Utils`, `TheWorld_MapManager`, `TheWorld_MapManager_UnitTest`, `TheWorld_GDN_Viewer` e `TerrainTechDemo`, in attesa di autorizzazione.

## 2026-12-22 16:58 — Chiusura sessione

- Verificati `README.md`, `doc/ARCHITETTURA.md`, `doc/SETUP.md` e `doc/STATO.md`: nessun aggiornamento necessario oltre a quanto già riportato; `doc/STATO.md` riflette le correzioni clang-tidy Fase 1/2/3 e i residui di analisi.
- Tutti i submodule modificati e il root sono stati committati, mergiati in `main` e pushati in precedenza; `TheWorld_Utils_UnitTest` e `TheWorld_Viewer` non avevano modifiche.
- Verifiche: solo documentazione in questa chiusura; le verifiche di build e test sono quelle già registrate nelle voci precedenti.
- Commit: modifica di questo log committata e mergiata in `main`; push non eseguito perché non richiesto esplicitamente.

## 2026-12-22 17:01 — Regola operazioni senza progetto su tutti i progetti

- Aggiunta in `AGENTS.md` la regola per cui «committa», «mergia» e «pusha» senza progetto nominato valgono per tutti i progetti applicativi (root `TerrainTechDemo` e submodule `TheWorld_*`) nell'ordine di dipendenza basso→alto, root per ultimo, esclusi i submodule read-only di terze parti.
- Precisato che l'operazione si applica solo ai repository in cui ha effetto (commit dove ci sono modifiche, merge dove c'è il branch di lavoro da mergiare, push dove ci sono commit non pushati); rimossa la richiesta di conferma per estensione.
- Verifiche: solo documentazione.
- Commit: modifiche non committate sul branch `docs/regola-operazioni-tutti-progetti` in `TerrainTechDemo`, in attesa di autorizzazione.

## 2026-12-22 17:04 — Fine sessione: regola operazioni su tutti i progetti

- Verificati `README.md`, `doc/ARCHITETTURA.md`, `doc/STATO.md` e `doc/SETUP.md`: nessun aggiornamento necessario (la modifica è una regola di processo in `AGENTS.md`, non incide su architettura, stato tecnico o setup).
- Modifiche: nuova regola in `AGENTS.md` per cui «committa», «margia» e «pusha» senza progetto nominato valgono per tutti i progetti applicativi (root e submodule `TheWorld_*`) in ordine di dipendenza, root per ultimo, esclusi i submodule read-only; `doc/SESSION_LOG.md` aggiornato.
- Verifiche: solo documentazione.
- Commit: modifiche committate sul branch `docs/regola-operazioni-tutti-progetti` e mergiate in `main`; branch cancellato. Push non eseguito perché non richiesto esplicitamente.

## 2026-12-23 09:48 — Clang-tidy Fase 4: eliminazione DeadStores residui

- Eliminati i 245 `DeadStores` residui in `TheWorld_Utils` (37), `TheWorld_MapManager` (25), `TheWorld_GDN_Viewer` (177), `TheWorld_Utils_UnitTest` (3) e `TheWorld_MapManager_UnitTest` (3), preservando gli effetti collaterali delle chiamate (`createControl`, `connectSignal`, `refreshMapsFromDisk`, `eraseVertices`, `checkBlendNeeded`, `updateCamera`, ecc.) e senza rinominare identificativi; inclusa la modifica pendente su `QuadTree.h` (3 `bool ok =`).
- Soppressi con `NOLINT(clang-analyzer-core.uninitialized.Assign)` motivato in inglese i 5 falsi positivi residui su `std::variant` (altri 3 associati a dead store rimossi sono scomparsi con essi).
- Aggiornato `doc/STATO.md`; `doc/ARCHITETTURA.md`, `doc/SETUP.md` e `README.md` invariati.
- Verifiche: build Linux Debug di `TerrainTechDemo` riuscita; `ctest` con `TheWorld_Utils_UnitTest` 1/1 (3/3 test interni) passato, `TheWorld_MapManager_UnitTest` falliti su `getWD - MapManager Generic Exception` per database non configurato/disposable (atteso); audit clang-tidy (diagnostico + `clang-analyzer-*`) su 44 TU applicativi con 0 errori, 0 `DeadStores` e 0 `uninitialized.Assign`; restano solo 3 `performance.Padding` e 1 `ArrayBound` nell'header esterno `godot-cpp`. Warning GCC preesistente `-Wformat-truncation` in `QuadTree.cpp:3112` non introdotto da questo lavoro.
- Commit e merge: modifiche committate sui branch `fix/clang-tidy-residui` in `TheWorld_Utils`, `TheWorld_MapManager`, `TheWorld_GDN_Viewer`, `TheWorld_Utils_UnitTest`, `TheWorld_MapManager_UnitTest` e `TerrainTechDemo` e mergiate in `main` nell'ordine di dipendenza (root per ultimo), con branch cancellati; gitlink del root allineati ai commit di merge in `main` dei cinque submodule; push non eseguito perché non richiesto esplicitamente.

## 2026-12-23 11:30 — Pulizia C++ Fase 5: rimozione liste argomenti `(void)`

- Sostituite con `()` le 1784 liste di argomenti `(void)` ridondanti nei file C++ `.h`/`.cpp` di `TheWorld_Utils` (217 in 6 file), `TheWorld_MapManager` (121 in 11 file) e `TheWorld_GDN_Viewer` (1446 in 27 file); nessuna occorrenza in `TheWorld_Utils_UnitTest` e `TheWorld_MapManager_UnitTest`.
- Lasciati invariati i 5 cast `(void)` (in `Utils.cpp` e `GDN_TheWorld_Viewer.cpp`), le occorrenze nei commenti, il file C `TheWorld_Utils/half/half_test.c` (4 occorrenze, semantica C11) e le sorgenti di terze parti (`sqlite3.*`, shapelib, `plog`, `eigen`); rimossi gli spazi finali dalle righe modificate emersi con `git diff --check`.
- Aggiornato `doc/STATO.md`; `doc/ARCHITETTURA.md`, `doc/SETUP.md` e `README.md` invariati.
- Verifiche: build Linux Debug di `TerrainTechDemo` riuscita; `ctest -R TheWorld_Utils_UnitTest` 1/1 (3/3 test interni) passato; `TheWorld_MapManager_UnitTest` non eseguito (database disposable); `clang-tidy` con `modernize-redundant-void-arg` sui 44 TU applicativi: 0 segnalazioni nei file applicativi (restano solo header di terze parti `eigen` e `sqlite3.h`); audit diagnostico + `clang-analyzer` conferma 0 errori e soli 3 `performance.Padding` + 1 `ArrayBound` esterno `godot-cpp`. Warning GCC preesistente `-Wformat-truncation` in `QuadTree.cpp:3112`.
- Commit e merge: modifiche committate sul branch `refactor/rimuove-void-argomenti-cpp` in `TheWorld_Utils`, `TheWorld_MapManager`, `TheWorld_GDN_Viewer` e `TerrainTechDemo`, e mergiate in `main` con il branch `refactor/aggiunge-nodiscard`; push non eseguito.

## 2026-12-23 11:44 — Clang-tidy `modernize-use-nodiscard`

- Aggiunto `[[nodiscard]]` a 543 dichiarazioni di funzioni in 21 file applicativi, inserendo l'attributo nella posizione indicata da clang-tidy anche per template e macro `THEWORLD_API`: `TheWorld_GDN_Viewer` 386 dichiarazioni (12 file), `TheWorld_Utils` 113 (3 file), `TheWorld_MapManager` 44 (6 file); `TheWorld_Utils_UnitTest` e `TheWorld_MapManager_UnitTest` non avevano occorrenze.
- Escluse le librerie di terze parti (`eigen`, `jsoncpp`, `plog`, `godot-cpp`, `sqlite3.h`/shapelib, `FastNoiseLite.h`). Le modifiche `(void)` della pulizia precedente sono state conservate in `stash@{0}` sul branch `refactor/rimuove-void-argomenti-cpp` e non sono incluse in questo branch.
- Aggiornato `doc/STATO.md`; `doc/ARCHITETTURA.md`, `doc/SETUP.md` e `README.md` invariati.
- Verifiche: build Linux Debug di `TerrainTechDemo` riuscita senza nuovi warning (`-Wunused-result` incluso); `ctest -R TheWorld_Utils_UnitTest` 1/1 (3/3 test interni) passato; `TheWorld_MapManager_UnitTest` non eseguito (database disposable); `clang-tidy` con `modernize-use-nodiscard` sui 44 TU applicativi: 0 segnalazioni nei file applicativi (restano solo header di terze parti); audit diagnostico + `clang-analyzer` conferma 0 errori e soli 3 `performance.Padding` + 1 `ArrayBound` esterno `godot-cpp`. Warning GCC preesistente `-Wformat-truncation` in `QuadTree.cpp:3112`.
- Commit e merge: modifiche committate sul branch `refactor/aggiunge-nodiscard` in `TheWorld_Utils`, `TheWorld_MapManager`, `TheWorld_GDN_Viewer` e `TerrainTechDemo`, e mergiate in `main` con il branch `refactor/rimuove-void-argomenti-cpp`; push non eseguito.

## 2026-12-23 12:15 — Commit e merge pulizia `(void)` e `[[nodiscard]]`

- Committati e mergiati in `main` i branch `refactor/rimuove-void-argomenti-cpp` e `refactor/aggiunge-nodiscard` in `TheWorld_Utils`, `TheWorld_MapManager`, `TheWorld_GDN_Viewer` e `TerrainTechDemo` (root per ultimo), combinando `[[nodiscard]]` e la rimozione delle liste `(void)` sui file comuni; branch locali cancellati e stash svuotati.
- Gitlink del root allineati ai commit di merge `main` dei tre submodule: `TheWorld_Utils` `d04b7af`, `TheWorld_MapManager` `c63f46c`, `TheWorld_GDN_Viewer` `627f36a`.
- Verifiche dopo il merge combinato: build Linux Debug `TerrainTechDemo` riuscita (solo warning GCC preesistente `-Wformat-truncation` in `QuadTree.cpp:3112`); `TheWorld_Utils_UnitTest` 1/1 (3/3 test interni) passato; `TheWorld_MapManager_UnitTest` non eseguito (database disposable); audit clang-tidy con `modernize-redundant-void-arg`, `modernize-use-nodiscard`, `clang-diagnostic-*` e `clang-analyzer-*` sui 44 TU applicativi: 0 errori, 0 segnalazioni modernize e 0 diagnostiche; restano solo 3 `performance.Padding` e 1 `ArrayBound` nell'header esterno `godot-cpp`.
- Push non eseguito perché non richiesto.

## 2026-12-23 12:32 — Clang-tidy override e const

- Risolte 222 segnalazioni nei file applicativi con il branch `refactor/override-e-member-const` in `TheWorld_Utils`, `TheWorld_MapManager`, `TheWorld_GDN_Viewer` e `TerrainTechDemo`: 203 `modernize-use-override` (`TheWorld_GDN_Viewer` 144, `TheWorld_MapManager` 55, `TheWorld_Utils` 4; 112 sostituzioni di `virtual` con `override`, 57 rimozioni di `virtual` già `override`, 34 aggiunte di `override`) e 19 `readability-make-member-function-const` (`TheWorld_Utils` 8, `TheWorld_MapManager` 4, `TheWorld_GDN_Viewer` 7, di cui 2 overload di `writeBufferToDiskCache` corretti a mano in dichiarazione e definizione). Aggiunto `[[nodiscard]]` ai 13 getter resi `const` che producevano il nuovo warning `modernize-use-nodiscard`.
- Ripristinati in `doc/STATO.md` i bullet Fase 5 e Fase 6, persi nella risoluzione del merge precedente; aggiornato anche `doc/SESSION_LOG.md`. `doc/ARCHITETTURA.md`, `doc/SETUP.md` e `README.md` invariati.
- Verifiche: build Linux Debug di `TerrainTechDemo` riuscita senza nuovi warning; `ctest -R TheWorld_Utils_UnitTest` 1/1 (3/3 test interni) passato; `TheWorld_MapManager_UnitTest` non eseguito (database disposable); audit clang-tidy con `modernize-use-override`, `readability-make-member-function-const`, `modernize-redundant-void-arg`, `modernize-use-nodiscard`, `clang-diagnostic-*` e `clang-analyzer-*` sui 44 TU applicativi: 0 errori e 0 segnalazioni nei file applicativi, restano solo 3 `performance.Padding` (l'`ArrayBound` è nell'header esterno `godot-cpp`). Warning GCC preesistente `-Wformat-truncation` in `QuadTree.cpp:3112`.
- Commit: modifiche non committate sul branch `refactor/override-e-member-const` in `TheWorld_Utils`, `TheWorld_MapManager`, `TheWorld_GDN_Viewer` e `TerrainTechDemo`, in attesa di autorizzazione.

## 2026-12-23 13:01 — Pulizia include, `nullptr` e `empty`

- Risolte 479 segnalazioni clang-tidy nei file applicativi con il branch `refactor/pulizia-include-nullptr-empty`: 155 `modernize-use-nullptr` (`TheWorld_GDN_Viewer` 108, `TheWorld_MapManager` 39, `TheWorld_Utils` 8), 257 `readability-container-size-empty` (`TheWorld_GDN_Viewer` 116, `TheWorld_MapManager` 63, `TheWorld_Utils` 78) e 67 include non usati da `misc-include-cleaner` (`TheWorld_GDN_Viewer` 36, `TheWorld_MapManager` 22, `TheWorld_Utils` 6, `TheWorld_Utils_UnitTest` 1, `TheWorld_MapManager_UnitTest` 2). Gli 832 avvisi di include mancanti non sono stati affrontati.
- Rimossi gli include inutilizzati e introdotti 9 include diretti necessari: `plog/Init.h` in `Utils.cpp`, `json/value.h` e `json/reader.h` in `MapManager.cpp`, `DBSQLLite.cpp` e `QuadTree.cpp`, `MapManager_Utils.h` in `DBSQLLite.h`, `window.hpp` in `GDN_TheWorld_Camera.cpp` con `Window* rootWindow` esplicito per la conversione a `Viewport*`. Eliminati gli spazi finali dalle righe modificate (`git diff --check` pulito).
- Aggiornato `doc/STATO.md`; `doc/ARCHITETTURA.md`, `doc/SETUP.md` e `README.md` invariati.
- Verifiche: build Linux Debug di `TerrainTechDemo` riuscita senza nuovi warning; `ctest -R TheWorld_Utils_UnitTest` 1/1 (3/3 test interni) passato; `TheWorld_MapManager_UnitTest` non eseguito (database disposable); audit clang-tidy con `misc-include-cleaner`, `modernize-use-nullptr`, `readability-container-size-empty`, `modernize-use-override`, `readability-make-member-function-const`, `modernize-redundant-void-arg`, `modernize-use-nodiscard`, `clang-diagnostic-*` e `clang-analyzer-*` sui 44 TU applicativi: 0 errori e 0 segnalazioni richieste nei file applicativi, restano solo 3 `performance.Padding` (l'`ArrayBound` è nell'header esterno `godot-cpp`). Warning GCC preesistente `-Wformat-truncation` in `QuadTree.cpp:3112`.
- Commit e merge: modifiche committate sul branch `refactor/pulizia-include-nullptr-empty` nei cinque repository C++ e in `TerrainTechDemo`, e mergiate in `main` nell'ordine di dipendenza (root per ultimo), con branch cancellati e gitlink del root allineati; push non eseguito perché non richiesto.

## 2026-12-23 14:13 — Clang-tidy cast, `auto` e metodi `const`

- Risolte nei cinque repository C++ applicativi 1074 segnalazioni `google-readability-casting` (`TheWorld_GDN_Viewer` 522, `TheWorld_MapManager` 301, `TheWorld_Utils` 225, `TheWorld_MapManager_UnitTest` 15, `TheWorld_Utils_UnitTest` 11) e 318 `modernize-use-auto` (`TheWorld_GDN_Viewer` 203, `TheWorld_Utils` 79, `TheWorld_MapManager` 33, `TheWorld_MapManager_UnitTest` 3), convertendo i cast C in `static_cast`/`reinterpret_cast`/`const_cast` e le inizializzazioni duplicate in `auto`; esclusi `FastNoiseLite.h` e gli header di terze parti. Aggiunti 24 `NOLINT(modernize-use-auto)` motivati sugli argomenti tipo di `GDCLASS(...)` in `TheWorld_GDN_Viewer` per il falso positivo della macro Godot.
- Resi `const` 21 metodi (`TheWorld_GDN_Viewer` 17, `TheWorld_Utils` 2, `TheWorld_MapManager` 2) e aggiunto `[[nodiscard]]` alle relative dichiarazioni per evitare nuovi warning `modernize-use-nodiscard`; rimossi gli spazi finali dalle righe modificate (`git diff --check` pulito). Modifiche sul branch `refactor/casting-auto-e-const` in tutti i repository, non committate.
- Aggiornato `doc/STATO.md`; `doc/ARCHITETTURA.md`, `doc/SETUP.md` e `README.md` invariati.
- Verifiche: build Linux Debug di `TerrainTechDemo` riuscita (0 errori, solo warning GCC preesistente `-Wformat-truncation` in `QuadTree.cpp:3103`); `ctest -R TheWorld_Utils_UnitTest` 1/1 (3/3 test interni) passato; `TheWorld_MapManager_UnitTest` non eseguito (database disposable); audit clang-tidy sui 44 TU applicativi con `google-readability-casting`, `modernize-use-auto`, `readability-make-member-function-const`, `modernize-use-nullptr`, `readability-container-size-empty`, `modernize-use-override`, `modernize-redundant-void-arg`, `modernize-use-nodiscard`, `clang-diagnostic-*` e `clang-analyzer-*`: 0 segnalazioni applicative, restano solo 3 `performance.Padding` (l'`ArrayBound` è nell'header esterno `godot-cpp`); `misc-include-cleaner`: 0 include non usati, restano avvisi di include mancanti non affrontati.
- Branch `refactor/casting-auto-e-const` nei cinque repository C++ e in `TerrainTechDemo`; commit, merge e push non eseguiti perché non autorizzati.

## 2026-12-23 14:16 — Commit e merge pulizia cast, `auto` e `const`

- Committate e mergiate in `main` le modifiche sul branch `refactor/casting-auto-e-const` in `TheWorld_Utils` (`4f5c88b`), `TheWorld_MapManager` (`4bd1c37`), `TheWorld_GDN_Viewer` (`d016f95`), `TheWorld_Utils_UnitTest` (`670fb00`), `TheWorld_MapManager_UnitTest` (`e4b7631`) e in `TerrainTechDemo` (root per ultimo), con branch locali cancellati e gitlink del root allineati ai commit di merge.
- Push non eseguito perché non richiesto.

## 2026-12-23 15:50 — CLion `CppMemberFunctionMayBeConst`

- Riprodotte le segnalazioni di CLion con `clion.sh inspect` headless (config/system separati in `/tmp/opencode/clion-cfg` e `/tmp/opencode/clion-sys`, profilo limitato a `CppMemberFunctionMayBeConst`) e resi `const` 298 metodi applicativi (`TheWorld_GDN_Viewer` 259, `TheWorld_MapManager` 23, `TheWorld_Utils` 16), inclusi i casi a cascata; il controllo clang-tidy classico non li rilevava perché scarta i metodi che accedono a membri tramite puntatori.
- Aggiunti 147 `[[nodiscard]]` (`TheWorld_GDN_Viewer` 121, `TheWorld_MapManager` 16, `TheWorld_Utils` 10) alle dichiarazioni con valore di ritorno; aggiornati 7 test di `TheWorld_Utils_UnitTest` con `Assert::IsTrue` su `NamedDataBuffer::remove`. Esclusi `FastNoiseLite.h` e gli header di terze parti. Modifiche sui branch `refactor/const-clion` in `TheWorld_Utils`, `TheWorld_MapManager`, `TheWorld_GDN_Viewer`, `TheWorld_Utils_UnitTest` e `TerrainTechDemo`.
- Aggiornato `doc/STATO.md`; `doc/ARCHITETTURA.md`, `doc/SETUP.md` e `README.md` invariati.
- Verifiche: build Linux Debug di `TerrainTechDemo` riuscita senza nuovi warning (resta il solo warning GCC preesistente `-Wformat-truncation` in `QuadTree.cpp:3103`); `ctest -R TheWorld_Utils_UnitTest` 1/1 (3/3 test interni) passato; `TheWorld_MapManager_UnitTest` non eseguito (database disposable); ispezione CLion `CppMemberFunctionMayBeConst` 0 segnalazioni applicative; audit clang-tidy sui 44 TU applicativi con cast, auto, make-member-const, nullptr, container-size-empty, override, redundant-void-arg, nodiscard, diagnostica e analyzer: 0 segnalazioni applicative, restano solo 3 `performance.Padding` (l'`ArrayBound` è nell'header esterno `godot-cpp`).
- Commit, merge e push non eseguiti perché non richiesti.

## 2026-12-23 15:56 — Eccezioni lanciate per valore

- Sostituiti i 3 `throw new TheWorld_Utils::Exception(...)` in `TheWorld_Utils/Utils.h` con `throw TheWorld_Utils::Exception(...)`: macro `my_assert` e due overload di `NamedDataBuffer::getVariant`; rimosso il warning clang-tidy sul lancio di puntatori e la perdita di memoria dell'eccezione.
- Verifiche: build Linux Debug di `TerrainTechDemo` riuscita (solo warning GCC preesistente `-Wformat-truncation` in `QuadTree.cpp:3103`); `ctest -R TheWorld_Utils_UnitTest` 1/1 passato; `git diff --check` pulito. Modifiche non committate sul branch `refactor/const-clion`.

## 2026-12-23 16:02 — Commit e merge const CLion ed eccezioni per valore

- Committate e mergiate in `main` le modifiche sul branch `refactor/const-clion` in `TheWorld_Utils` (`a74ec5a`), `TheWorld_MapManager` (`9dd6c4d`), `TheWorld_GDN_Viewer` (`9136526`), `TheWorld_Utils_UnitTest` (`99d415b`) e in `TerrainTechDemo` (root per ultimo), con branch locali cancellati e gitlink del root allineati ai commit di merge.
- Push non eseguito perché non richiesto.

## 2026-12-23 16:03 — Chiusura sessione

- Verificati i file di progetto: `README.md`, `doc/ARCHITETTURA.md`, `doc/SETUP.md` e `doc/STATO.md` risultano coerenti con lo stato corrente; nessuna modifica necessaria oltre all'aggiornamento di `doc/STATO.md` e alla presente voce.
- Lavoro della sessione (cast/auto/const, `CppMemberFunctionMayBeConst` CLion ed eccezioni per valore) già committato e mergiato in `main` nei cinque repository applicativi e nel root; working tree puliti, branch di lavoro cancellati, push non eseguito.

## 2026-12-23 16:12 — Include `<iomanip>` per `std::get_time`

- Aggiunto `#include <iomanip>` in `TheWorld_Utils/Utils.cpp` per dichiarare direttamente `std::get_time`, usato da `str_time_to_time_point` e `str_time_to_time_t`; risolve l'errore Clang/CLion di risoluzione del nome (`reference to non-static member function must be called`). Lasciata invariata la modifica preesistente non committata in `Utils.cpp` su `fread`.
- Aggiornato `doc/STATO.md`. Verifiche: build Linux Debug di `TerrainTechDemo` riuscita; `git diff --check` pulito. Modifiche non committate sul branch `fix/include-iomanip-get-time` di `TheWorld_Utils` e `TerrainTechDemo`.

## 2026-12-23 16:14 — Commit e merge include `<iomanip>`

- Committate e mergiate in `main` le modifiche sul branch `fix/include-iomanip-get-time` in `TheWorld_Utils` (`9bd730f`, include la modifica preesistente su `fread`) e in `TerrainTechDemo` (root per ultimo), con branch locali cancellati e gitlink del root allineato al commit di merge.
- Push non eseguito perché non richiesto.

## 2026-12-23 21:05 — Parsing UTC senza `std::get_time`

- Sostituito `std::get_time` in `TheWorld_Utils/Utils.cpp` (`str_time_to_time_point` e `str_time_to_time_t`) con l'helper `parse_utc_tm` basato su `std::istringstream`, rimuovendo `<iomanip>`; l'errore CLion/Clangd `In template: reference to non-static member function must be called` su `operator>>` di `<iomanip>` non è più presente nell'ispezione headless di CLion.
- Aggiornato `doc/STATO.md`; `doc/ARCHITETTURA.md`, `doc/SETUP.md` e `README.md` invariati. Modifiche non committate sui branch `fix/parse-utc-time-without-get-time` in `TheWorld_Utils` e `TerrainTechDemo`.
- Verifiche: build Linux Debug di `TerrainTechDemo` riuscita; `ctest -R TheWorld_Utils_UnitTest` 1/1 passato; `git diff --check` pulito.

## 2026-12-23 21:29 — Commit e merge parsing UTC

- Committate e mergiate in `main` le modifiche sul branch `fix/parse-utc-time-without-get-time` in `TheWorld_Utils` (`adc2ce3`) e in `TerrainTechDemo` (root per ultimo), con branch locali cancellati e gitlink del root allineato al commit di merge.
- Push non eseguito perché non richiesto.

## 2026-12-23 23:54 — Chiusura sessione

- Verificati i file di progetto: `README.md`, `doc/ARCHITETTURA.md`, `doc/SETUP.md` e `doc/STATO.md` coerenti con lo stato corrente; aggiornati `doc/STATO.md` (Fase 11 e verifiche) e la presente voce.
- Le modifiche pendenti in `TheWorld_Utils` (`Utils.cpp`/`Utils.h`) e `TheWorld_GDN_Viewer` (`QuadTree.h`) sono state spostate sui branch `refactor/pulizia-const-e-operator`, committate e mergiate in `main` (`TheWorld_Utils` `bc216e3`, `TheWorld_GDN_Viewer` `f8309ec`), con branch locali cancellati e gitlink del root aggiornati nel commit di chiusura.
- Verifiche: build Linux Debug di `TerrainTechDemo` riuscita (0 errori e 0 warning); `ctest -R TheWorld_Utils_UnitTest` 1/1 (3/3 test interni) passato; `git diff --check` pulito su tutti i repository.
- Push non eseguito perché non richiesto.

## 2026-12-26 19:08 — Riduzione duplicazioni in AGENTS.md

- Rimosse da `AGENTS.md` le ripetizioni con il file globale e con le skill globali (`git-and-plan-workflow`, `project-docs-and-session`, `godot-cpp-coding`), la sezione «Cosa NON fare» e le duplicazioni interne (comandi di build, script helper, test MapManager, rinomina target/simboli); mantenuti i vincoli specifici di progetto e i rimandi alle skill.
- Verifiche: `git diff --check` pulito; nessuna build/test (modifica di sola documentazione); `doc/ARCHITETTURA.md`, `doc/STATO.md`, `doc/SETUP.md` e `README.md` verificati, nessun aggiornamento necessario.
- Modifiche non committate sul branch `docs/riduzione-duplicazioni-guida` in `TerrainTechDemo`; push non eseguito.

## 2026-12-26 19:09 — Chiusura sessione

- Verificati `README.md`, `doc/ARCHITETTURA.md`, `doc/STATO.md` e `doc/SETUP.md`: nessun aggiornamento necessario dopo la deduplica di `AGENTS.md` (`ac1b332`, merge `38b6ff3`); `doc/SETUP.md` rimanda ancora correttamente ad `AGENTS.md` per la sequenza tra submodule e root.
- La deduplica di `AGENTS.md` era già committata e mergiata in `main` (`ac1b332`, merge `38b6ff3`); la presente voce di `doc/SESSION_LOG.md` è committata sul branch `docs/chiusura-sessione`, mergiata in `main` con branch eliminato.
- Verifiche: nessuna build/test (modifica di sola documentazione); `git diff --check` pulito.
- Push eseguito su richiesta esplicita per i repository con commit non ancora pubblicati (`TheWorld_Utils`, `TheWorld_GDN_Viewer` e root `TerrainTechDemo`); la modifica preesistente a `TheWorld_GDN_Viewer/QuadTree.h` non è stata toccata.
