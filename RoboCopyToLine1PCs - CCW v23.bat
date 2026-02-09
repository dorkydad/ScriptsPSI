REM RoboCopy files to Line 1 computers in each Plant
REM or RoboCopy to each line PC in the plant from Line 1
REM 
REM 
REM Set Source folder full path
SET paths=Program backups\Rockwell Software\CCWorkbench
REM Set Destination folder path without drive letter
REM SET pathd=Program Backups\Keyence
REM 
REM  Files to Copy, seperated by spaces
SET ftc=23.00.00-CCW-INT*
REM Files to Delete on seperate lines, to be more specific
SET ftd1=22.00.00-CCW-INT-Std-DVD.part*
REM SET ftd2=SafetyDesigner_V2023*
REM 
SET delayms=500
C:
md "C:\Users\eeadmin.PSI\Documents\Copy Files To Line PCs"
cd "C:\Users\eeadmin.PSI\Documents\Copy Files To Line PCs"
REM Robocopy to Line1PCs
	del "C:\%paths%\%ftd1%" /f /q
	ROBOCOPY "\\minsterdfs\electrical engineering\%paths%" "C:\%paths%" %ftc% /J /IPG:%delayms% /R:1 /W:2 /LOG+:Robo.log
REM  FOR each line entry IN 'document' DO ...
REM  Create The Folder, may be commented out if the folder already exists.
REM FOR /F %%M IN (LinePCs.txt) DO (ROBOCOPY "%paths%" "\\%%M\C$\%pathd%" %ftc% /J /IPG:%delayms% /R:3 /W:5 /CREATE /LOG+:Robo.log)
REM  Transfer the files to all PCs in Plant with a delay (IPG) so I don't hog all the bandwith
REM 	del "\\%%M\C$\%paths%\%ftd1%" "\\%%M\C$\%paths%\%ftd2%" /f /q
REM
REM Robocopy to all line PCs in plant
SET delayms=100
FOR /F %%M IN (LinePCs.txt) DO (
	del "\\%%M\C$\%paths%\%ftd1%" /f /q
	ROBOCOPY "C:\%paths%" "\\%%M\C$\%paths%" %ftc% /J /IPG:%delayms% /R:1 /W:2 /LOG+:Robo.log
	)
