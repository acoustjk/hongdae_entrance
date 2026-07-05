Created At: 2026-05-27T01:04:12Z
Completed At: 2026-05-27T01:04:12Z
File Path: `file:///D:/Personal/RobloxRhythm/src/client/StarterCharacterScripts/Notetest.client.lua`
Total Lines: 714
Total Bytes: 23306
Showing lines 1 to 45
The following code has been modified to include a line number before every line, in the format: <line_number>: <original_line>. Please note that any changes targeting the original code should remove the line number, colon, and leading space.
1: local Players = game:GetService("Players")
2: local ReplicatedStorage = game:GetService("ReplicatedStorage")
3: local RunService = game:GetService("RunService")
4: local UserInputService = game:GetService("UserInputService")
5: local TweenService = game:GetService("TweenService")
6: local Lighting = game:GetService("Lighting")
7: 
8: local player = Players.LocalPlayer
9: local playerGui = player:WaitForChild("PlayerGui")
10: 
11: -- 모듈 폴더 경로
12: local modules = ReplicatedStorage:WaitForChild("Modules")
13: local SongData = require(modules:WaitForChild("SongData"))
14: 
15: -- 리모트 이벤트 경로
16: local RemoteFolder = ReplicatedStorage:WaitForChild("RemoteEvents")
17: local StartSong = RemoteFolder:WaitForChild("StartSong")
18: local HitNote = RemoteFolder:WaitForChild("HitNote")
19: local SelectRole = RemoteFolder:WaitForChild("SelectRole")
20: local ToggleReady = RemoteFolder:WaitForChild("ToggleReady")
21: local UpdateLobbyStatus = RemoteFolder:WaitForChild("UpdateLobbyStatus")
22: local SyncGameStatus = RemoteFolder:WaitForChild("SyncGameStatus")
23: 
24: -- GUI 경로 (로블록스 스튜디오에서 제공하는 원래의 플레이필드 GUI)
25: local rhythmGui = playerGui:WaitForChild("RhythmGui")
26: local playField = rhythmGui:FindFirstChild("PlayField", true)
27: local hitLine = playField:WaitForChild("HitLine")
28: local judgeText = playField:WaitForChild("JudgeText")
29: local noteTemplate = playField:WaitForChild("NoteTemplate")
30: noteTemplate.Visible = false
31: 
32: -- 대기실 진입 시 기본 플레이필드 및 전체 GUI 비활성화
33: rhythmGui.Enabled = false
34: 
35: local lanes = {
36: 	playField:WaitForChild("Lane1"),
37: 	playField:WaitForChild("Lane2"),
38: 	playField:WaitForChild("Lane3"),
39: 	playField:WaitForChild("Lane4"),
40: }
41: 
42: -- 사운드 설정
43: local SoundService = game:GetService("SoundService")
44: local soundName = "RhythmGameMusic"
45: local sound = SoundService:FindFirstChild(soundName)
The above content does NOT show the entire file contents. If you need to view any lines of the file which were not shown to complete your task, call this tool again to view those lines.
