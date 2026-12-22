# Linee guida del progetto — TerrainTechDemo

## Ambito delle istruzioni

Questo `AGENTS.md` è l'**unica fonte** delle istruzioni specifiche di progetto per tutti gli agenti AI. Le regole trasversali (lettura iniziale, plan mode, workflow Git, autorizzazioni, lingua di commenti e documentazione, tooltip, sicurezza, set documentale) stanno nel file globale `~/Devel/doc-notes/AI/AGENTS.md` e non vengono ripetute qui.

## Progetti in sola lettura (vincolo assoluto)

- Non modificare mai `../godot` e `../godot-cpp`: sono checkout esterni usati solo per eseguire l'editor e per linkare librerie precompilate. Non compilarli, non aggiornarli e non toccarne i file.
- I submodule `eigen`, `GSL`, `jsoncpp`, `plog` e `PROJ` sono librerie di terze parti **solo read-only**: non modificarli, non formattarli, non creare branch o commit al loro interno, non aggiornarne il puntatore con `git submodule update`.
- I submodule applicativi (`TheWorld_*`) sono repository separati e modificabili solo con le regole Git globali e quelle di questo file.

## Documentazione di progetto

File standard in `doc/`:

- `doc/SETUP.md`: installazione, configurazione, build, deploy, avvio, test e dati.
- `doc/ARCHITETTURA.md`: descrizione tecnica **attuale** di componenti, flusso dati e build. Non contiene stato, roadmap, cronaca o date.
- `doc/STATO.md`: **unica fonte dello stato**: sintesi, avanzamento, verifiche aperte, divergenze, debiti e punti aperti.
- `doc/SESSION_LOG.md`: archivio cronologico **append-only**. A ogni intervento che modifica il repository accoda una voce `## AAAA-MM-GG HH:MM — Titolo` con modifiche, verifiche eseguite (build, test oppure "solo documentazione") e stato dei commit. Prima di accodare, leggi solo le ultime 20-30 righe per mantenere il formato.
- Non creare nuovi `piano_*.md`: decisioni e criteri vanno in `doc/ARCHITETTURA.md` e `doc/STATO.md`.

Aggiorna la documentazione interessata nello stesso intervento e `doc/SESSION_LOG.md` sempre. «Aggiorna tutto» significa aggiornare i documenti coinvolti ed eseguire le verifiche pertinenti; non autorizza commit né push. «Aggiorna tutto e committa» autorizza solo il commit.

## Registri Git e submodule

Tabella dei repository coinvolti (tutti sulla root del superprogetto o come submodule):

| Repository/percorso | Ruolo | Dipendenze principali |
|---|---|---|
| `TerrainTechDemo` (root) | Orchestrazione CMake, script, documentazione e gitlink dei submodule | Tutti i progetti sotto |
| `TheWorld_Utils` | Libreria condivisa di utilità | `eigen`, `GSL`, `plog` (read-only) |
| `TheWorld_MapManager` | Gestione dati, DB, cache e WorldDefiner | `TheWorld_Utils`, `jsoncpp`, `PROJ`, `sqlite3`/shapelib inclusi |
| `TheWorld_GDN_Viewer` | GDExtension C++20 per Godot 4 | `TheWorld_Utils`, `TheWorld_MapManager`, `jsoncpp`, `godot-cpp` (esterno) |
| `TheWorld_Viewer` | Progetto Godot, addon, scene, shader e risorse | Librerie native deployate da `TheWorld_GDN_Viewer` |
| `TheWorld_Utils_UnitTest` | Test nativi di `TheWorld_Utils` | `TheWorld_Utils` |
| `TheWorld_MapManager_UnitTest` | Test nativi di `TheWorld_MapManager` | `TheWorld_MapManager`, `TheWorld_Utils` |

Regole:

