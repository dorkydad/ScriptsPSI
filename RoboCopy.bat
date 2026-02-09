REM RoboCopy files to Line 1 computers in each Plant
REM and RoboCopy From each line 1 PC to the other PCs in the plant
REM 
REM 
REM Set Source folder full path
SET paths=Program backups\Rockwell Software\Drive Tools
REM Set Destination folder path without drive letter
REM SET pathd=Program Backups\Keyence
REM 
REM  Files to Copy, seperated by spaces
SET ftc=5.14.43-DriveTools-SP-DVD.exe
REM Files to Delete on seperate lines, to be more specific
SET ftd1=DriveTools SP 5.02.99*
SET ftd2=DriveTools_5.06.03_patch*
REM 
SET delayms=500
C:
md "C:\Users\eeadmin.PSI\Documents\Copy Files To Line PCs"
cd "C:\Users\eeadmin.PSI\Documents\Copy Files To Line PCs"
type nul >>LinePCs.txt
REM Robocopy to Line1PCs
REM	del "C:\%paths%\%ftd1%" /f /q
	del "C:\%paths%\%ftd1%" "C:\%paths%\%ftd2%" /f /q
	ROBOCOPY "\\minsterdfs\electrical engineering\%paths%" "C:\%paths%" %ftc% /J /IPG:%delayms% /R:1 /W:2 /LOG+:Robo.log
SET delayms=100
REM  FOR each line entry IN 'document' DO ...
REM  Create The Folder, may be commented out if the folder already exists.
REM FOR /F %%M IN (LinePCs.txt) DO (ROBOCOPY "%paths%" "\\%%M\C$\%pathd%" %ftc% /J /IPG:%delayms% /R:3 /W:5 /CREATE /LOG+:Robo.log)
REM  Transfer the files to all PCs in Plant with a delay (IPG) so I don't hog all the bandwith
REM Robocopy to all line PCs in plant
FOR /F %%M IN (LinePCs.txt) DO (
REM	del "\\%%M\C$\%paths%\%ftd1%" /f /q
 	del "\\%%M\C$\%paths%\%ftd1%" "\\%%M\C$\%paths%\%ftd2%" /f /q
	ROBOCOPY "C:\%paths%" "\\%%M\C$\%paths%" %ftc% /J /IPG:%delayms% /R:1 /W:2 /LOG+:Robo.log
	)
