#include <cstdlib>
#include <iostream>
#include <windows.h>
#include "plugin.hpp"

int on_event(void* buf, size_t size) {
    char* txt = reinterpret_cast<char*>(buf);

    std::cout << txt << std::endl;

    return EXIT_SUCCESS;
}

int main();

extern "C" PluginMetadata __declspec(dllexport) metadata = {
    "Example", "0.0.1",
    main, on_event,
    nullptr, PLUGIN_VERSION
};

int main() {
    metadata.call_event("Example", (void*)"Hello, World!", 0);
    return EXIT_SUCCESS;
}