- Ogni repository è un checkout Git separato. Prima di modificare un repository verifica il suo branch; non lavorare mai su `main`/`master`. Crea un branch con naming globale `<type>/<descrizione-in-italiano-kebab-case>` nello stesso repo che modifichi.
- Il superprogetto registra i submodule tramite gitlink: una modifica a un submodule va committata **prima** nel submodule e poi nel root per aggiornare il puntatore.
- Gli script `scripts/SwitchToWBranch.*`, `scripts/Commit.*` e simili usano il nome storico `wbranch` e operazioni massive; non sono una deroga al naming né alle autorizzazioni.

## Sequenza commit, merge e push tra i progetti

La sequenza corretta è **dal basso verso l'alto** (dipendenze prima, contenitore dopo):

1. `TheWorld_Utils`
2. `TheWorld_MapManager`
3. `TheWorld_GDN_Viewer`
4. `TheWorld_Viewer`
5. `TheWorld_Utils_UnitTest` e `TheWorld_MapManager_UnitTest` (dopo i rispettivi progetti)
6. `TerrainTechDemo` (root, **sempre per ultimo**, per registrare i nuovi gitlink)

Regole operative:

- **Autorizzazioni separate e portata su tutti i progetti:** «committa» autorizza solo il commit; «pusha» solo il push; «mergia» solo il merge. Se il comando non nomina alcun progetto, l'operazione si intende estesa a **tutti i progetti applicativi** (root `TerrainTechDemo` e submodule `TheWorld_*`), eseguita nell'ordine di dipendenza basso→alto di questa sezione con il root sempre per ultimo. I submodule read-only di terze parti (`eigen`, `GSL`, `jsoncpp`, `plog`, `PROJ`) restano sempre esclusi. L'operazione va eseguita solo nei repository in cui ha effetto: commit dove ci sono modifiche da committare (sul rispettivo branch di lavoro, mai su `main`), merge dove il branch di lavoro è da mergiare, push dove ci sono commit non ancora pushati.
- **Commit:** esegui il commit in ogni submodule modificato, poi aggiorna e committa il root. Non committare il root con gitlink che puntano a commit non ancora creati nei submodule.
- **Push:** pusha i submodule nello stesso ordine di dipendenza (o almeno prima del root) e solo dopo pusha il root, così i gitlink puntano a commit presenti sul remoto.
- **Merge:** mergea il branch di lavoro in `main` per ogni repository nello stesso ordine, root per ultimo; dopo il merge cancella il branch mergiato secondo la regola globale.
- **Script helper:** `scripts/Commit.sh`/`.bat` e `scripts/CommitAndPush.*` iterano più repository in un ordine diverso e usano `git add *`, che non include file nascosti né gestisce tutte le cancellazioni. Non usarli come scorciatoia: preferisci revisione e `git add -A` espliciti per repository, salvo richiesta esplicita dell'utente.

## Comandi di sviluppo

CMake usa `build/CMakeLists.txt` come sorgente, non la root del repository. La directory di build deve essere separata.

| Task | Linux (terminale) | Windows (PowerShell) |
|---|---|---|
| Configure Debug | `cmake -S build -B build/out/cmake-linux -DCMAKE_BUILD_TYPE=Debug` | `cmake -S .\build -B .\build\out\cmake -A x64` |
| Build Debug | `cmake --build build/out/cmake-linux --target TerrainTechDemo --parallel` | `cmake --build .\build\out\cmake --config Debug --target TerrainTechDemo --parallel` |
| Build Release | `cmake --build build/out/cmake-linux --target TerrainTechDemo --parallel` dopo configure `-DCMAKE_BUILD_TYPE=Release` | `cmake --build .\build\out\cmake --config Release --target TerrainTechDemo --parallel` |
| Test nativi | `ctest --test-dir build/out/cmake-linux --output-on-failure` | `ctest --test-dir .\build\out\cmake -C Debug --output-on-failure` |
| Avvia editor | `./scripts/startEditor.sh` | `scripts\!startEditor.bat` |
| Avvia gioco | `./scripts/startEditor.sh noedit` | `scripts\!startEditor.bat noedit` |
| Esegui template debug/release | `./scripts/startTemplateDebug.sh` / `./scripts/startTemplateRelease.sh` | `scripts\!startTemplateDebug.bat` / `scripts\!startTemplateRelease.bat` |

