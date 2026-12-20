DEL "C:\Windows\Logs" /F /S /Q
RMDIR "C:\Windows\Logs" /S /Q
MKDIR "C:\Windows\Logs"
DEL "C:\Windows\System32\LogFiles" /F /S /Q
RMDIR "C:\Windows\System32\LogFiles" /S /Q
MKDIR "C:\Windows\System32\LogFiles"
DEL "C:\Windows\SysWOW64\LogFiles" /F /S /Q
RMDIR "C:\Windows\SysWOW64\LogFiles" /S /Q
MKDIR "C:\Windows\SysWOW64\LogFiles"
DEL "C:\Windows\System32\winevt" /F /S /Q
RMDIR "C:\Windows\System32\winevt" /S /Q
MKDIR "C:\Windows\System32\winevt"
MKDIR "C:\Windows\System32\winevt\Logs"
MKDIR "C:\Windows\System32\winevt\TraceFormat"
ICACLS "C:\Windows\System32\winevt" /grant "NT SERVICE\EventLog:(OI)(CI)F" /T /C
