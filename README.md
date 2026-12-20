# TerrainTechDemo

Progetto C++20 con GDExtension per Godot 4, con build CMake multipiattaforma per **Windows (MSVC/Visual Studio 2026)** e **Linux (CLion, GCC o Clang)**.

## Prerequisiti

- CMake 3.22.1 o superiore.
- Windows: Visual Studio 2026 con toolset MSVC v145 e componente CMake.
- Linux: CLion con il proprio toolchain CMake, oppure GCC/Clang e CMake da terminale.
- `godot-cpp` precompilato:
  - Windows: `libgodot-cpp.windows.editor.x86_64.lib` e `libgodot-cpp.windows.template_release.x86_64.lib`.
  - Linux: `libgodot-cpp.linux.template_debug.x86_64.a` e `libgodot-cpp.linux.template_release.x86_64.a`.
- PROJ richiede `sqlite3` in fase di build: su Windows va copiato in `DipendenzeEsterne\sqlite3.exe` oppure aggiunto al `PATH`; su Linux è sufficiente il pacchetto `sqlite3`.

I percorsi precompilati di `godot-cpp` possono essere sovrascritti con `THEWORLD_GODOT_CPP_DEBUG_LIB` e `THEWORLD_GODOT_CPP_RELEASE_LIB`.

## Build Windows (Visual Studio 2026 / MSVC)

Da PowerShell:

```powershell
cmake -S .\build -B .\build\out\cmake -A x64
cmake --build .\build\out\cmake --config Debug --target TerrainTechDemo --parallel
```

Per la Release usare `--config Release`. I test nativi si eseguono con:

```powershell
ctest --test-dir .\build\out\cmake -C Debug --output-on-failure
```

## Build Linux (CLion / GCC / Clang)

In CLion configurare `build/CMakeLists.txt` come file CMake del progetto e scegliere una configurazione `Debug` o `Release`.

Da terminale:

```bash
cmake -S build -B build/out/cmake-linux -DCMAKE_BUILD_TYPE=Debug
cmake --build build/out/cmake-linux --target TerrainTechDemo --parallel
ctest --test-dir build/out/cmake-linux --output-on-failure
```

Per la Release usare `-DCMAKE_BUILD_TYPE=Release`. Il build può usare anche un altro generatore CMake, ad esempio Ninja se disponibile nell'ambiente.

## Output e deploy nell'addon

Le librerie vengono generate in `build/x64` (o nella directory impostata da `THEWORLD_LIB_DIR`):

- Windows: `TheWorld_GDN_Viewer.dll`, `TheWorld_MapManager.dll`, `TheWorld_Utils.dll`; in Debug con suffisso `_d`.
- Linux: `TheWorld_GDN_Viewer.so`, `TheWorld_MapManager.so`, `TheWorld_Utils.so`; in Debug con suffisso `_d`.

Dopo il link, CMake copia automaticamente le librerie della configurazione corrente in `TheWorld_Viewer/TheWorld/addons/twviewer/native`. Su Linux le librerie hanno `RPATH=$ORIGIN`, quindi le dipendenze vengono risolte dalla stessa cartella dell'addon. Disabilitare la copia con `-DTHEWORLD_DEPLOY_NATIVE=OFF` oppure cambiare destinazione con `-DTHEWORLD_NATIVE_DIR=...`.

## Configurazione DataPath

`TheWorld_MapManager.json` contiene due percorsi distinti:

```json
{
	"DataPathWin" : "D:\\TheWorld\\TerrainTechDemo\\TheWorld_MapManager\\Data",
	"DataPathLinux" : "$HOME/Devel/TerrainTechDemo/TheWorld_MapManager/Data"
}
```

`TheWorld_MapManager` legge `DataPathWin` su Windows e `DataPathLinux` su Linux. Le variabili d'ambiente (`$HOME`, `${HOME}`, `%USERPROFILE%`, ...) vengono espanse dal codice; i percorsi relativi sono risolti rispetto alla cartella del file JSON. Le chiavi `DataPath` legacy restano supportate come fallback.

## Test

I test nativi usano un piccolo harness C++ portabile (`cmake/PortableTest.h`) ed eseguibili standard con CTest su entrambe le piattaforme.

`TheWorld_MapManager_UnitTest` verifica `WorldDefiner` e le operazioni su `MapManager`; i test `TestMethodAddAndEraseWD*` richiedono un ambiente database configurato e disposable (come già indicato nel README del progetto di test), mentre `TestMethodCreateWD` non dipende dal database.
