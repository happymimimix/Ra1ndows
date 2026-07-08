TAKEOWN /R /F "C:\\" /D Y
ICACLS "C:\\" /setintegritylevel (OI)(CI)L
ICACLS "C:\\" /setowner *S-1-5-32-544 /T /C
ICACLS "C:\\" /grant *S-1-5-32-544:(OI)(CI)F /T /C
ICACLS "C:\\" /grant *S-1-15-2-1:(OI)(CI)F /T /C
ICACLS "C:\\" /grant *S-1-15-2-2:(OI)(CI)F /T /C
pause