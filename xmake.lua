add_rules("mode.debug", "mode.release")
add_rules("plugin.compile_commands.autoupdate", {outputdir = "build"})

if is_plat("linux") then
    set_plat("mingw")
end

set_languages("c++20")

set_targetdir("$(builddir)/bin")

target("PluginExample")

    set_kind("shared")

    add_includedirs("include")
    add_headerfiles("include/**.h*")

    add_files("src/**.mpp")
    add_files("src/**.ixx")
    add_files("src/**.c*")

    set_prefixname("")

    if is_plat("linux") then
        add_cxxflags("-stdlib=libc++", {force = true})
        add_shflags("-static", "-stdlib=libc++", {force = true})
    end
