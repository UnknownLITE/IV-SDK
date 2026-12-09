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
      }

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
         optimize "size"
end
