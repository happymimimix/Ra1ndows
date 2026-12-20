rem Go to system drive
C:
rem Stop hiding shit
ATTRIB -S -H "\*" /D
rem Get around Microsoft's shit code in Explorer.exe
MOVE /Y "\System Volume Information" "\Windows\VolumeInfo"
MKLINK "\System Volume Information" "\Windows\VolumeInfo" /D
rem NO MORE LOCALIZED NAMES
ATTRIB -S -H "\Program Files\desktop.ini"
ATTRIB -S -H "\Program Files (x86)\desktop.ini"
ATTRIB -S -H "\ProgramData\desktop.ini"
ATTRIB -S -H "\Users\desktop.ini"
DEL "\Program Files\desktop.ini" /F /Q
DEL "\Program Files (x86)\desktop.ini" /F /Q
DEL "\ProgramData\desktop.ini" /F /Q
DEL "\Users\desktop.ini" /F /Q
rem This directory structure makes more sense
MOVE /Y "\Program Files" "\Software"
MOVE /Y "\Program Files (x86)" "\Software\WOW6432Node"
MKDIR "\Users\Public\AppData"
MOVE /Y "\ProgramData" "\Users\Public\AppData\Roaming"
MKLINK "\Program Files" "\Software" /D
MKLINK "\Program Files (x86)" "\Software\WOW6432Node" /D
MKLINK "\ProgramData" "\Users\Public\AppData\Roaming" /D
rem Sometimes Windows creates a broken symbolic link here that doesn't even work at all so let's get rid of it first
DEL "\Documents and Settings" /F /Q
RMDIR "\Documents and Settings" /Q
rem Make sure we have the Documents and Settings symlink correctly setup
MKLINK "\Documents and Settings" "\Users" /D
rem Make SysNative available to 64bit apps as well! 
MKLINK "\Windows\SysNative" "\Windows\System32" /D
rem Make 32bit and 64bit programs share the same systemprofile
ATTRIB -S -H "\Windows\System32\config\systemprofile"
ATTRIB -S -H "\Windows\SysWOW64\config\systemprofile"
MOVE /Y "\Windows\System32\config\systemprofile" "\Users\SYSTEM"
MOVE /Y "\Windows\SysWOW64\config\systemprofile" "\Users\SYSTEM"
RMDIR "\Windows\System32\config\systemprofile" /S /Q
RMDIR "\Windows\SysWOW64\config\systemprofile" /S /Q
MKLINK "\Windows\SysNative\config\systemprofile" "\Users\SYSTEM" /D
MKLINK "\Windows\SysWOW64\config\systemprofile" "\Users\SYSTEM" /D
rem Make the SYSTEM user actually usable
XCOPY "\Users\Default\*" "\Users\SYSTEM\" /B /E /V /R /I /G /H /O /C /K /Y
pause