- Requisiti build: CMake 3.22.1+, build 64-bit; Windows solo MSVC (Visual Studio 2026, toolset v145); Linux GCC o Clang; configurazioni ammesse solo Debug e Release.
- Output librerie: `build/x64` (o `THEWORLD_LIB_DIR`), con suffisso `_d` in Debug. Dopo il link CMake copia le librerie correnti in `TheWorld_Viewer/TheWorld/addons/twviewer/native`.
- Variabili cache utili: `THEWORLD_EXTERNAL_ROOT`, `THEWORLD_GODOT_CPP_DIR`, `THEWORLD_GODOT_CPP_DEBUG_LIB`, `THEWORLD_GODOT_CPP_RELEASE_LIB`, `THEWORLD_LIB_DIR`, `THEWORLD_NATIVE_DIR`, `THEWORLD_DEPLOY_NATIVE=OFF`.
- `GODOT_BIN` sovrascrive l'eseguibile Godot usato dagli script (default `../godot/bin/godot.linuxbsd.editor.x86_64` o `...editor.dev.x86_64`).
- I test nativi usano `cmake/PortableTest.h`; eseguili dopo modifiche a C/C++ che riguardano logica coperta. `TheWorld_MapManager_UnitTest` contiene `TestMethodAddAndEraseWD1..3`, che richiedono un database configurato e **disposable**: non lanciarli su dati reali.

## Controlli di build e qualità del codice

- **Build:** configurare da `build/CMakeLists.txt` in una directory separata, ad esempio `build/out/cmake-linux`, e compilare il target interessato:
  - `cmake -S build -B build/out/cmake-linux -DCMAKE_BUILD_TYPE=Debug -DCMAKE_EXPORT_COMPILE_COMMANDS=ON`
  - `cmake --build build/out/cmake-linux --target TerrainTechDemo --parallel`
  Su Windows usare la configurazione `Debug|x64` o `Release|x64` e, se serve `clang-tidy`, generare `compile_commands.json` dalla configurazione CMake corrispondente.
- **Clang-Tidy:** eseguirlo solo quando disponibile e per modifiche a sorgenti C/C++, limitato ai file modificati del repository/submodule interessato e usando `compile_commands.json` della configurazione corrente. Non eseguirlo su `../godot`, `../godot-cpp`, `eigen`, `GSL`, `jsoncpp`, `plog`, `PROJ`, file generati o directory di build.
- **Codespell (opzionale):** limitarlo ai file di testo modificati e tracciati; escludere build, asset, file binari e submodule di terze parti. Usare una whitelist per termini italiani e identificativi legacy; non è richiesto per attività di sola documentazione.
- **Criterio di accettazione:** zero errori di compilazione e nessun nuovo warning nei file toccati rispetto al baseline; non inseguire warning preesistenti in file non modificati.
- **Refusi:** non rinominare identificativi esistenti come pulizia occasionale; farlo solo in un intervento dedicato verificando API, binding, script, dati e test. Non cambiare parole italiane in commenti, documentazione o stringhe UI salvo errori ortografici reali; i commenti nel codice restano in inglese.

## Convenzioni e vincoli tecnici

