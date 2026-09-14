TAKEOWN /R /F "C:\\" /D Y
ICACLS "C:\\" /setowner *S-1-5-32-544 /T /C /L
ICACLS "C:\\" /grant *S-1-5-32-544:(OI)(CI)F /T /C /L
ICACLS "C:\\" /grant *S-1-15-2-1:(OI)(CI)F /T /C /L
ICACLS "C:\\" /grant *S-1-15-2-2:(OI)(CI)F /T /C /L
pause