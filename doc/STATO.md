# Stato — TerrainTechDemo

## Sintesi

Build multipiattaforma CMake (Windows MSVC e Linux) per il viewer Godot 4 con GDExtension; i tre moduli nativi e i due progetti di test nativi compilano e si integrano nel progetto `TheWorld_Viewer`. La documentazione standard è stata introdotta il 2026-12-22. Non risultano build o test eseguiti in questa sessione.

## Avanzamento

- Struttura multi-repository con submodule applicativi e librerie esterne read-only (`eigen`, `GSL`, `jsoncpp`, `plog`, `PROJ`).
- Build CMake orchestrata da `build/CMakeLists.txt`, con deploy automatico delle librerie nell'addon Godot e script di avvio Linux/Windows.
- Progetto Godot `TheWorld_Viewer/TheWorld` aggiornato a Godot 4.8; GDExtension con compatibilità minima 4.3.
- Test nativi portabili (`TheWorld_Utils_UnitTest`, `TheWorld_MapManager_UnitTest`) con harness `cmake/PortableTest.h`.
- Documentazione standard inizializzata: `README.md`, `doc/SETUP.md`, `doc/ARCHITETTURA.md`, `doc/STATO.md`, `doc/SESSION_LOG.md`, `AGENTS.md`.
- Configurazione dati MapManager basata su `TheWorld_MapManager.json` e backend JSON/SQLite in `TheWorld_MapManager/Data`.

## Verifiche aperte

- Nessuna build né esecuzione di test verificata dopo l'ultimo commit; da confermare su Linux e Windows.
- I test `TheWorld_MapManager_UnitTest` che modificano il database (`TestMethodAddAndEraseWD1..3`) richiedono un ambiente configurato e disposable e non sono stati eseguiti.
- Build Windows con Visual Studio 2026/toolset v145 e librerie `godot-cpp` precompilate: procedura documentata ma non verificata in questa sessione.

## Divergenze e debiti tecnici

- `TheWorld_Viewer/README.md` descrive ancora una demo web autonoma (`index.html`), mentre il progetto attivo è il progetto Godot in `TheWorld_Viewer/TheWorld`; il file HTML resta come demo separata.
- Coesistono CMake e i file Visual Studio `.vcxproj`/`.sln` storici: possibile divergenza tra le liste sorgenti.
- `TheWorld_GDN_Viewer/TheWorld_GDN_Viewer/gdlibrary.cpp` è un residuo del binding Godot 3/GDNative non compilato dal target CMake.
- Gli script `scripts/Commit.sh`/`.bat` e `CommitAndPush.*` committano più repository in blocco con `git add *`; non garantiscono file nascosti, cancellazioni e autorizzazioni per singolo repository.
- `TheWorld_MapManager` include sorgenti di terze parti (SQLite e shapelib) e ha una dipendenza sorgente da `TheWorld_GDN_Viewer` (`Viewer_Utils.cpp`), il che rende la build dei sotto-progetti meno isolata.
- La directory di build Windows/Linux e i file generati non sono tracciati; le librerie `.so`/`.dll` presenti nell'addon vanno rigenerate dopo un clone.

## Punti aperti

- Definire se e come aggiornare `TheWorld_Viewer/README.md` e la documentazione storica dei submodule.
- Valutare l'eventuale rimozione o archiviazione di `doc/note.txt` e dei file legacy non usati dai target CMake.
- Confermare la strategia di gestione dei branch e degli script `scripts/Commit.*` alla luce delle regole globali di autorizzazione.