- **C++:** C++20 con estensioni disabilitate (`CXX_EXTENSIONS OFF`), C11 per i sorgenti C; Windows MSVC `/W3 /sdl /permissive- /Zc:__cplusplus /utf-8`; Linux `-Wno-unknown-pragmas`.
- **Encoding e fine riga:** file di testo in UTF-8 senza BOM e fine riga LF, imposti in ogni repository da `.gitattributes` e `.editorconfig`; eccezioni CRLF solo per `.bat`, `.cmd`, `.sln`, `.vcxproj`, `.vcxproj.filters`. Non salvare sorgenti C/C++ con codifiche legacy.
- **Sorgenti espliciti:** non c'è globbing. Quando aggiungi o rimuovi sorgenti aggiorna le liste in `build/CMakeLists.txt` (per `TheWorld_GDN_Viewer`) o nel `CMakeLists.txt` del sotto-progetto interessato e, se presenti, anche i relativi `.vcxproj`/`.filters`.
- **Progetti Windows allineati a CMake:** `build/TerrainTechDemo.sln` e i `.vcxproj` devono restare coerenti con CMake: solo configurazioni `Debug|x64` e `Release|x64`, stesse opzioni MSVC (`/W3 /sdl /permissive- /Zc:__cplusplus /utf-8`), stesse definizioni/include/librerie e test come eseguibili Console (`Application`). Ogni modifica alle opzioni CMake va riportata nei file Visual Studio e viceversa.
- **Test:** quando aggiungi logica di business in C/C++ aggiungi o aggiorna i test nativi nella cartella UnitTest pertinente con il formato `TEST_CLASS`/`TEST_METHOD`/`Assert` di `PortableTest.h`.
- **Librerie e GDExtension:** i target `TheWorld_Utils`, `TheWorld_MapManager`, `TheWorld_GDN_Viewer` sono librerie condivise; i nomi e il suffisso Debug `_d` sono vincolati da `twmain.gdextension` e dai file di configurazione. L'entry symbol esportato è `tw_main_library_init`; la compatibilità minima dichiarata è Godot 4.3, mentre il progetto Godot targetizza Godot 4.8. Se cambi API, simboli o piattaforme aggiorna insieme `twmain.gdextension` e `project.godot`; non cambiare i nomi senza aggiornare tutti i riferimenti.
- **RPATH e deploy:** su Linux le librerie hanno `BUILD_RPATH`/`INSTALL_RPATH` uguali a `$ORIGIN`; `TheWorld_GDN_Viewer` e le dipendenze vengono risolte dalla cartella `native` dell'addon. Le copie automatiche sono governate da `THEWORLD_DEPLOY_NATIVE`/`THEWORLD_NATIVE_DIR`.
- **Configurazione MapManager:** `TheWorld_MapManager.json` deve stare accanto alla libreria (cartella `native` dell'addon) e contiene `DataPathWin`/`DataPathLinux`; le variabili d'ambiente vengono espanse e i percorsi relativi sono risolti rispetto al JSON. `DataPath` legacy resta fallback. Il test MapManager copia automaticamente il file in `build/x64`.
- **Dati MapManager:** `TheWorld_MapManager/Data/Conf/DBJson.json` e `DBSQLLite.json` selezionano mappe e backend; `Data/DBJson`, `Data/DBSqlite` e `Data/Cache` contengono i dati. Non modificare il formato dei file salvati senza considerare la compatibilità dei dati esistenti.
- **Godot:** il progetto `TheWorld` usa Godot 4.8 Forward Plus; l'addon attivo è `res://addons/twviewer/` (plugin `twviewer_plugin.gd`, nodo custom `TWViewer` in `tw_viewer.gd`) con altri addon `compass` e `debug_running_game`. Le risorse e gli shader stanno sotto `TheWorld_Viewer/TheWorld/assets` e `addons/twviewer`.

## Cosa NON fare

- Non modificare `../godot`, `../godot-cpp`, `eigen`, `GSL`, `jsoncpp`, `plog` e `PROJ`.
- Non committare librerie compilate (`.so`, `.dll`, `.a`, `.lib`), output di build o file di cache.
- Non lavorare né committare su `main`/`master` in nessuno dei repository.
- Non rinominare target, simboli di entry o nomi librerie senza aggiornare `twmain.gdextension`, la configurazione dell'addon e i test.
- Non lanciare i test MapManager che scrivono sul database senza un ambiente disposable o autorizzazione esplicita.
- Non usare `scripts/Commit.sh`, `scripts/Commit.bat` o `scripts/CommitAndPush.*` senza autorizzazione esplicita per tutti i repository coinvolti.
- Non aggiornare i submodule read-only né il checkout `godot-cpp` di iniziativa.
