workspace "IVSDKPluginExamples"
   configurations { "Debug", "Release" }
   platforms { "Win32" }

local examples = {
   "LoadFilesExample",
   "PadExample",
   "PoolsExample",
   "SpawnCarExample",
   "SpawnPedExample",
   "TaskExample",
   "TextureOverridesExample",
   "TxdExample",
}

for _, name in ipairs(examples) do
   project(name)
      kind "SharedLib"
      language "C++"
      targetextension ".asi"

      files {
         "./" .. name .. "/**.h",
         "./" .. name .. "/**.hpp",
         "./" .. name .. "/**.cpp",
         "../dependencies/Hooking.Patterns/Hooking.Patterns.cpp",
      }

      includedirs { "$(DXSDK_PATH)", "$(DXSDK_DIR)\\Include", "../src", "../dependencies" }
      libdirs { "$(NETFXKitsDir)Lib\\um\\x86", "$(DXSDK_PATH)", "$(DXSDK_DIR)\\Lib\\x86" }

      cppdialect "C++17"
      functionlevellinking "On"
      intrinsics "On"
      stringpooling "On"
      staticruntime "On"  -- /MT, /MTd in Debug
      buildoptions { "/bigobj" }

      links {
         "SHLWAPI", "kernel32", "user32", "gdi32", "winspool", "comdlg32",
         "advapi32", "shell32", "ole32", "oleaut32", "uuid", "odbc32", "odbccp32",
      }

      filter "platforms:Win32"
         architecture "x86"

      filter { "configurations:Debug" }
         defines { "DEBUG" }
         symbols "On"

      filter { "configurations:Release" }
         defines { "NDEBUG" }
         optimize "On"
end
