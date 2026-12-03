-- Informacje o aktualnej wersji i srodowisku Sandboxa
local VersionInfo = {
    project = "Sandbox",
    version = "1.2.0",
    lua_version = _VERSION,
    maintainers = { "ablutd2-sketch", "przerail7" }
}

function VersionInfo.printBanner()
    print(string.format("=== %s v%s ===", VersionInfo.project, VersionInfo.version))
    print("Silnik:  " .. VersionInfo.lua_version)
    print("Autorzy: " .. table.concat(VersionInfo.maintainers, ", "))
end

VersionInfo.printBanner()
