local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")
local SoundService = game:GetService("SoundService")
local MarketplaceService = game:GetService("MarketplaceService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Rojo 동기화 확인용 버전 레이블 생성 (화면 좌측 상단)
local existingVersion = playerGui:FindFirstChild("RhythmVersionGui")
if existingVersion then existingVersion:Destroy() end

local versionGui = Instance.new("ScreenGui")
versionGui.Name = "RhythmVersionGui"
versionGui.ResetOnSpawn = false
versionGui.Parent = playerGui

local versionLabel = Instance.new("TextLabel")
versionLabel.Size = UDim2.new(0.3, 0, 0.05, 0)
versionLabel.Position = UDim2.new(0.01, 0, 0.01, 0)
versionLabel.BackgroundTransparency = 0.5
versionLabel.BackgroundColor3 = Color3.new(0, 0, 0)
versionLabel.Text = "Rojo Sync Version: 18:40 (XP Ratio & Track Drop System)"
versionLabel.TextColor3 = Color3.fromRGB(0, 255, 0)
versionLabel.TextSize = 12
versionLabel.TextWrapped = true
versionLabel.Font = Enum.Font.SourceSansBold
versionLabel.Parent = versionGui

-- 모바일 사운드 디버깅을 위한 전역 디버그 함수
local function updateDebugInfo(msg)
	print("[RhythmDebug]", msg)
	if versionLabel then
		versionLabel.Text = "Debug: " .. tostring(msg)
	end
end

local soundName = "GameMusic"
local sound = SoundService:FindFirstChild(soundName)
	or workspace:FindFirstChild(soundName)
	or playerGui:FindFirstChild(soundName)
	or (workspace.CurrentCamera and workspace.CurrentCamera:FindFirstChild(soundName))

if not sound then
	updateDebugInfo("Waiting for GameMusic in SoundService...")
	sound = SoundService:WaitForChild(soundName, 15)
	if sound then
		updateDebugInfo("GameMusic found! parenting to CurrentCamera")
		sound.Parent = workspace.CurrentCamera or workspace
	else
		updateDebugInfo("GameMusic NOT found after 15s timeout!")
	end
else
	updateDebugInfo("GameMusic found! Parent: " .. sound.Parent.Name .. ", parenting to CurrentCamera")
	sound.Parent = workspace.CurrentCamera or workspace
end



-- 모듈 폴더 경로
local modules = ReplicatedStorage:WaitForChild("Modules")
local SongData = require(modules:WaitForChild("SongData"))

-- 리모트 이벤트 경로
local RemoteFolder = ReplicatedStorage:WaitForChild("RemoteEvents")
local StartSong = RemoteFolder:WaitForChild("StartSong")
local HitNote = RemoteFolder:WaitForChild("HitNote")
local SelectRole = RemoteFolder:WaitForChild("SelectRole")
local ToggleReady = RemoteFolder:WaitForChild("ToggleReady")
local UpdateLobbyStatus = RemoteFolder:WaitForChild("UpdateLobbyStatus")
local SyncGameStatus = RemoteFolder:WaitForChild("SyncGameStatus")
local ShowRoleSelection = RemoteFolder:WaitForChild("ShowRoleSelection")
local PromptHireNPC = RemoteFolder:WaitForChild("PromptHireNPC")
local SelectSong = RemoteFolder:WaitForChild("SelectSong")
local SelectDifficulty = RemoteFolder:WaitForChild("SelectDifficulty")

-- 로컬 게임 상태 변수 ( cleanup 루프 내 스코프 접근을 위해 최상단에 선언 )
local gameActive = false
local myAssignedRole = nil
local activeNotes = {}
local gameStartTime = 0
local startTime = 0
local FALL_TIME = SongData.ApproachTime or 1.5
local AUDIO_OFFSET = 0.00
local lobbyGui = nil
local teamStatsGui = nil
local promptGui = nil
local academyGui = nil
local updateAcademyUI
local colorCorrection = nil
local lastLobbyData = nil
local miniCards = {}
local rolePlayers = {}
local judge
local previewSound = nil
local lastPreviewedSong = nil
local previewMuted = false

-- 유저 레벨 및 NPC 성장 데이터 클라이언트 캐시
local myProgress = {
	Level = 1,
	LevelName = "Rookie",
	LifetimeXP = 0,
	SpendableXP = 0,
	NPCLevels = {
		Drum = 1,
		Guitar = 1,
		Bass = 1,
		Keyboard = 1
	},
	NPCLastRenameTimes = {
		Drum = 0,
		Guitar = 0,
		Bass = 0,
		Keyboard = 0
	}
}

-- 점수 자릿수 쉼표 포맷팅 함수
local function formatScore(score)
	local formatted = tostring(score)
	while true do
		local k
		formatted, k = string.gsub(formatted, "^(-?%d+)(%d%d%d)", '%1,%2')
		if k == 0 then
			break
		end
	end
	return formatted
end

-- 레벨에 따른 진척 비율 및 텍스트 범위 정보 반환
local function getLevelProgressRatio(lifetimeXP)
	if lifetimeXP >= 15000 then
		return 1.0, 15000, 15000
	elseif lifetimeXP >= 7000 then
		return (lifetimeXP - 7000) / 8000, lifetimeXP - 7000, 8000
	elseif lifetimeXP >= 3000 then
		return (lifetimeXP - 3000) / 4000, lifetimeXP - 3000, 4000
	elseif lifetimeXP >= 1000 then
		return (lifetimeXP - 1000) / 2000, lifetimeXP - 1000, 2000
	else
		return lifetimeXP / 1000, lifetimeXP, 1000
	end
end

-- 이전 스폰 시 남아있던 ScreenGui 잔해 강제 청소 (ResetOnSpawn = false 대응)
local existingLobby = playerGui:FindFirstChild("RhythmLobbyGui")
if existingLobby then
	existingLobby:Destroy()
end
local existingStats = playerGui:FindFirstChild("RhythmTeamStatsGui")
if existingStats then
	existingStats:Destroy()
end
local existingPrompt = playerGui:FindFirstChild("RhythmPromptGui")
if existingPrompt then
	existingPrompt:Destroy()
end
local existingFail = playerGui:FindFirstChild("RhythmFailGui")
if existingFail then
	existingFail:Destroy()
end
local existingClear = playerGui:FindFirstChild("RhythmClearGui")
if existingClear then
	existingClear:Destroy()
end

-- 플레이필드 GUI 경로 및 동적 레퍼런스 (곡 시작 시 재생성됨)
local rhythmGui = playerGui:WaitForChild("RhythmGui", 10)
if not rhythmGui then
	warn("[RhythmClient] RhythmGui not found in PlayerGui. Creating fallback ScreenGui...")
	rhythmGui = Instance.new("ScreenGui")
	rhythmGui.Name = "RhythmGui"
	rhythmGui.ResetOnSpawn = false
	rhythmGui.Parent = playerGui
end
local playField = nil
local hitLine = nil
local judgeText = nil
local noteTemplate = nil
local lanes = {}

local camera = workspace.CurrentCamera

local function setJumpButtonVisible(visible)
	local char = player.Character
	local humanoid = char and char:FindFirstChildOfClass("Humanoid")
	if humanoid then
		humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping, visible)
		if not visible then
			humanoid.JumpPower = 0
		else
			humanoid.JumpPower = 50
		end
	end
	
	local touchGui = playerGui:FindFirstChild("TouchGui")
	local controlFrame = touchGui and touchGui:FindFirstChild("TouchControlFrame")
	local jumpBtn = controlFrame and controlFrame:FindFirstChild("JumpButton")
	if jumpBtn then
		jumpBtn.Visible = visible
	end
end

local function UpdateResponsiveLayout()
	if not camera then return end
	local size = camera.ViewportSize
	local w, h = size.X, size.Y
	local isPortrait = (w < h)
	
	-- 1. Lobby GUI 조정
	if lobbyGui and lobbyGui.Parent then
		local frame = lobbyGui:FindFirstChild("Frame")
		local card = frame and frame:FindFirstChild("Frame")
		if card then
			local leftPanel = card:FindFirstChild("LeftPanel")
			local rightPanel = card:FindFirstChild("RightPanel")
			if isPortrait then
				card.Size = UDim2.new(0.94, 0, 0.94, 0)
				if leftPanel then
					leftPanel.Size = UDim2.new(1, -20, 0.58, 0)
					leftPanel.Position = UDim2.new(0, 10, 0, 5)
				end
				if rightPanel then
					rightPanel.Size = UDim2.new(1, -20, 0.38, 0)
					rightPanel.Position = UDim2.new(0, 10, 0.58, 0)
					
					-- Reduce copyright notice height by half and text size
					local copyBox = rightPanel:FindFirstChild("CopyrightBox")
					if copyBox then
						copyBox.Size = UDim2.new(0.9, 0, 0, 30)
						local noticeLbl = copyBox:FindFirstChild("NoticeText")
						if noticeLbl then
							noticeLbl.TextSize = 8
						end
					end
				end
			else
				card.Size = UDim2.new(0.78, 0, 0.8, 0)
				if leftPanel then
					leftPanel.Size = UDim2.new(0.5, -20, 1, 0)
					leftPanel.Position = UDim2.new(0, 20, 0, 0)
				end
				if rightPanel then
					rightPanel.Size = UDim2.new(0.5, -30, 0.9, 0)
					rightPanel.Position = UDim2.new(0.5, 10, 0.05, 0)
					
					-- Restore copyright notice height and text size
					local copyBox = rightPanel:FindFirstChild("CopyrightBox")
					if copyBox then
						copyBox.Size = UDim2.new(0.9, 0, 0, 60)
						local noticeLbl = copyBox:FindFirstChild("NoticeText")
						if noticeLbl then
							noticeLbl.TextSize = 9
						end
					end
				end
			end
		end
	end
	
	-- 2. Gameplay PlayField 조정
	if playField and playField.Parent then
		if isPortrait then
			playField.AnchorPoint = Vector2.new(0.5, 1)
			playField.Size = UDim2.new(0.92, 0, 0.72, 0)
			playField.Position = UDim2.new(0.5, 0, 1, 0)
		else
			playField.AnchorPoint = Vector2.new(0.5, 0.5)
			playField.Size = UDim2.new(0.36, 0, 0.85, 0)
			playField.Position = UDim2.new(0.5, 0, 0.45, 0)
		end
	end
	
	-- 3. HUD 및 Monitor Frame 조정
	if teamStatsGui and teamStatsGui.Parent then
		local hudCard = teamStatsGui:FindFirstChild("RhythmHudCard", true)
		local monitor = teamStatsGui:FindFirstChild("BandMonitorFrame", true)
		local listLayout = monitor and monitor:FindFirstChildOfClass("UIListLayout")
		
		if isPortrait then
			if hudCard then
				hudCard.AnchorPoint = Vector2.new(0.5, 0)
				hudCard.Position = UDim2.new(0.5, 0, 0.01, 0)
				hudCard.Size = UDim2.new(0.92, 0, 0, 42)
				
				-- Adjust interior elements of HUD Card to fit compact horizontal layout
				local roleHeader = hudCard:FindFirstChild("RoleHeader")
				if roleHeader then roleHeader.Visible = false end
				
				local scoreTitle = hudCard:FindFirstChild("ScoreTitle")
				if scoreTitle then scoreTitle.Visible = false end
				
				local scoreLabel = hudCard:FindFirstChild("ScoreLabel")
				if scoreLabel then
					scoreLabel.Position = UDim2.new(0.03, 0, 0, 0)
					scoreLabel.Size = UDim2.new(0.45, 0, 1, 0)
					scoreLabel.TextSize = 14
					scoreLabel.TextXAlignment = Enum.TextXAlignment.Left
					scoreLabel.TextYAlignment = Enum.TextYAlignment.Center
				end
				
				local myScoreLabel = hudCard:FindFirstChild("MyScoreLabel")
				if myScoreLabel then
					myScoreLabel.Visible = true
					myScoreLabel.Position = UDim2.new(0.5, 0, 0, 0)
					myScoreLabel.Size = UDim2.new(0.47, 0, 1, 0)
					myScoreLabel.TextSize = 14
					myScoreLabel.TextXAlignment = Enum.TextXAlignment.Right
					myScoreLabel.TextYAlignment = Enum.TextYAlignment.Center
				end
				
				local feverFrame = hudCard:FindFirstChild("FeverFrame")
				if feverFrame then
					feverFrame.Position = UDim2.new(0, 0, 1, -4)
					feverFrame.Size = UDim2.new(1, 0, 0, 4)
					local feverLbl = feverFrame:FindFirstChild("FeverLabel")
					if feverLbl then feverLbl.Visible = false end
				end
			end
			
			if monitor then
				monitor.Visible = true
				monitor.AnchorPoint = Vector2.new(0.5, 0)
				monitor.Size = UDim2.new(0.92, 0, 0, 100)
				monitor.Position = UDim2.new(0.5, 0, 0, 48)
				
				if listLayout then
					listLayout.FillDirection = Enum.FillDirection.Horizontal
					listLayout.Padding = UDim.new(0, 8)
				end
				
				-- Adjust mini cards inside BandMonitorFrame to show mini playfield next to info
				for r, cardData in pairs(miniCards) do
					local card = cardData.card
					if card then
						card.Size = UDim2.new(0.31, 0, 1, 0)
						
						local info = cardData.infoFrame
						if info then
							info.Size = UDim2.new(0.6, 0, 1, 0)
							
							-- Hide icon in portrait
							local icon = info:FindFirstChildOfClass("TextLabel")
							if icon then icon.Visible = false end
							
							if cardData.comboLbl then cardData.comboLbl.Visible = true end
							if cardData.judgeLbl then cardData.judgeLbl.Visible = true end
							
							-- Fit all labels side-by-side or stacked in portrait card
							if cardData.nameLbl then
								cardData.nameLbl.Size = UDim2.new(1, 0, 0.25, 0)
								cardData.nameLbl.Position = UDim2.new(0, 4, 0, 2)
								cardData.nameLbl.TextXAlignment = Enum.TextXAlignment.Left
								cardData.nameLbl.TextSize = 8
							end
							if cardData.scoreLbl then
								cardData.scoreLbl.Size = UDim2.new(1, 0, 0.25, 0)
								cardData.scoreLbl.Position = UDim2.new(0, 4, 0.25, 2)
								cardData.scoreLbl.TextXAlignment = Enum.TextXAlignment.Left
								cardData.scoreLbl.TextSize = 8
							end
							if cardData.comboLbl then
								cardData.comboLbl.Size = UDim2.new(1, 0, 0.25, 0)
								cardData.comboLbl.Position = UDim2.new(0, 4, 0.5, 2)
								cardData.comboLbl.TextXAlignment = Enum.TextXAlignment.Left
								cardData.comboLbl.TextSize = 8
							end
							if cardData.judgeLbl then
								cardData.judgeLbl.Size = UDim2.new(1, 0, 0.25, 0)
								cardData.judgeLbl.Position = UDim2.new(0, 4, 0.75, 2)
								cardData.judgeLbl.TextXAlignment = Enum.TextXAlignment.Left
								cardData.judgeLbl.TextSize = 8
							end
						end
						
						local mp = cardData.miniPlayField
						if mp then
							mp.Visible = true
							mp.Size = UDim2.new(0.38, 0, 0.9, 0)
							mp.Position = UDim2.new(0.6, 0, 0.05, 0)
						end
					end
				end
			end
		else
			-- Restore Landscape Layout
			if hudCard then
				hudCard.AnchorPoint = Vector2.new(1, 1)
				hudCard.Position = UDim2.new(0.98, 0, 0.96, 0)
				hudCard.Size = UDim2.new(0, 240, 0, 130)
				
				local roleHeader = hudCard:FindFirstChild("RoleHeader")
				if roleHeader then
					roleHeader.Visible = true
					roleHeader.Position = UDim2.new(0.05, 0, 0, 12)
					roleHeader.Size = UDim2.new(0.9, 0, 0, 20)
					roleHeader.TextSize = 11
				end
				local scoreTitle = hudCard:FindFirstChild("ScoreTitle")
				if scoreTitle then
					scoreTitle.Visible = true
					scoreTitle.Position = UDim2.new(0.05, 0, 0, 32)
					scoreTitle.Size = UDim2.new(0.9, 0, 0, 14)
					scoreTitle.TextSize = 9
				end
				local scoreLabel = hudCard:FindFirstChild("ScoreLabel")
				if scoreLabel then
					scoreLabel.Position = UDim2.new(0.05, 0, 0, 46)
					scoreLabel.Size = UDim2.new(0.9, 0, 0, 32)
					scoreLabel.TextSize = 28
					scoreLabel.TextXAlignment = Enum.TextXAlignment.Left
					scoreLabel.TextYAlignment = Enum.TextYAlignment.Top
				end
				local myScoreLabel = hudCard:FindFirstChild("MyScoreLabel")
				if myScoreLabel then
					myScoreLabel.Visible = true
					myScoreLabel.Position = UDim2.new(0.05, 0, 0, 74)
					myScoreLabel.Size = UDim2.new(0.9, 0, 0, 14)
					myScoreLabel.TextSize = 10
					myScoreLabel.TextXAlignment = Enum.TextXAlignment.Left
					myScoreLabel.TextYAlignment = Enum.TextYAlignment.Top
				end
				local feverFrame = hudCard:FindFirstChild("FeverFrame")
				if feverFrame then
					feverFrame.Position = UDim2.new(0.05, 0, 0, 96)
					feverFrame.Size = UDim2.new(0.9, 0, 0, 26)
					local feverLbl = feverFrame:FindFirstChild("FeverLabel")
					if feverLbl then
						feverLbl.Visible = true
						feverLbl.Position = UDim2.new(0, 0, 0, 10)
						feverLbl.TextSize = 8
					end
				end
			end
			
			if monitor then
				monitor.Visible = true
				monitor.AnchorPoint = Vector2.new(0, 0)
				monitor.Size = UDim2.new(0.24, 0, 0.65, 0)
				monitor.Position = UDim2.new(0.02, 0, 0.22, 0)
				
				if listLayout then
					listLayout.FillDirection = Enum.FillDirection.Vertical
					listLayout.Padding = UDim.new(0, 12)
				end
				
				for r, cardData in pairs(miniCards) do
					local card = cardData.card
					if card then
						card.Size = UDim2.new(1, 0, 0.28, 0)
						
						local info = cardData.infoFrame
						if info then
							local showNotes = (camera.ViewportSize.X >= 800)
							info.Size = showNotes and UDim2.new(0.65, 0, 1, 0) or UDim2.new(1, 0, 1, 0)
							
							local icon = info:FindFirstChildOfClass("TextLabel")
							if icon then icon.Visible = true end
							
							if cardData.comboLbl then cardData.comboLbl.Visible = true end
							if cardData.judgeLbl then cardData.judgeLbl.Visible = true end
							
							if cardData.nameLbl then
								cardData.nameLbl.Size = UDim2.new(0.6, 0, 0.2, 0)
								cardData.nameLbl.Position = UDim2.new(0.35, 0, 0.20, 0)
								cardData.nameLbl.TextXAlignment = Enum.TextXAlignment.Left
								cardData.nameLbl.TextSize = 11
							end
							if cardData.scoreLbl then
								cardData.scoreLbl.Size = UDim2.new(0.6, 0, 0.18, 0)
								cardData.scoreLbl.Position = UDim2.new(0.35, 0, 0.41, 0)
								cardData.scoreLbl.TextXAlignment = Enum.TextXAlignment.Left
								cardData.scoreLbl.TextSize = 10
							end
							if cardData.comboLbl then
								cardData.comboLbl.Size = UDim2.new(0.6, 0, 0.18, 0)
								cardData.comboLbl.Position = UDim2.new(0.35, 0, 0.61, 0)
								cardData.comboLbl.TextXAlignment = Enum.TextXAlignment.Left
								cardData.comboLbl.TextSize = 10
							end
							if cardData.judgeLbl then
								cardData.judgeLbl.Size = UDim2.new(0.6, 0, 0.18, 0)
								cardData.judgeLbl.Position = UDim2.new(0.35, 0, 0.81, 0)
								cardData.judgeLbl.TextXAlignment = Enum.TextXAlignment.Left
								cardData.judgeLbl.TextSize = 10
							end
						end
						
						local mp = cardData.miniPlayField
						if mp then
							local showNotes = (camera.ViewportSize.X >= 800)
							mp.Visible = showNotes
							mp.Size = UDim2.new(0.3, 0, 0.85, 0)
							mp.Position = UDim2.new(0.65, 0, 0.075, 0)
						end
					end
				end
			end
		end
	end

	-- 4. Academy GUI 조정
	if academyGui and academyGui.Parent then
		local board = academyGui:FindFirstChild("AcademyBoard", true)
		if board then
			local leftPanel = board:FindFirstChild("LeftPanel")
			local rightPanel = board:FindFirstChild("RightPanel")
			local closeBtn = board:FindFirstChild("CloseButton")
			if isPortrait then
				board.Size = UDim2.new(0.94, 0, 0.94, 0)
				if leftPanel then
					leftPanel.Size = UDim2.new(1, -20, 0.38, 0)
					leftPanel.Position = UDim2.new(0, 10, 0, 20)
				end
				if rightPanel then
					rightPanel.Size = UDim2.new(1, -20, 0.52, 0)
					rightPanel.Position = UDim2.new(0, 10, 0.44, 0)
				end
				if closeBtn then
					closeBtn.Position = UDim2.new(0.90, 0, 0.01, 0)
					closeBtn.Size = UDim2.new(0.08, 0, 0.05, 0)
				end
			else
				board.Size = UDim2.new(0.75, 0, 0.72, 0)
				if leftPanel then
					leftPanel.Size = UDim2.new(0.32, 0, 0.9, 0)
					leftPanel.Position = UDim2.new(0.03, 0, 0.05, 0)
				end
				if rightPanel then
					rightPanel.Size = UDim2.new(0.58, 0, 0.9, 0)
					rightPanel.Position = UDim2.new(0.38, 0, 0.05, 0)
				end
				if closeBtn then
					closeBtn.Position = UDim2.new(0.93, 0, 0.03, 0)
					closeBtn.Size = UDim2.new(0.05, 0, 0.07, 0)
				end
			end
		end
	end

	-- 5. Prompt GUI 조정
	if promptGui and promptGui.Parent then
		local card = promptGui:FindFirstChild("PromptCard", true)
		if card then
			if isPortrait then
				card.Size = UDim2.new(0.85, 0, 0.35, 0)
			else
				card.Size = UDim2.new(0.3, 300, 0.2, 120)
			end
		end
	end
end

if camera then
	camera:GetPropertyChangedSignal("ViewportSize"):Connect(UpdateResponsiveLayout)
end

-- [최우선 처리] 대기실 진입 및 게임 도중 기존 정적 플레이필드 구성요소를 감시 및 파괴하는 루프
task.spawn(function()
	while true do
		local currentRhythmGui = playerGui:FindFirstChild("RhythmGui")
		if currentRhythmGui then
			rhythmGui = currentRhythmGui
			
			-- 대기실 진입 시 혹은 게임 도중 RhythmGui 비활성화 관리 (우리가 직접 활성화하기 전까지)
			if not gameActive and currentRhythmGui.Enabled then
				currentRhythmGui.Enabled = false
			end
			
			-- SafeArea 파괴 (기존 정적 레이아웃)
			local safeArea = currentRhythmGui:FindFirstChild("SafeArea")
			if safeArea then
				safeArea:Destroy()
				print("[RhythmCleanup] Destroyed old SafeArea")
			end
			
			-- TopBar 파괴 (기존 정적 HUD)
			local topBar = currentRhythmGui:FindFirstChild("TopBar")
			if topBar then
				topBar:Destroy()
				print("[RhythmCleanup] Destroyed old TopBar")
			end
			
			-- MobileInput 파괴 (기존 정적 입력 패드)
			local mobileInput = currentRhythmGui:FindFirstChild("MobileInput")
			if mobileInput then
				mobileInput:Destroy()
				print("[RhythmCleanup] Destroyed old MobileInput")
			end
			
			-- PlayField 파괴 (단, 우리가 동적으로 생성한 신규 PlayField는 제외)
			for _, child in ipairs(currentRhythmGui:GetChildren()) do
				if child.Name == "PlayField" and not child:GetAttribute("IsNew") then
					child:Destroy()
					print("[RhythmCleanup] Destroyed old PlayField")
				end
			end
		end
		task.wait(0.1)
	end
end)

-- 악기별 개별 컨셉 시각 테마 설정
local instrumentThemes = {
	Guitar = {
		MainColor = Color3.fromRGB(0, 230, 255),       -- 네온 블루/시안
		BgColor = Color3.fromRGB(12, 20, 35),
		StrokeColor = Color3.fromRGB(0, 180, 255),
		LaneDividerColor = Color3.fromRGB(15, 60, 90),
		HitLineColor = Color3.fromRGB(180, 245, 255),
		NoteBorderColor = Color3.fromRGB(0, 230, 255),
		EffectType = "Spark",
	},
	Drum = {
		MainColor = Color3.fromRGB(255, 60, 80),        -- 네온 크림슨 레드
		BgColor = Color3.fromRGB(30, 12, 18),
		StrokeColor = Color3.fromRGB(255, 30, 60),
		LaneDividerColor = Color3.fromRGB(90, 20, 30),
		HitLineColor = Color3.fromRGB(255, 200, 210),
		NoteBorderColor = Color3.fromRGB(255, 60, 80),
		EffectType = "Ripple",
	},
	Bass = {
		MainColor = Color3.fromRGB(150, 50, 255),      -- 네온 바이올렛
		BgColor = Color3.fromRGB(18, 12, 30),
		StrokeColor = Color3.fromRGB(130, 30, 255),
		LaneDividerColor = Color3.fromRGB(50, 15, 90),
		HitLineColor = Color3.fromRGB(230, 180, 255),
		NoteBorderColor = Color3.fromRGB(150, 50, 255),
		EffectType = "Shake",
	},
	Keyboard = {
		MainColor = Color3.fromRGB(255, 180, 0),       -- 네온 골드
		BgColor = Color3.fromRGB(25, 20, 12),
		StrokeColor = Color3.fromRGB(255, 160, 0),
		LaneDividerColor = Color3.fromRGB(90, 55, 15),
		HitLineColor = Color3.fromRGB(255, 230, 180),
		NoteBorderColor = Color3.fromRGB(255, 180, 0),
		EffectType = "Beam",
	}
}

-- 악기별 플레이필드 동적 빌더 함수
local function CreateDynamicPlayField(roleName)
	local theme = instrumentThemes[roleName] or instrumentThemes.Guitar
	
	-- 기존 플레이필드가 남아있다면 제거
	local oldPlayField = rhythmGui:FindFirstChild("PlayField")
	if oldPlayField then
		oldPlayField:Destroy()
	end
	
	-- 1. 메인 플레이필드 프레임 생성
	playField = Instance.new("Frame")
	playField.Name = "PlayField"
	playField:SetAttribute("IsNew", true) -- 신규 플레이필드 식별용 속성 부여
	playField.Size = UDim2.new(0.36, 0, 0.85, 0)
	playField.Position = UDim2.new(0.5, 0, 0.45, 0)
	playField.AnchorPoint = Vector2.new(0.5, 0.5)
	playField.BackgroundColor3 = theme.BgColor
	playField.BackgroundTransparency = 0.35
	playField.ClipsDescendants = false -- 이펙트 잘림 방지
	playField.Parent = rhythmGui
	
	local pfCorner = Instance.new("UICorner")
	pfCorner.CornerRadius = UDim.new(0, 16)
	pfCorner.Parent = playField
	
	local pfStroke = Instance.new("UIStroke")
	pfStroke.Color = theme.StrokeColor
	pfStroke.Thickness = 2
	pfStroke.Transparency = 0.5
	pfStroke.Parent = playField
	
	-- 2. 4개 레인 및 구분선/베이스 전용 디자인 설치
	lanes = {}
	for i = 1, 4 do
		local laneIndex = i
		local laneFrame = Instance.new("Frame")
		laneFrame.Name = "Lane" .. i
		laneFrame.Size = UDim2.new(0.25, 0, 1, 0)
		laneFrame.Position = UDim2.new((i-1)*0.25, 0, 0, 0)
		laneFrame.BackgroundTransparency = 1
		laneFrame.ClipsDescendants = false -- 이펙트 잘림 방지
		laneFrame.ZIndex = 5 -- 콤보 레이블(ZIndex=2)보다 위에 렌더링되도록 설정
		laneFrame.Parent = playField
		
		lanes[i] = laneFrame
		
		-- 레인간 구분선
		if i < 4 then
			local divider = Instance.new("Frame")
			divider.Name = "Divider"
			divider.Size = UDim2.new(0, 1, 1, 0)
			divider.Position = UDim2.new(1, -1, 0, 0)
			divider.BackgroundColor3 = theme.LaneDividerColor
			divider.BackgroundTransparency = 0.3
			divider.BorderSizePixel = 0
			divider.Parent = laneFrame
		end
		
		-- 베이스 현 디자인 추가
		if theme.EffectType == "Shake" then
			local stringLine = Instance.new("Frame")
			stringLine.Name = "String"
			stringLine.Size = UDim2.new(0, 3, 1, 0)
			stringLine.Position = UDim2.new(0.5, -1, 0, 0)
			stringLine.BackgroundColor3 = theme.MainColor
			stringLine.BackgroundTransparency = 0.7
			stringLine.BorderSizePixel = 0
			stringLine.Parent = laneFrame
		end
		
		-- 하단 입력 반응 패드 (모바일 터치 최적화: 가로 전체 채우고 세로 영역 확장, Modal 제거하여 터치 간섭 차단)
		local pad = Instance.new("TextButton")
		pad.Name = "KeyPad"
		pad.Size = UDim2.new(1.0, 0, 0.16, 0)
		pad.Position = UDim2.new(0, 0, 0.84, 0)
		pad.BackgroundColor3 = theme.MainColor
		pad.BackgroundTransparency = 0.85
		pad.BorderSizePixel = 0
		pad.Text = ""
		pad.AutoButtonColor = false
		pad.Active = true -- 터치 입력 강제 활성화
		pad.ClipsDescendants = false -- 이펙트 잘림 방지
		pad.ZIndex = 10 -- 클릭 선점
		pad.Parent = laneFrame
		
		local padCorner = Instance.new("UICorner")
		padCorner.CornerRadius = UDim.new(0, 8)
		padCorner.Parent = pad
		
		local padStroke = Instance.new("UIStroke")
		padStroke.Color = theme.MainColor
		padStroke.Thickness = 1
		padStroke.Transparency = 0.7
		padStroke.Parent = pad
		
		local keyLabel = Instance.new("TextLabel")
		keyLabel.Size = UDim2.new(1, 0, 1, 0)
		keyLabel.BackgroundTransparency = 1
		keyLabel.Text = (i == 1 and "D" or i == 2 and "F" or i == 3 and "J" or i == 4 and "K")
		keyLabel.TextColor3 = Color3.fromRGB(240, 240, 255)
		keyLabel.Font = Enum.Font.GothamBold
		keyLabel.TextSize = 16
		keyLabel.Active = false -- 터치/마우스 이벤트 통과 처리
		keyLabel.ZIndex = 11
		keyLabel.Parent = pad

		-- 터치 및 마우스 입력 바인딩 (PC/모바일 공용 Multi-Touch 완벽 지원 최적 바인딩)
		local lastTouchTime = 0
		
		pad.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.Touch then
				lastTouchTime = os.clock()
				
				-- 클릭/터치 시 0.15초 동안 빨간색으로 강제 플래시하여 이벤트 감지 확인
				pad.BackgroundColor3 = Color3.new(1, 0, 0)
				task.spawn(function()
					task.wait(0.15)
					if pad then
						pad.BackgroundColor3 = theme.MainColor
					end
				end)
				
				judge(laneIndex)
				pad.BackgroundTransparency = 0.5
			elseif input.UserInputType == Enum.UserInputType.MouseButton1 then
				-- 모바일 기기 터치에서 에뮬레이트되는 마우스 이벤트를 디바운싱 처리
				if os.clock() - lastTouchTime > 0.05 then
					pad.BackgroundColor3 = Color3.new(1, 0, 0)
					task.spawn(function()
						task.wait(0.15)
						if pad then
							pad.BackgroundColor3 = theme.MainColor
						end
					end)
					
					judge(laneIndex)
					pad.BackgroundTransparency = 0.5
				end
			end
		end)
		
		pad.InputEnded:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
				pad.BackgroundTransparency = 0.85
			end
		end)
	end
	
	-- 3. 판정선(HitLine) 구성
	hitLine = Instance.new("Frame")
	hitLine.Name = "HitLine"
	hitLine.Size = UDim2.new(1, 0, 0.015, 0)
	hitLine.Position = UDim2.new(0, 0, 0.85, 0)
	hitLine.BackgroundColor3 = theme.HitLineColor
	hitLine.BackgroundTransparency = 0.1
	hitLine.BorderSizePixel = 0
	hitLine.Parent = playField
	
	local hlCorner = Instance.new("UICorner")
	hlCorner.CornerRadius = UDim.new(0, 4)
	hlCorner.Parent = hitLine
	
	local hlStroke = Instance.new("UIStroke")
	hlStroke.Color = theme.MainColor
	hlStroke.Thickness = 1.5
	hlStroke.Transparency = 0.3
	hlStroke.Parent = hitLine
	
	-- 4. 판정 텍스트(JudgeText) 구성
	judgeText = Instance.new("TextLabel")
	judgeText.Name = "JudgeText"
	judgeText.Size = UDim2.new(1, 0, 0.1, 0)
	judgeText.Position = UDim2.new(0, 0, 0.45, 0)
	judgeText.AnchorPoint = Vector2.new(0, 0.5)
	judgeText.BackgroundTransparency = 1
	judgeText.Text = ""
	judgeText.TextColor3 = theme.MainColor
	judgeText.Font = Enum.Font.GothamBold
	judgeText.TextSize = 24
	judgeText.Visible = false
	judgeText.Parent = playField
	
	local jtScale = Instance.new("UIScale")
	jtScale.Parent = judgeText
	
	-- 5. 캡슐형 네온 노트 템플릿 구성
	noteTemplate = Instance.new("Frame")
	noteTemplate.Name = "NoteTemplate"
	noteTemplate.Size = UDim2.new(0.9, 0, 0, 16)
	noteTemplate.AnchorPoint = Vector2.new(0.05, 0)
	noteTemplate.BackgroundColor3 = Color3.fromRGB(30, 25, 45)
	noteTemplate.BorderSizePixel = 0
	noteTemplate.Visible = false
	noteTemplate.Parent = playField
	
	local ntCorner = Instance.new("UICorner")
	ntCorner.CornerRadius = UDim.new(0, 8)
	ntCorner.Parent = noteTemplate
	
	local ntStroke = Instance.new("UIStroke")
	ntStroke.Color = theme.NoteBorderColor
	ntStroke.Thickness = 2.5
	ntStroke.Transparency = 0.1
	ntStroke.Parent = noteTemplate
	
	-- 6. 콤보 레이블 (플레이필드 중앙에 배치, 노트 뒷배경으로 렌더링)
	local comboLbl = Instance.new("TextLabel")
	comboLbl.Name = "ComboLabel"
	comboLbl.Size = UDim2.new(1, 0, 0.15, 0)
	comboLbl.Position = UDim2.new(0.5, 0, 0.38, 0)
	comboLbl.AnchorPoint = Vector2.new(0.5, 0.5)
	comboLbl.BackgroundTransparency = 1
	comboLbl.Text = ""
	comboLbl.TextColor3 = theme.MainColor
	comboLbl.Font = Enum.Font.GothamBold
	comboLbl.TextSize = 38
	comboLbl.TextTransparency = 0.55 -- 살짝 은은하게 뒤에서 비치도록 투명도 조절
	comboLbl.ZIndex = 2 -- 노트보다 아래, 배경보다 위
	comboLbl.Parent = playField
	
	local comboScale = Instance.new("UIScale")
	comboScale.Parent = comboLbl
	UpdateResponsiveLayout()
end

-- 타격 성공 리액션 효과 함수
local function triggerHitEffect(laneNumber, judgment)
	if judgment == "MISS" then return end
	
	local theme = instrumentThemes[myAssignedRole]
	if not theme then return end
	
	local lane = lanes[laneNumber]
	if not lane then return end
	
	local pad = lane:FindFirstChild("KeyPad")
	
	-- 1. 공통 반응: 패드 일시 발광
	if pad then
		pad.BackgroundTransparency = 0.4
		TweenService:Create(pad, TweenInfo.new(0.2), {BackgroundTransparency = 0.85}):Play()
	end
	
	-- 2. 악기 특화 이펙트
	if theme.EffectType == "Shake" then
		-- 베이스: 묵직한 카메라 진동 (Humanoid.CameraOffset 활용하여 기본 카메라 스크립트 충돌 방지)
		local character = player.Character
		local humanoid = character and character:FindFirstChildOfClass("Humanoid")
		if humanoid then
			task.spawn(function()
				for idx = 1, 6 do
					local xOffset = math.random(-15, 15) / 100
					local yOffset = math.random(-15, 15) / 100
					humanoid.CameraOffset = Vector3.new(xOffset, yOffset, 0)
					task.wait(0.02)
				end
				humanoid.CameraOffset = Vector3.new(0, 0, 0)
			end)
		end
	elseif theme.EffectType == "Ripple" then
		-- 드럼: 확장 동심원 파동
		if pad then
			local ripple = Instance.new("Frame")
			ripple.Size = UDim2.new(1, 0, 1, 0)
			ripple.Position = UDim2.new(0, 0, 0, 0)
			ripple.BackgroundColor3 = theme.MainColor
			ripple.BackgroundTransparency = 0.5
			ripple.Parent = pad
			
			local corner = Instance.new("UICorner")
			corner.CornerRadius = UDim.new(0, 8)
			corner.Parent = ripple
			
			local stroke = Instance.new("UIStroke")
			stroke.Color = theme.MainColor
			stroke.Thickness = 2
			stroke.Parent = ripple
			
			TweenService:Create(ripple, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
				Size = UDim2.new(2.2, 0, 2.2, 0),
				Position = UDim2.new(-0.6, 0, -0.6, 0),
				BackgroundTransparency = 1
			}):Play()
			TweenService:Create(stroke, TweenInfo.new(0.3), {Transparency = 1}):Play()
			
			task.spawn(function()
				task.wait(0.35)
				ripple:Destroy()
			end)
		end
	elseif theme.EffectType == "Spark" then
		-- 기타: 전기 스파크 및 플리커
		if pad then
			local spark = Instance.new("Frame")
			spark.Size = UDim2.new(1, 0, 4, 0)
			spark.Position = UDim2.new(0, 0, -4, 0)
			spark.BackgroundTransparency = 0.3
			spark.BackgroundColor3 = theme.MainColor
			spark.Parent = pad
			
			local gradient = Instance.new("UIGradient")
			gradient.Rotation = 90
			gradient.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, theme.MainColor),
				ColorSequenceKeypoint.new(1, theme.BgColor)
			})
			gradient.Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 0.2),
				NumberSequenceKeypoint.new(1, 1)
			})
			gradient.Parent = spark
			
			task.spawn(function()
				spark.BackgroundTransparency = 0.3
				task.wait(0.03)
				spark.BackgroundTransparency = 0.7
				task.wait(0.02)
				spark.BackgroundTransparency = 0.4
				
				TweenService:Create(spark, TweenInfo.new(0.2), {BackgroundTransparency = 1}):Play()
				task.wait(0.25)
				spark:Destroy()
			end)
		end
	elseif theme.EffectType == "Beam" then
		-- 키보드: 건반 수직 건반빔
		if pad then
			local beam = Instance.new("Frame")
			beam.Size = UDim2.new(0.8, 0, 6, 0)
			beam.Position = UDim2.new(0.1, 0, -6, 0)
			beam.BackgroundColor3 = theme.MainColor
			beam.BackgroundTransparency = 0.2
			beam.Parent = pad
			
			local gradient = Instance.new("UIGradient")
			gradient.Rotation = 90
			gradient.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, theme.MainColor),
				ColorSequenceKeypoint.new(1, theme.BgColor)
			})
			gradient.Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 0),
				NumberSequenceKeypoint.new(1, 1)
			})
			gradient.Parent = beam
			
			TweenService:Create(beam, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
				Size = UDim2.new(0.8, 0, 0, 0),
				Position = UDim2.new(0.1, 0, 0, 0)
			}):Play()
			
			task.spawn(function()
				task.wait(0.25)
				beam:Destroy()
			end)
		end
	end
end

local function ShowVisualCountdown(number)
	if not rhythmGui then return end
	
	print(string.format("[CountdownDebug] ShowVisualCountdown called with number: %s at elapsed: %.3f seconds (gameActive: %s)", tostring(number), os.clock() - startTime, tostring(gameActive)))
	
	local countLabel = Instance.new("TextLabel")
	countLabel.Name = "CountdownLabel"
	countLabel.Size = UDim2.new(0, 200, 0, 200)
	countLabel.Position = UDim2.new(0.5, 0, 0.4, 0)
	countLabel.AnchorPoint = Vector2.new(0.5, 0.5)
	countLabel.BackgroundTransparency = 1
	countLabel.Text = tostring(number)
	
	local colors = {
		[3] = Color3.fromRGB(255, 90, 95),   -- Red
		[2] = Color3.fromRGB(255, 180, 0),  -- Orange/Yellow
		[1] = Color3.fromRGB(0, 220, 120),   -- Green
		[4] = Color3.fromRGB(0, 150, 255)   -- Blue
	}
	countLabel.TextColor3 = colors[number] or Color3.new(1, 1, 1)
	countLabel.Font = Enum.Font.GothamBlack
	countLabel.TextSize = 10
	countLabel.Parent = rhythmGui
	
	local tweenInfo = TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
	local scaleTween = TweenService:Create(countLabel, tweenInfo, {TextSize = 140})
	scaleTween:Play()
	
	task.delay(0.4, function()
		local fadeTweenInfo = TweenInfo.new(0.2, Enum.EasingStyle.Linear)
		local fadeTween = TweenService:Create(countLabel, fadeTweenInfo, {TextTransparency = 1, TextSize = 180})
		fadeTween.Completed:Connect(function()
			countLabel:Destroy()
		end)
		fadeTween:Play()
	end)
end

local function playSongPreview(songId)
	if previewSound then
		previewSound:Stop()
		previewSound:Destroy()
		previewSound = nil
	end
	
	if not songId or songId == "Random" then return end
	if previewMuted then return end
	
	local songData = SongData.Songs[songId]
	if not songData or not songData.SoundId or songData.SoundId == "" then return end
	
	previewSound = Instance.new("Sound")
	previewSound.Name = "SongPreviewSound"
	previewSound.SoundId = songData.SoundId
	previewSound.Volume = 0
	previewSound.TimePosition = songData.PreviewStart or 30
	previewSound.Parent = workspace.CurrentCamera or workspace
	
	previewSound:Play()
	
	local duration = songData.PreviewDuration or 8
	local tweenIn = TweenService:Create(previewSound, TweenInfo.new(0.5), {Volume = 0.5})
	tweenIn:Play()
	
	task.spawn(function()
		local mySound = previewSound
		while previewSound == mySound and previewSound.Playing do
			task.wait(duration - 0.5)
			if previewSound ~= mySound or not previewSound.Playing then break end
			
			local tweenOut = TweenService:Create(previewSound, TweenInfo.new(0.5), {Volume = 0})
			tweenOut:Play()
			task.wait(0.5)
			
			if previewSound ~= mySound or not previewSound.Playing then break end
			
			previewSound.TimePosition = songData.PreviewStart or 30
			local tweenInRepeat = TweenService:Create(previewSound, TweenInfo.new(0.5), {Volume = 0.5})
			tweenInRepeat:Play()
		end
	end)
end

local function togglePreviewMute(muteBtn)
	previewMuted = not previewMuted
	if previewMuted then
		muteBtn.Text = "🔇 미리듣기 켜기"
		muteBtn.TextColor3 = Color3.fromRGB(180, 170, 195)
		muteBtn.BackgroundColor3 = Color3.fromRGB(60, 50, 80)
		if previewSound then
			previewSound:Stop()
			previewSound:Destroy()
			previewSound = nil
		end
	else
		muteBtn.Text = "🔊 미리듣기 끄기"
		muteBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
		muteBtn.BackgroundColor3 = Color3.fromRGB(110, 30, 180)
		
		local currentSong = "DontCry"
		if lastLobbyData and lastLobbyData.UserSongs then
			currentSong = lastLobbyData.UserSongs[player.Name] or "DontCry"
		end
		playSongPreview(currentSong)
	end
end

local function CreateLobbyUI(venueName)
	venueName = venueName or "4PLAYER"
	local existing = playerGui:FindFirstChild("RhythmLobbyGui")
	if existing then
		existing:Destroy()
	end
	
	local function setHoverAnimation(btn, stroke)
		btn.MouseEnter:Connect(function()
			TweenService:Create(btn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(60, 52, 100), BackgroundTransparency = 0.2}):Play()
		end)
		btn.MouseLeave:Connect(function()
			TweenService:Create(btn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(45, 38, 77), BackgroundTransparency = 0.4}):Play()
		end)
	end

	lobbyGui = Instance.new("ScreenGui")
	lobbyGui.Name = "RhythmLobbyGui"
	lobbyGui.ResetOnSpawn = false
	lobbyGui.Parent = playerGui
	
	-- 전체 배경 프레임 (다크 글라스모피즘 스타일)
	local bgFrame = Instance.new("Frame")
	bgFrame.Size = UDim2.new(1, 0, 1, 0)
	bgFrame.BackgroundColor3 = Color3.fromRGB(15, 12, 28)
	bgFrame.BackgroundTransparency = 0.15
	bgFrame.Parent = lobbyGui
	
	-- 메인 카드 (좌측/우측 2분할 레이아웃으로 크기 상향)
	local card = Instance.new("Frame")
	card.Size = UDim2.new(0.78, 0, 0.8, 0)
	card.Position = UDim2.new(0.5, 0, 0.5, 0)
	card.AnchorPoint = Vector2.new(0.5, 0.5)
	card.BackgroundColor3 = Color3.fromRGB(30, 25, 55)
	card.BackgroundTransparency = 0.25
	card.Parent = bgFrame
	
	local cardCorner = Instance.new("UICorner")
	cardCorner.CornerRadius = UDim.new(0, 20)
	cardCorner.Parent = card
	
	local cardStroke = Instance.new("UIStroke")
	cardStroke.Color = Color3.fromRGB(130, 90, 230)
	cardStroke.Thickness = 2
	cardStroke.Transparency = 0.5
	cardStroke.Parent = card
	
	-- 메인 패널 (좌측에 악기선택 및 시작/퇴장 버튼 배치)
	local leftPanel = Instance.new("Frame")
	leftPanel.Name = "LeftPanel"
	leftPanel.Size = UDim2.new(0.5, -20, 1, 0)
	leftPanel.Position = UDim2.new(0, 20, 0, 0)
	leftPanel.BackgroundTransparency = 1
	leftPanel.Parent = card
	
	-- 제목 ("악기선택")
	local title = Instance.new("TextLabel")
	title.Size = UDim2.new(1, 0, 0.16, 0)
	title.BackgroundTransparency = 1
	title.Text = "악기선택"
	title.TextColor3 = Color3.fromRGB(240, 235, 255)
	title.Font = Enum.Font.GothamBold
	title.TextSize = 28
	title.Parent = leftPanel
	
	-- 부제목
	local subtitle = Instance.new("TextLabel")
	subtitle.Size = UDim2.new(1, 0, 0.08, 0)
	subtitle.Position = UDim2.new(0, 0, 0.14, 0)
	subtitle.BackgroundTransparency = 1
	subtitle.Text = "원하시는 악기를 선택하신 후 '선택완료' 버튼을 눌러주세요."
	subtitle.TextColor3 = Color3.fromRGB(160, 150, 190)
	subtitle.Font = Enum.Font.Gotham
	subtitle.TextSize = 12
	subtitle.Parent = leftPanel
	
	-- 악기 파트 선택 컨테이너
	local partsContainer = Instance.new("Frame")
	partsContainer.Name = "Frame" -- 기존 UpdateLobbyStatus 이벤트 핸들러 경로 유지용
	partsContainer.Size = UDim2.new(0.95, 0, 0.45, 0)
	partsContainer.Position = UDim2.new(0.5, 0, 0.28, 0)
	partsContainer.AnchorPoint = Vector2.new(0.5, 0)
	partsContainer.BackgroundTransparency = 1
	partsContainer.Parent = leftPanel
	
	local listLayout = Instance.new("UIListLayout")
	listLayout.FillDirection = Enum.FillDirection.Horizontal
	listLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
	listLayout.VerticalAlignment = Enum.VerticalAlignment.Center
	listLayout.Padding = UDim.new(0, 10)
	listLayout.Parent = partsContainer
	
	-- 각 악기 카드 생성 함수
	local function createInstrumentBtn(roleName, titleText, color)
		-- 공연장별 허용 악기 구성 필터링
		local allowedRoles = {
			["1PLAYER"] = { Keyboard = true },
			["2PLAYER"] = { Drum = true, Keyboard = true },
			["3PLAYER"] = { Keyboard = true, Drum = true, Bass = true },
			["4PLAYER"] = { Guitar = true, Drum = true, Bass = true, Keyboard = true }
		}
		local allowed = allowedRoles[venueName] or allowedRoles["4PLAYER"]
		if not allowed[roleName] then
			return
		end
		
		local btn = Instance.new("TextButton")
		btn.Name = roleName .. "Btn"
		btn.Size = UDim2.new(0.23, 0, 0.95, 0)
		btn.BackgroundColor3 = Color3.fromRGB(45, 38, 77)
		btn.Text = ""
		btn.Modal = true
		btn.Parent = partsContainer
		
		local btnCorner = Instance.new("UICorner")
		btnCorner.CornerRadius = UDim.new(0, 12)
		btnCorner.Parent = btn
		
		local btnStroke = Instance.new("UIStroke")
		btnStroke.Color = color
		btnStroke.Thickness = 1.5
		btnStroke.Transparency = 0.6
		btnStroke.Parent = btn
		
		-- 1. 일러스트 원형 프레임 추가
		local iconBg = Instance.new("Frame")
		iconBg.Name = "IconBg"
		iconBg.Size = UDim2.new(0.55, 0, 0.55, 0)
		iconBg.Position = UDim2.new(0.5, 0, 0.08, 0)
		iconBg.AnchorPoint = Vector2.new(0.5, 0)
		iconBg.BackgroundColor3 = Color3.fromRGB(35, 30, 60)
		iconBg.BackgroundTransparency = 0.4
		iconBg.Parent = btn
		
		local iconAspect = Instance.new("UIAspectRatioConstraint")
		iconAspect.AspectRatio = 1
		iconAspect.Parent = iconBg
		
		local iconCorner = Instance.new("UICorner")
		iconCorner.CornerRadius = UDim.new(0.5, 0)
		iconCorner.Parent = iconBg
		
		local iconStroke = Instance.new("UIStroke")
		iconStroke.Color = color
		iconStroke.Thickness = 1.5
		iconStroke.Transparency = 0.5
		iconStroke.Parent = iconBg
		
		-- 2. 고해상도 이모지 일러스트 추가 (네트워크 로드 및 이미지 ID 변환 이슈가 없는 100% 안전하고 직관적인 방식)
		local instrumentEmojis = {
			Guitar = "🎸",
			Drum = "🥁",
			Bass = "🎻",
			Keyboard = "🎹"
		}
		
		local emojiLbl = Instance.new("TextLabel")
		emojiLbl.Name = "EmojiLabel"
		emojiLbl.Size = UDim2.new(0.6, 0, 0.6, 0)
		emojiLbl.Position = UDim2.new(0.5, 0, 0.5, 0)
		emojiLbl.AnchorPoint = Vector2.new(0.5, 0.5)
		emojiLbl.BackgroundTransparency = 1
		emojiLbl.Text = instrumentEmojis[roleName] or "🎵"
		emojiLbl.TextScaled = true
		emojiLbl.Parent = iconBg
		
		-- 내부 레이블 (악기 명칭)
		local nameLbl = Instance.new("TextLabel")
		nameLbl.Name = "InstrumentName"
		nameLbl.Size = UDim2.new(1, 0, 0.18, 0)
		nameLbl.Position = UDim2.new(0, 0, 0.58, 0)
		nameLbl.BackgroundTransparency = 1
		nameLbl.Text = titleText
		nameLbl.TextColor3 = Color3.new(1, 1, 1)
		nameLbl.Font = Enum.Font.GothamBold
		nameLbl.TextSize = 14
		nameLbl.Parent = btn
		
		-- 내부 레이블 (선점한 플레이어 이름)
		local playerLbl = Instance.new("TextLabel")
		playerLbl.Name = "PlayerName"
		playerLbl.Size = UDim2.new(0.95, 0, 0.16, 0)
		playerLbl.Position = UDim2.new(0.5, 0, 0.78, 0)
		playerLbl.AnchorPoint = Vector2.new(0.5, 0)
		playerLbl.BackgroundTransparency = 1
		playerLbl.Text = "[대기 중]"
		playerLbl.TextColor3 = Color3.fromRGB(150, 140, 175)
		playerLbl.Font = Enum.Font.Gotham
		playerLbl.TextSize = 10
		playerLbl.Parent = btn
		
		btn.MouseEnter:Connect(function()
			if lastLobbyData and lastLobbyData[roleName] ~= "" and lastLobbyData[roleName] ~= player.Name then
				return
			end
			TweenService:Create(btn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(60, 52, 100)}):Play()
		end)
		btn.MouseLeave:Connect(function()
			if lastLobbyData and lastLobbyData[roleName] ~= "" and lastLobbyData[roleName] ~= player.Name then
				return
			end
			if lastLobbyData and lastLobbyData[roleName] == player.Name then
				TweenService:Create(btn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(70, 50, 120)}):Play()
			else
				TweenService:Create(btn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(45, 38, 77)}):Play()
			end
		end)
		
		btn.MouseButton1Click:Connect(function()
			if lastLobbyData and lastLobbyData[roleName] ~= "" and lastLobbyData[roleName] ~= player.Name then
				return
			end
			SelectRole:FireServer(roleName)
		end)
	end
	
	createInstrumentBtn("Guitar", "기타", Color3.fromRGB(0, 205, 140))
	createInstrumentBtn("Drum", "드럼", Color3.fromRGB(255, 90, 95))
	createInstrumentBtn("Bass", "베이스", Color3.fromRGB(0, 150, 255))
	createInstrumentBtn("Keyboard", "키보드", Color3.fromRGB(255, 180, 0))
	
	-- 4. 난이도 선택 행 (LeftPanel의 기존 SongBtn 위치에 배치)
	local diffRow = Instance.new("Frame")
	diffRow.Name = "DiffRow"
	diffRow.Size = UDim2.new(0.85, 0, 0.07, 0)
	diffRow.Position = UDim2.new(0.5, 0, 0.74, 0) -- 현재곡 버튼이 위치하던 곳
	diffRow.AnchorPoint = Vector2.new(0.5, 0)
	diffRow.BackgroundColor3 = Color3.fromRGB(45, 38, 77)
	diffRow.Parent = leftPanel
	
	local diffCorner = Instance.new("UICorner")
	diffCorner.CornerRadius = UDim.new(0, 8)
	diffCorner.Parent = diffRow
	
	local diffStroke = Instance.new("UIStroke")
	diffStroke.Color = Color3.fromRGB(130, 90, 230)
	diffStroke.Thickness = 1
	diffStroke.Transparency = 0.6
	diffStroke.Parent = diffRow

	local diffPrevBtn = Instance.new("TextButton")
	diffPrevBtn.Name = "DiffPrevBtn"
	diffPrevBtn.Size = UDim2.new(0.15, 0, 1, 0)
	diffPrevBtn.Position = UDim2.new(0, 0, 0, 0)
	diffPrevBtn.BackgroundTransparency = 1
	diffPrevBtn.Text = "◀"
	diffPrevBtn.TextColor3 = Color3.fromRGB(240, 235, 255)
	diffPrevBtn.Font = Enum.Font.GothamBold
	diffPrevBtn.TextSize = 14
	diffPrevBtn.Modal = true
	diffPrevBtn.Parent = diffRow

	local diffLbl = Instance.new("TextLabel")
	diffLbl.Name = "DiffLabel"
	diffLbl.Size = UDim2.new(0.7, 0, 1, 0)
	diffLbl.Position = UDim2.new(0.15, 0, 0, 0)
	diffLbl.BackgroundTransparency = 1
	diffLbl.Text = "★★★★★  Lv.5"
	diffLbl.TextColor3 = Color3.fromRGB(255, 215, 0)
	diffLbl.Font = Enum.Font.GothamBold
	diffLbl.TextSize = 13
	diffLbl.Parent = diffRow

	local diffNextBtn = Instance.new("TextButton")
	diffNextBtn.Name = "DiffNextBtn"
	diffNextBtn.Size = UDim2.new(0.15, 0, 1, 0)
	diffNextBtn.Position = UDim2.new(0.85, 0, 0, 0)
	diffNextBtn.BackgroundTransparency = 1
	diffNextBtn.Text = "▶"
	diffNextBtn.TextColor3 = Color3.fromRGB(240, 235, 255)
	diffNextBtn.Font = Enum.Font.GothamBold
	diffNextBtn.TextSize = 14
	diffNextBtn.Modal = true
	diffNextBtn.Parent = diffRow

	local diffList = {"Difficulty5", "Difficulty4", "Difficulty3"}
	local diffLabels = {
		Difficulty5 = "★★★★★  Lv.5",
		Difficulty4 = "★★★★☆  Lv.4",
		Difficulty3 = "★★★☆☆  Lv.3",
	}
	local diffColors = {
		Difficulty5 = Color3.fromRGB(255, 80, 80),
		Difficulty4 = Color3.fromRGB(255, 170, 30),
		Difficulty3 = Color3.fromRGB(80, 220, 100),
	}

	local function changeDifficulty(dir)
		local currentDiff = (lastLobbyData and lastLobbyData.SelectedDifficulty) or "Difficulty5"
		local currentIdx = 1
		for i, d in ipairs(diffList) do
			if d == currentDiff then currentIdx = i break end
		end
		local targetIdx = currentIdx + dir
		if targetIdx < 1 then targetIdx = #diffList
		elseif targetIdx > #diffList then targetIdx = 1
		end
		SelectDifficulty:FireServer(diffList[targetIdx])
	end

	diffPrevBtn.MouseButton1Click:Connect(function() changeDifficulty(-1) end)
	diffNextBtn.MouseButton1Click:Connect(function() changeDifficulty(1) end)

	setHoverAnimation(diffPrevBtn, nil)
	setHoverAnimation(diffNextBtn, nil)
	
	-- 준비 완료 버튼
	local readyBtn = Instance.new("TextButton")
	readyBtn.Name = "ReadyBtn"
	readyBtn.Size = UDim2.new(0.28, 0, 0.08, 0)
	readyBtn.Position = UDim2.new(0.18, 0, 0.84, 0)
	readyBtn.AnchorPoint = Vector2.new(0.5, 0)
	readyBtn.BackgroundColor3 = Color3.fromRGB(70, 60, 90)
	readyBtn.Text = "선택완료"
	readyBtn.TextColor3 = Color3.fromRGB(180, 170, 195)
	readyBtn.Font = Enum.Font.GothamBold
	readyBtn.TextSize = 13
	readyBtn.Active = false
	readyBtn.Modal = true
	readyBtn.Parent = leftPanel
	
	local readyCorner = Instance.new("UICorner")
	readyCorner.CornerRadius = UDim.new(0, 8)
	readyCorner.Parent = readyBtn
	
	readyBtn.MouseButton1Click:Connect(function()
		ToggleReady:FireServer()
	end)

	-- 선택 취소 버튼
	local cancelBtn = Instance.new("TextButton")
	cancelBtn.Name = "CancelBtn"
	cancelBtn.Size = UDim2.new(0.28, 0, 0.08, 0)
	cancelBtn.Position = UDim2.new(0.5, 0, 0.84, 0)
	cancelBtn.AnchorPoint = Vector2.new(0.5, 0)
	cancelBtn.BackgroundColor3 = Color3.fromRGB(70, 60, 90)
	cancelBtn.Text = "선택 취소"
	cancelBtn.TextColor3 = Color3.fromRGB(180, 170, 195)
	cancelBtn.Font = Enum.Font.GothamBold
	cancelBtn.TextSize = 13
	cancelBtn.Active = false
	cancelBtn.Modal = true
	cancelBtn.Parent = leftPanel
	
	local cancelCorner = Instance.new("UICorner")
	cancelCorner.CornerRadius = UDim.new(0, 8)
	cancelCorner.Parent = cancelBtn
	
	cancelBtn.MouseButton1Click:Connect(function()
		SelectRole:FireServer("Cancel")
	end)

	-- 나가기 버튼
	local leaveBtn = Instance.new("TextButton")
	leaveBtn.Name = "LeaveBtn"
	leaveBtn.Size = UDim2.new(0.28, 0, 0.08, 0)
	leaveBtn.Position = UDim2.new(0.82, 0, 0.84, 0)
	leaveBtn.AnchorPoint = Vector2.new(0.5, 0)
	leaveBtn.BackgroundColor3 = Color3.fromRGB(180, 55, 60)
	leaveBtn.Text = "나가기"
	leaveBtn.TextColor3 = Color3.new(1, 1, 1)
	leaveBtn.Font = Enum.Font.GothamBold
	leaveBtn.TextSize = 13
	leaveBtn.Modal = true
	leaveBtn.Parent = leftPanel
	
	local leaveCorner = Instance.new("UICorner")
	leaveCorner.CornerRadius = UDim.new(0, 8)
	leaveCorner.Parent = leaveBtn
	
	leaveBtn.MouseButton1Click:Connect(function()
		SelectRole:FireServer("Leave")
	end)
	
	-- 우측 패널 (곡 상세 정보 및 앨범 자켓)
	local rightPanel = Instance.new("Frame")
	rightPanel.Name = "RightPanel"
	rightPanel.Size = UDim2.new(0.5, -30, 0.9, 0)
	rightPanel.Position = UDim2.new(0.5, 10, 0.05, 0)
	rightPanel.BackgroundTransparency = 0.65
	rightPanel.BackgroundColor3 = Color3.fromRGB(20, 15, 38)
	rightPanel.Parent = card
	
	local rightCorner = Instance.new("UICorner")
	rightCorner.CornerRadius = UDim.new(0, 16)
	rightCorner.Parent = rightPanel
	
	local rightStroke = Instance.new("UIStroke")
	rightStroke.Name = "RightStroke"
	rightStroke.Color = Color3.fromRGB(130, 90, 230)
	rightStroke.Thickness = 1.5
	rightStroke.Transparency = 0.5
	rightStroke.Parent = rightPanel

	-- 세로 배치를 위한 UIListLayout 추가 (오버랩 완벽 방지)
	local rightList = Instance.new("UIListLayout")
	rightList.FillDirection = Enum.FillDirection.Vertical
	rightList.HorizontalAlignment = Enum.HorizontalAlignment.Center
	rightList.VerticalAlignment = Enum.VerticalAlignment.Center
	rightList.SortOrder = Enum.SortOrder.LayoutOrder
	rightList.Padding = UDim.new(0, 10)
	rightList.Parent = rightPanel

	-- 1. 자켓 및 화살표 버튼 컨테이너 (LayoutOrder = 1)
	local jacketContainer = Instance.new("Frame")
	jacketContainer.Name = "JacketContainer"
	jacketContainer.Size = UDim2.new(0.9, 0, 0, 130)
	jacketContainer.BackgroundTransparency = 1
	jacketContainer.LayoutOrder = 1
	jacketContainer.Parent = rightPanel

	-- 앨범 자켓 영역 (Album Jacket Placeholder)
	local jacketFrame = Instance.new("Frame")
	jacketFrame.Name = "JacketFrame"
	jacketFrame.Size = UDim2.new(0, 130, 0, 130)
	jacketFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
	jacketFrame.AnchorPoint = Vector2.new(0.5, 0.5)
	jacketFrame.BackgroundColor3 = Color3.fromRGB(15, 12, 28)
	jacketFrame.Parent = jacketContainer
	
	local jacketCorner = Instance.new("UICorner")
	jacketCorner.CornerRadius = UDim.new(0, 12)
	jacketCorner.Parent = jacketFrame
	
	local jacketStroke = Instance.new("UIStroke")
	jacketStroke.Name = "JacketStroke"
	jacketStroke.Color = Color3.fromRGB(130, 90, 230)
	jacketStroke.Thickness = 2
	jacketStroke.Parent = jacketFrame
	
	local jacketGradient = Instance.new("UIGradient")
	jacketGradient.Name = "JacketGradient"
	jacketGradient.Rotation = 45
	jacketGradient.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(30, 10, 60)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(110, 30, 180))
	})
	jacketGradient.Parent = jacketFrame
	
	local jacketLbl = Instance.new("TextLabel")
	jacketLbl.Name = "JacketLabel"
	jacketLbl.Size = UDim2.new(0.9, 0, 0.9, 0)
	jacketLbl.Position = UDim2.new(0.5, 0, 0.5, 0)
	jacketLbl.AnchorPoint = Vector2.new(0.5, 0.5)
	jacketLbl.BackgroundTransparency = 1
	jacketLbl.Text = "💿\n앨범 자켓 이미지\n[준비중]"
	jacketLbl.TextColor3 = Color3.fromRGB(240, 235, 255)
	jacketLbl.Font = Enum.Font.GothamBold
	jacketLbl.TextSize = 11
	jacketLbl.TextWrapped = true
	jacketLbl.LineHeight = 1.3
	jacketLbl.Parent = jacketFrame

	-- 곡 변경 왼쪽 화살표 버튼
	local prevBtn = Instance.new("TextButton")
	prevBtn.Name = "PrevBtn"
	prevBtn.Size = UDim2.new(0, 32, 0, 44)
	prevBtn.Position = UDim2.new(0.5, -95, 0.5, 0)
	prevBtn.AnchorPoint = Vector2.new(0.5, 0.5)
	prevBtn.BackgroundColor3 = Color3.fromRGB(45, 38, 77)
	prevBtn.BackgroundTransparency = 0.4
	prevBtn.Text = "◀"
	prevBtn.TextColor3 = Color3.fromRGB(240, 235, 255)
	prevBtn.Font = Enum.Font.GothamBold
	prevBtn.TextSize = 14
	prevBtn.Modal = true
	prevBtn.Parent = jacketContainer
	
	local prevCorner = Instance.new("UICorner")
	prevCorner.CornerRadius = UDim.new(0, 8)
	prevCorner.Parent = prevBtn
	
	local prevStroke = Instance.new("UIStroke")
	prevStroke.Name = "PrevStroke"
	prevStroke.Color = Color3.fromRGB(130, 90, 230)
	prevStroke.Thickness = 1.5
	prevStroke.Parent = prevBtn

	-- 곡 변경 오른쪽 화살표 버튼
	local nextBtn = Instance.new("TextButton")
	nextBtn.Name = "NextBtn"
	nextBtn.Size = UDim2.new(0, 32, 0, 44)
	nextBtn.Position = UDim2.new(0.5, 95, 0.5, 0)
	nextBtn.AnchorPoint = Vector2.new(0.5, 0.5)
	nextBtn.BackgroundColor3 = Color3.fromRGB(45, 38, 77)
	nextBtn.BackgroundTransparency = 0.4
	nextBtn.Text = "▶"
	nextBtn.TextColor3 = Color3.fromRGB(240, 235, 255)
	nextBtn.Font = Enum.Font.GothamBold
	nextBtn.TextSize = 14
	nextBtn.Modal = true
	nextBtn.Parent = jacketContainer
	
	local nextCorner = Instance.new("UICorner")
	nextCorner.CornerRadius = UDim.new(0, 8)
	nextCorner.Parent = nextBtn
	
	local nextStroke = Instance.new("UIStroke")
	nextStroke.Name = "NextStroke"
	nextStroke.Color = Color3.fromRGB(130, 90, 230)
	nextStroke.Thickness = 1.5
	nextStroke.Parent = nextBtn

	local function changeSong(direction)
		local songList = {"DontCry", "FunUpbeat", "Random"}
		local current = "DontCry"
		if lastLobbyData and lastLobbyData.UserSongs then
			current = lastLobbyData.UserSongs[player.Name] or "DontCry"
		end
		local currentIdx = 1
		for idx, name in ipairs(songList) do
			if name == current then
				currentIdx = idx
				break
			end
		end
		
		local targetIdx = currentIdx + direction
		if targetIdx < 1 then
			targetIdx = #songList
		elseif targetIdx > #songList then
			targetIdx = 1
		end
		SelectSong:FireServer(songList[targetIdx])
	end

	prevBtn.MouseButton1Click:Connect(function()
		changeSong(-1)
	end)
	
	nextBtn.MouseButton1Click:Connect(function()
		changeSong(1)
	end)
	setHoverAnimation(prevBtn, prevStroke)
	setHoverAnimation(nextBtn, nextStroke)

	-- 2. 곡 상세 정보 컨테이너 (LayoutOrder = 2)
	local infoContainer = Instance.new("Frame")
	infoContainer.Name = "InfoContainer"
	infoContainer.Size = UDim2.new(0.9, 0, 0, 90)
	infoContainer.BackgroundTransparency = 1
	infoContainer.LayoutOrder = 2
	infoContainer.Parent = rightPanel
	
	local infoList = Instance.new("UIListLayout")
	infoList.FillDirection = Enum.FillDirection.Vertical
	infoList.HorizontalAlignment = Enum.HorizontalAlignment.Center
	infoList.SortOrder = Enum.SortOrder.LayoutOrder
	infoList.Padding = UDim.new(0, 4)
	infoList.Parent = infoContainer
	
	local songTitleLbl = Instance.new("TextLabel")
	songTitleLbl.Name = "SongTitle"
	songTitleLbl.Size = UDim2.new(1, 0, 0, 24)
	songTitleLbl.BackgroundTransparency = 1
	songTitleLbl.Text = "Song Title"
	songTitleLbl.TextColor3 = Color3.new(1, 1, 1)
	songTitleLbl.Font = Enum.Font.GothamBold
	songTitleLbl.TextSize = 18
	songTitleLbl.Parent = infoContainer
	
	local artistLbl = Instance.new("TextLabel")
	artistLbl.Name = "Artist"
	artistLbl.Size = UDim2.new(1, 0, 0, 18)
	artistLbl.BackgroundTransparency = 1
	artistLbl.Text = "by Artist"
	artistLbl.TextColor3 = Color3.fromRGB(180, 170, 200)
	artistLbl.Font = Enum.Font.GothamMedium
	artistLbl.TextSize = 13
	artistLbl.Parent = infoContainer
	

	local bpmLbl = Instance.new("TextLabel")
	bpmLbl.Name = "Bpm"
	bpmLbl.Size = UDim2.new(1, 0, 0, 16)
	bpmLbl.BackgroundTransparency = 1
	bpmLbl.Text = "BPM: 120"
	bpmLbl.TextColor3 = Color3.fromRGB(150, 140, 175)
	bpmLbl.Font = Enum.Font.Gotham
	bpmLbl.TextSize = 11
	bpmLbl.Parent = infoContainer
	
	local licenseLbl = Instance.new("TextLabel")
	licenseLbl.Name = "License"
	licenseLbl.Size = UDim2.new(1, 0, 0, 16)
	licenseLbl.BackgroundTransparency = 1
	licenseLbl.Text = "라이선스: CC BY (저작자 표시)"
	licenseLbl.TextColor3 = Color3.fromRGB(130, 90, 230)
	licenseLbl.Font = Enum.Font.GothamBold
	licenseLbl.TextSize = 11
	licenseLbl.Parent = infoContainer

	-- 3. 저작권 상세 고지 박스 (LayoutOrder = 3)
	local copyrightBox = Instance.new("Frame")
	copyrightBox.Name = "CopyrightBox"
	copyrightBox.Size = UDim2.new(0.9, 0, 0, 60)
	copyrightBox.BackgroundColor3 = Color3.fromRGB(15, 12, 28)
	copyrightBox.BackgroundTransparency = 0.5
	copyrightBox.LayoutOrder = 3
	copyrightBox.Parent = rightPanel
	
	local copyCorner = Instance.new("UICorner")
	copyCorner.CornerRadius = UDim.new(0, 8)
	copyCorner.Parent = copyrightBox
	
	local copyStroke = Instance.new("UIStroke")
	copyStroke.Color = Color3.fromRGB(50, 45, 70)
	copyStroke.Thickness = 1
	copyStroke.Parent = copyrightBox
	
	local copyLbl = Instance.new("TextLabel")
	copyLbl.Name = "NoticeText"
	copyLbl.Size = UDim2.new(0.92, 0, 0.85, 0)
	copyLbl.Position = UDim2.new(0.5, 0, 0.5, 0)
	copyLbl.AnchorPoint = Vector2.new(0.5, 0.5)
	copyLbl.BackgroundTransparency = 1
	copyLbl.Text = "Copyright notice here..."
	copyLbl.TextColor3 = Color3.fromRGB(150, 140, 175)
	copyLbl.Font = Enum.Font.Gotham
	copyLbl.TextSize = 9
	copyLbl.TextWrapped = true
	copyLbl.TextXAlignment = Enum.TextXAlignment.Left
	copyLbl.TextYAlignment = Enum.TextYAlignment.Top
	copyLbl.Parent = copyrightBox

	-- 4. 미리듣기 음소거 버튼 (LayoutOrder = 4)
	local muteBtn = Instance.new("TextButton")
	muteBtn.Name = "MuteBtn"
	muteBtn.Size = UDim2.new(0.7, 0, 0, 32)
	muteBtn.LayoutOrder = 4
	
	if previewMuted then
		muteBtn.Text = "🔇 미리듣기 켜기"
		muteBtn.TextColor3 = Color3.fromRGB(180, 170, 195)
		muteBtn.BackgroundColor3 = Color3.fromRGB(60, 50, 80)
	else
		muteBtn.Text = "🔊 미리듣기 끄기"
		muteBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
		muteBtn.BackgroundColor3 = Color3.fromRGB(110, 30, 180)
	end
	
	muteBtn.Font = Enum.Font.GothamBold
	muteBtn.TextSize = 12
	muteBtn.Modal = true
	muteBtn.Parent = rightPanel
	
	local muteCorner = Instance.new("UICorner")
	muteCorner.CornerRadius = UDim.new(0, 8)
	muteCorner.Parent = muteBtn
	
	local muteStroke = Instance.new("UIStroke")
	muteStroke.Color = Color3.fromRGB(130, 90, 230)
	muteStroke.Thickness = 1
	muteStroke.Transparency = 0.6
	muteStroke.Parent = muteBtn
	
	muteBtn.MouseButton1Click:Connect(function()
		togglePreviewMute(muteBtn)
	end)
	
	muteBtn.MouseEnter:Connect(function()
		if previewMuted then
			TweenService:Create(muteBtn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(80, 70, 100)}):Play()
		else
			TweenService:Create(muteBtn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(130, 50, 200)}):Play()
		end
	end)
	muteBtn.MouseLeave:Connect(function()
		if previewMuted then
			TweenService:Create(muteBtn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(60, 50, 80)}):Play()
		else
			TweenService:Create(muteBtn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(110, 30, 180)}):Play()
		end
	end)

	-- (난이도 선택창은 좌측 패널의 기존 SongBtn 위치로 이동됨)
	
	-- 로비 진행도 UI 실시간 갱신 함수 (멤버 트레이닝 패널 삭제로 비워둠)
	local function updateLobbyProgressUI()
	end
	
	-- 이벤트 갱신 함수 글로벌화 (SyncProgress 바인딩용)
	_G.updateLobbyProgressUI = updateLobbyProgressUI
	UpdateResponsiveLayout()
end

---------------------------------------------------
-- 2. 게임 도중 팀 스코어 및 피버 게이지 UI 동적 생성
---------------------------------------------------
local function CreateTeamStatsUI()
	local existing = playerGui:FindFirstChild("RhythmTeamStatsGui")
	if existing then
		existing:Destroy()
	end
	
	teamStatsGui = Instance.new("ScreenGui")
	teamStatsGui.Name = "RhythmTeamStatsGui"
	teamStatsGui.ResetOnSpawn = false
	teamStatsGui.Parent = playerGui
	
	local theme = instrumentThemes[myAssignedRole] or instrumentThemes.Guitar
	
	-- 1. 메인 HUD 카드 (우측 하단 배치)
	local hudCard = Instance.new("Frame")
	hudCard.Name = "RhythmHudCard"
	hudCard.Size = UDim2.new(0, 240, 0, 130)
	hudCard.Position = UDim2.new(0.98, 0, 0.96, 0)
	hudCard.AnchorPoint = Vector2.new(1, 1)
	hudCard.BackgroundColor3 = Color3.fromRGB(15, 12, 25)
	hudCard.BackgroundTransparency = 0.25
	hudCard.Parent = teamStatsGui
	
	local hudCorner = Instance.new("UICorner")
	hudCorner.CornerRadius = UDim.new(0, 16)
	hudCorner.Parent = hudCard
	
	local hudStroke = Instance.new("UIStroke")
	hudStroke.Color = theme.MainColor
	hudStroke.Thickness = 2
	hudStroke.Transparency = 0.5
	hudStroke.Parent = hudCard
	
	-- 2. 역할 헤더 (Role Header)
	local roleHeader = Instance.new("TextLabel")
	roleHeader.Name = "RoleHeader"
	roleHeader.Size = UDim2.new(0.9, 0, 0, 20)
	roleHeader.Position = UDim2.new(0.05, 0, 0, 12)
	roleHeader.BackgroundTransparency = 1
	
	local icon = "🎵"
	local engRole = "BAND MEMBER"
	if myAssignedRole == "Guitar" then icon, engRole = "🎸", "GUITARIST"
	elseif myAssignedRole == "Drum" then icon, engRole = "🥁", "DRUMMER"
	elseif myAssignedRole == "Bass" then icon, engRole = "🎻", "BASSIST"
	elseif myAssignedRole == "Keyboard" then icon, engRole = "🎹", "KEYBOARDIST"
	end
	roleHeader.Text = icon .. " " .. engRole
	roleHeader.TextColor3 = theme.MainColor
	roleHeader.Font = Enum.Font.GothamBold
	roleHeader.TextSize = 11
	roleHeader.TextXAlignment = Enum.TextXAlignment.Left
	roleHeader.Parent = hudCard
	
	-- 3. 점수 레이블
	local scoreTitle = Instance.new("TextLabel")
	scoreTitle.Name = "ScoreTitle"
	scoreTitle.Size = UDim2.new(0.9, 0, 0, 14)
	scoreTitle.Position = UDim2.new(0.05, 0, 0, 32)
	scoreTitle.BackgroundTransparency = 1
	scoreTitle.Text = "TOTAL TEAM SCORE"
	scoreTitle.TextColor3 = Color3.fromRGB(130, 120, 150)
	scoreTitle.Font = Enum.Font.Gotham
	scoreTitle.TextSize = 9
	scoreTitle.TextXAlignment = Enum.TextXAlignment.Left
	scoreTitle.Parent = hudCard
	
	local scoreLbl = Instance.new("TextLabel")
	scoreLbl.Name = "ScoreLabel"
	scoreLbl.Size = UDim2.new(0.9, 0, 0, 32)
	scoreLbl.Position = UDim2.new(0.05, 0, 0, 46)
	scoreLbl.BackgroundTransparency = 1
	scoreLbl.Text = "0"
	scoreLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
	scoreLbl.Font = Enum.Font.GothamBold
	scoreLbl.TextSize = 28
	scoreLbl.TextXAlignment = Enum.TextXAlignment.Left
	scoreLbl.Parent = hudCard
	
	-- 3.5 내 개인 점수 및 콤보 레이블 추가
	local myScoreLbl = Instance.new("TextLabel")
	myScoreLbl.Name = "MyScoreLabel"
	myScoreLbl.Size = UDim2.new(0.9, 0, 0, 14)
	myScoreLbl.Position = UDim2.new(0.05, 0, 0, 74)
	myScoreLbl.BackgroundTransparency = 1
	myScoreLbl.Text = "MY SCORE: 0 (0)"
	myScoreLbl.TextColor3 = Color3.fromRGB(200, 200, 255)
	myScoreLbl.Font = Enum.Font.GothamMedium
	myScoreLbl.TextSize = 10
	myScoreLbl.TextXAlignment = Enum.TextXAlignment.Left
	myScoreLbl.Parent = hudCard
	
	-- 4. 피버 게이지 컨테이너 (하단 배치)
	local feverFrame = Instance.new("Frame")
	feverFrame.Name = "FeverFrame"
	feverFrame.Size = UDim2.new(0.9, 0, 0, 26)
	feverFrame.Position = UDim2.new(0.05, 0, 0, 90)
	feverFrame.BackgroundTransparency = 1
	feverFrame.Parent = hudCard
	
	-- 피버 게이지 바 배경
	local feverBg = Instance.new("Frame")
	feverBg.Name = "FeverBg"
	feverBg.Size = UDim2.new(1, 0, 0, 8)
	feverBg.Position = UDim2.new(0, 0, 0, 0)
	feverBg.BackgroundColor3 = Color3.fromRGB(35, 30, 50)
	feverBg.BorderSizePixel = 0
	feverBg.Parent = feverFrame
	
	local bgCorner = Instance.new("UICorner")
	bgCorner.CornerRadius = UDim.new(0, 4)
	bgCorner.Parent = feverBg
	
	-- 피버 게이지 바 채우기
	local feverFill = Instance.new("Frame")
	feverFill.Name = "FeverFill"
	feverFill.Size = UDim2.new(0, 0, 1, 0)
	feverFill.BackgroundColor3 = Color3.fromRGB(150, 70, 255)
	feverFill.BorderSizePixel = 0
	feverFill.Parent = feverBg
	
	local fillCorner = Instance.new("UICorner")
	fillCorner.CornerRadius = UDim.new(0, 4)
	fillCorner.Parent = feverFill
	
	-- 피버 텍스트 알림
	local feverLbl = Instance.new("TextLabel")
	feverLbl.Name = "FeverLabel"
	feverLbl.Size = UDim2.new(1, 0, 0, 14)
	feverLbl.Position = UDim2.new(0, 0, 0, 10)
	feverLbl.BackgroundTransparency = 1
	feverLbl.Text = "FEVER GAUGE"
	feverLbl.TextColor3 = Color3.fromRGB(130, 120, 150)
	feverLbl.Font = Enum.Font.GothamBold
	feverLbl.TextSize = 8
	feverLbl.TextXAlignment = Enum.TextXAlignment.Left
	feverLbl.Parent = feverFrame
	UpdateResponsiveLayout()
end

---------------------------------------------------
-- 3. 로비 상태 실시간 갱신 수신 처리
---------------------------------------------------
UpdateLobbyStatus.OnClientEvent:Connect(function(lobbyData)
	if not lobbyGui then return end
	
	local card = lobbyGui:WaitForChild("Frame"):WaitForChild("Frame")
	local partsContainer = card:WaitForChild("LeftPanel"):WaitForChild("Frame")
	local readyBtn = card:WaitForChild("LeftPanel"):WaitForChild("ReadyBtn")
	local cancelBtn = card:WaitForChild("LeftPanel"):FindFirstChild("CancelBtn")
	
	local songBtn = card:WaitForChild("LeftPanel"):FindFirstChild("SongBtn")
	local myChosenSong = "DontCry"
	if lobbyData.UserSongs then
		myChosenSong = lobbyData.UserSongs[player.Name] or "DontCry"
	end
	
	if myChosenSong ~= lastPreviewedSong then
		lastPreviewedSong = myChosenSong
		playSongPreview(myChosenSong)
	end
	
	if songBtn then
		local songName = "Don't Cry"
		if myChosenSong == "DontCry" then
			songName = "Don't Cry"
		elseif myChosenSong == "FunUpbeat" then
			songName = "Fun Upbeat Energetic Pop Rock"
		elseif myChosenSong == "Random" then
			songName = "Random (랜덤)"
		end
		songBtn.Text = "🎵 현재 곡: " .. songName
	end
	
	-- 우측 패널의 곡 상세 정보 및 앨범 자켓 연출 실시간 업데이트
	local rightPanel = card:FindFirstChild("RightPanel")
	if rightPanel then
		local info = rightPanel:FindFirstChild("InfoContainer")
		local titleLbl = info and info:FindFirstChild("SongTitle")
		local artLbl = info and info:FindFirstChild("Artist")
		local bLbl = info and info:FindFirstChild("Bpm")
		local licLbl = info and info:FindFirstChild("License")
		
		local copyBox = rightPanel:FindFirstChild("CopyrightBox")
		local noticeLbl = copyBox and copyBox:FindFirstChild("NoticeText")
		
		local jFrame = rightPanel:FindFirstChild("JacketFrame", true)
		local jStroke = jFrame and jFrame:FindFirstChild("JacketStroke", true)
		local jGrad = jFrame and jFrame:FindFirstChild("JacketGradient", true)
		local jLbl = jFrame and jFrame:FindFirstChild("JacketLabel", true)
		local rStroke = rightPanel:FindFirstChild("RightStroke", true)
		local pStroke = rightPanel:FindFirstChild("PrevStroke", true)
		local nStroke = rightPanel:FindFirstChild("NextStroke", true)
		
		local songName = "Don't Cry"
		local artist = "Pipe Choir"
		local bpm = "BPM: 120"
		local license = "라이선스: CC BY (저작자 표시)"
		local copyright = "Don't Cry by Pipe Choir is licensed under a Creative Commons Attribution License (CC BY). Source: Free Music Archive."
		local themeColor = Color3.fromRGB(180, 70, 255) -- Don't Cry: Purple
		local gradColor1 = Color3.fromRGB(30, 10, 60)
		local gradColor2 = Color3.fromRGB(110, 30, 180)
		local jacketText = "💿\n앨범 자켓 이미지\n[준비중]"
		
		if myChosenSong == "FunUpbeat" then
			songName = "Fun Upbeat Energetic Pop Rock"
			artist = "Unknown"
			bpm = "BPM: 175"
			license = "라이선스: Royalty Free"
			copyright = "Fun Upbeat Energetic Pop Rock is licensed under Public Domain / Royalty Free."
			themeColor = Color3.fromRGB(255, 120, 0) -- Orange
			gradColor1 = Color3.fromRGB(80, 30, 0)
			gradColor2 = Color3.fromRGB(220, 100, 0)
			jacketText = "🎸\nPop Rock\n[Fun Upbeat]"
		elseif myChosenSong == "Random" then
			songName = "랜덤 곡 (Random)"
			artist = "선택 시 임의 곡 재생"
			bpm = "BPM: ?"
			license = "라이선스: 다양함"
			copyright = "곡이 시작되면 라이브러리 내의 곡 중 하나가 임의로 선택되어 재생됩니다."
			themeColor = Color3.fromRGB(255, 170, 0) -- Gold/Orange
			gradColor1 = Color3.fromRGB(60, 35, 5)
			gradColor2 = Color3.fromRGB(180, 110, 10)
			jacketText = "❓\n랜덤 곡 선택\n[Random]"
		end
		
		if titleLbl then titleLbl.Text = songName end
		if artLbl then artLbl.Text = "by " .. artist end
		if bLbl then bLbl.Text = bpm end
		if licLbl then 
			licLbl.Text = license 
			licLbl.TextColor3 = themeColor
		end
		if noticeLbl then noticeLbl.Text = copyright end
		if jLbl then jLbl.Text = jacketText end
		
		-- 테마 색상 애니메이션 적용 (Glow 효과)
		if rStroke then rStroke.Color = themeColor end
		if jStroke then jStroke.Color = themeColor end
		if pStroke then pStroke.Color = themeColor end
		if nStroke then nStroke.Color = themeColor end
		if jGrad then
			jGrad.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, gradColor1),
				ColorSequenceKeypoint.new(1, gradColor2)
			})
		end

		-- 난이도 레이블 실시간 갱신
		local diffRowUI = card:FindFirstChild("DiffRow", true)
		local diffLblUI = diffRowUI and diffRowUI:FindFirstChild("DiffLabel")
		if diffLblUI then
			local selDiff = lobbyData.SelectedDifficulty or "Difficulty5"
			local diffLabelsMap = {
				Difficulty5 = "★★★★★  Lv.5",
				Difficulty4 = "★★★★☆  Lv.4",
				Difficulty3 = "★★★☆☆  Lv.3",
			}
			local diffColorsMap = {
				Difficulty5 = Color3.fromRGB(255, 80, 80),
				Difficulty4 = Color3.fromRGB(255, 170, 30),
				Difficulty3 = Color3.fromRGB(80, 220, 100),
			}
			diffLblUI.Text = diffLabelsMap[selDiff] or selDiff
			diffLblUI.TextColor3 = diffColorsMap[selDiff] or Color3.fromRGB(255, 215, 0)
		end
	end
	
	local roles = {"Guitar", "Drum", "Bass", "Keyboard"}
	myAssignedRole = nil
	lastLobbyData = lobbyData -- 선착순 고정 및 버튼 비활성화를 위해 상태 백업
	
	for _, role in ipairs(roles) do
		local btn = partsContainer:FindFirstChild(role .. "Btn")
		if btn then
			local playerLbl = btn:WaitForChild("PlayerName")
			local assignedPlayer = lobbyData[role]
			
			if assignedPlayer ~= "" then
				playerLbl.Text = assignedPlayer
				
				-- 준비가 된 유저면 이름 뒤에 [준비 완료] 표시
				if lobbyData.Ready[assignedPlayer] then
					playerLbl.Text = assignedPlayer .. " [준비 완료]"
					playerLbl.TextColor3 = Color3.fromRGB(100, 255, 100)
				else
					playerLbl.TextColor3 = Color3.fromRGB(200, 190, 220)
				end
				
				-- 본인이 선점한 역할인지 체크
				if assignedPlayer == player.Name then
					myAssignedRole = role
					btn.BackgroundColor3 = Color3.fromRGB(70, 50, 120) -- 본인 선택 카드는 보라색 하이라이트
					btn.AutoButtonColor = true
				else
					-- 타인이 선점한 역할 -> 회색조 비활성 처리
					btn.BackgroundColor3 = Color3.fromRGB(25, 20, 35)
					btn.AutoButtonColor = false
					playerLbl.Text = assignedPlayer .. " [선택됨]"
					playerLbl.TextColor3 = Color3.fromRGB(120, 110, 130)
				end
			else
				playerLbl.Text = "[대기 중]"
				playerLbl.TextColor3 = Color3.fromRGB(150, 140, 175)
				btn.BackgroundColor3 = Color3.fromRGB(45, 38, 77)
				btn.AutoButtonColor = true
			end
		end
	end
	
	-- 준비 완료 및 선택 취소 버튼 활성화 및 상태 갱신
	if myAssignedRole then
		readyBtn.Active = true
		if lobbyData.Ready[player.Name] then
			readyBtn.Text = "준비 취소"
			readyBtn.BackgroundColor3 = Color3.fromRGB(180, 55, 60)
			readyBtn.TextColor3 = Color3.new(1, 1, 1)
			
			if cancelBtn then
				cancelBtn.Active = false
				cancelBtn.BackgroundColor3 = Color3.fromRGB(50, 45, 65)
				cancelBtn.TextColor3 = Color3.fromRGB(110, 100, 120)
			end
		else
			readyBtn.Text = "준비 완료"
			readyBtn.BackgroundColor3 = Color3.fromRGB(0, 180, 120)
			readyBtn.TextColor3 = Color3.new(1, 1, 1)
			
			if cancelBtn then
				cancelBtn.Active = true
				cancelBtn.BackgroundColor3 = Color3.fromRGB(200, 110, 0) -- 프리미엄 주황색 테마
				cancelBtn.TextColor3 = Color3.new(1, 1, 1)
			end
		end
	else
		readyBtn.Active = false
		readyBtn.Text = "선택완료"
		readyBtn.BackgroundColor3 = Color3.fromRGB(70, 60, 90)
		readyBtn.TextColor3 = Color3.fromRGB(180, 170, 195)
		
		if cancelBtn then
			cancelBtn.Active = false
			cancelBtn.BackgroundColor3 = Color3.fromRGB(50, 45, 65)
			cancelBtn.TextColor3 = Color3.fromRGB(130, 120, 140)
		end
	end
end)

---------------------------------------------------
-- 4. 팀 점수, 콤보 및 피버 게이지 실시간 동기화 처리
---------------------------------------------------
SyncGameStatus.OnClientEvent:Connect(function(score, combo, fever, feverActive, individualScores, individualCombos)
	if not teamStatsGui then return end
	
	local scoreLbl = teamStatsGui:FindFirstChild("ScoreLabel", true)
	local feverFill = teamStatsGui:FindFirstChild("FeverFill", true)
	local feverLbl = teamStatsGui:FindFirstChild("FeverLabel", true)
	local comboLbl = (playField and playField:FindFirstChild("ComboLabel")) or (teamStatsGui:FindFirstChild("ComboLabel", true))
	
	if scoreLbl then
		local isPortrait = (camera.ViewportSize.X < camera.ViewportSize.Y)
		if isPortrait then
			scoreLbl.Text = "TEAM: " .. formatScore(score)
		else
			scoreLbl.Text = formatScore(score)
		end
	end
	
	local myScoreLbl = teamStatsGui:FindFirstChild("MyScoreLabel", true)
	if myScoreLbl then
		local myScore = (individualScores and individualScores[player.Name]) or 0
		local myCombo = (individualCombos and individualCombos[player.Name]) or 0
		local isPortrait = (camera.ViewportSize.X < camera.ViewportSize.Y)
		if isPortrait then
			myScoreLbl.Text = "MY: " .. formatScore(myScore) .. " (" .. tostring(myCombo) .. ")"
		else
			myScoreLbl.Text = "MY SCORE: " .. formatScore(myScore) .. " (" .. tostring(myCombo) .. " Combo)"
		end
	end
	
	-- 개별 밴드 멤버 실시간 점수 및 콤보 업데이트
	if miniCards then
		local korRoleNames = {Guitar = "기타", Drum = "드럼", Bass = "베이스", Keyboard = "키보드"}
		for role, cardData in pairs(miniCards) do
			-- 점수 업데이트
			if individualScores and cardData.scoreLbl then
				local matchedScore = 0
				for nameKey, scoreVal in pairs(individualScores) do
					if nameKey == cardData.name or (nameKey:find(korRoleNames[role], 1, true) and nameKey:find("봇", 1, true)) then
						matchedScore = scoreVal
						break
					end
				end
				cardData.scoreLbl.Text = "점수: " .. formatScore(matchedScore)
			end
			
			-- 콤보 업데이트 (나 자신과 봇들의 개인 콤보 동기화)
			if individualCombos and cardData.comboLbl then
				local matchedCombo = 0
				for nameKey, comboVal in pairs(individualCombos) do
					if nameKey == cardData.name or (nameKey:find(korRoleNames[role], 1, true) and nameKey:find("봇", 1, true)) then
						matchedCombo = comboVal
						break
					end
				end
				
				local oldCombo = cardData.combo or 0
				cardData.combo = matchedCombo
				cardData.comboLbl.Text = tostring(matchedCombo) .. " 콤보"
				
				if matchedCombo > oldCombo and matchedCombo > 0 then
					local uiScale = cardData.comboLbl:FindFirstChild("UIScale")
					if not uiScale then
						uiScale = Instance.new("UIScale")
						uiScale.Parent = cardData.comboLbl
					end
					uiScale.Scale = 1.25
					TweenService:Create(uiScale, TweenInfo.new(0.15, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = 1.0}):Play()
				end
			end
		end
	end
	
	if feverFill then
		-- 게이지 바 애니메이션
		local ratio = math.clamp(fever / 100, 0, 1)
		TweenService:Create(feverFill, TweenInfo.new(0.2), {Size = UDim2.new(ratio, 0, 1, 0)}):Play()
	end
	
	-- 내 자신의 개인 콤보 수치 업데이트 및 부드러운 스케일 팝(Bounce) 애니메이션
	if comboLbl then
		local myCombo = (individualCombos and individualCombos[player.Name]) or 0
		if myCombo > 0 then
			comboLbl.Text = tostring(myCombo) .. " COMBO"
			
			local uiScale = comboLbl:FindFirstChild("UIScale")
			if not uiScale then
				uiScale = Instance.new("UIScale")
				uiScale.Parent = comboLbl
			end
			uiScale.Scale = 1.3
			TweenService:Create(uiScale, TweenInfo.new(0.15, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = 1.0}):Play()
		else
			comboLbl.Text = ""
		end
	end
	
	-- 피버 모드 특수 연출 및 색상 교정(Color Correction) 적용
	if feverActive then
		if feverLbl then
			feverLbl.Text = "★ FEVER TIME ★"
			feverLbl.TextColor3 = Color3.fromRGB(255, 200, 0)
		end
		if feverFill then
			feverFill.BackgroundColor3 = Color3.fromRGB(255, 170, 0)
		end
		
		-- 화면 네온빛으로 극적인 연출
		if not colorCorrection then
			colorCorrection = Instance.new("ColorCorrectionEffect")
			colorCorrection.Parent = Lighting
		end
		
		TweenService:Create(colorCorrection, TweenInfo.new(0.5), {
			Saturation = 1.6,
			Contrast = 1.15,
			TintColor = Color3.fromRGB(255, 235, 220)
		}):Play()
	else
		if feverLbl then
			feverLbl.Text = "FEVER GAUGE"
			feverLbl.TextColor3 = Color3.fromRGB(130, 120, 150)
		end
		if feverFill then
			feverFill.BackgroundColor3 = Color3.fromRGB(150, 70, 255)
		end
		
		if colorCorrection then
			local t = TweenService:Create(colorCorrection, TweenInfo.new(0.5), {
				Saturation = 1.0,
				Contrast = 1.0,
				TintColor = Color3.fromRGB(255, 255, 255)
			})
			t.Completed:Connect(function()
				if colorCorrection and not gameActive then
					colorCorrection:Destroy()
					colorCorrection = nil
				end
			end)
			t:Play()
		end
	end
end)

---------------------------------------------------
-- 5. 타 연주자들의 실시간 판정 토스트 출력
---------------------------------------------------
HitNote.OnClientEvent:Connect(function(playerName, judgment)
	if not gameActive then return end
	
	-- 내 자신이 보낸 판정은 Notetest가 직접 처리하므로 무시
	if playerName == player.Name then return end
	
	local korRoleNames = {Guitar = "기타", Drum = "드럼", Bass = "베이스", Keyboard = "키보드"}
	
	-- 어떤 파트의 연주자인지 매핑 검색
	local matchedRole = nil
	print(string.format("[RhythmClient] HitNote OnClientEvent. Player: '%s', Judgment: '%s'", tostring(playerName), tostring(judgment)))
	for r, pName in pairs(rolePlayers) do
		local isMatch = (pName == playerName) or (playerName:find(korRoleNames[r], 1, true) and playerName:find("봇", 1, true))
		print(string.format("  Checking role '%s' (pName: '%s', target: '%s'): matches? %s", r, tostring(pName), korRoleNames[r], tostring(isMatch)))
		if isMatch then
			matchedRole = r
			break
		end
	end
	
	if matchedRole then
		local cardData = miniCards[matchedRole]
		if cardData then
			print(string.format("  -> Found card for role '%s'. Updating combo and last judgment label.", matchedRole))
			-- 콤보 계산
			if judgment == "MISS" then
				cardData.combo = 0
				cardData.comboLbl.Text = "0 콤보"
			else
				cardData.combo = cardData.combo + 1
				cardData.comboLbl.Text = tostring(cardData.combo) .. " 콤보"
				
				-- 콤보 바운스 팝 연출
				local uiScale = cardData.comboLbl:FindFirstChild("UIScale")
				if not uiScale then
					uiScale = Instance.new("UIScale")
					uiScale.Parent = cardData.comboLbl
				end
				uiScale.Scale = 1.25
				TweenService:Create(uiScale, TweenInfo.new(0.15, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = 1.0}):Play()
			end
			
			-- 판정 텍스트 레이블 업데이트
			if cardData.judgeLbl then
				cardData.judgeLbl.Text = "판정: " .. judgment
				if judgment == "PERFECT" then
					cardData.judgeLbl.TextColor3 = Color3.fromRGB(255, 255, 0)
				elseif judgment == "GREAT" then
					cardData.judgeLbl.TextColor3 = Color3.fromRGB(100, 255, 100)
				elseif judgment == "GOOD" then
					cardData.judgeLbl.TextColor3 = Color3.fromRGB(0, 170, 255)
				else
					cardData.judgeLbl.TextColor3 = Color3.fromRGB(255, 55, 55)
				end
				
				-- 판정 텍스트 팝/바운스 연출
				local judgeScale = cardData.judgeLbl:FindFirstChild("UIScale")
				if not judgeScale then
					judgeScale = Instance.new("UIScale")
					judgeScale.Parent = cardData.judgeLbl
				end
				judgeScale.Scale = 1.2
				TweenService:Create(judgeScale, TweenInfo.new(0.12, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = 1.0}):Play()
			end
			
			-- 카드 내 판정 팝업 연출 (미니어처 텍스트가 카드 위에서 팝업되어 위로 솟아오르며 페이드아웃)
			local card = cardData.card
			local miniJudge = Instance.new("TextLabel")
			miniJudge.Size = UDim2.new(1.0, 0, 0.4, 0)
			miniJudge.Position = UDim2.new(0, 0, 0.3, 0)
			miniJudge.BackgroundTransparency = 1
			miniJudge.Text = judgment
			miniJudge.Font = Enum.Font.GothamBold
			miniJudge.TextSize = 12
			miniJudge.ZIndex = 5
			
			if judgment == "PERFECT" then
				miniJudge.TextColor3 = Color3.fromRGB(255, 255, 0)
			elseif judgment == "GREAT" then
				miniJudge.TextColor3 = Color3.fromRGB(100, 255, 100)
			elseif judgment == "GOOD" then
				miniJudge.TextColor3 = Color3.fromRGB(0, 170, 255)
			else
				miniJudge.TextColor3 = Color3.fromRGB(255, 50, 50)
			end
			
			miniJudge.Parent = card
			
			-- 위로 살짝 떠오르며 흐려짐
			TweenService:Create(miniJudge, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
				Position = UDim2.new(0, 0, -0.3, 0),
				TextTransparency = 1
			}):Play()
			
			task.spawn(function()
				task.wait(0.55)
				miniJudge:Destroy()
			end)
		else
			print(string.format("  -> WARNING: Matched role is '%s' but miniCards['%s'] is NIL!", matchedRole, matchedRole))
		end
	else
		print(string.format("  -> WARNING: Could not match player name '%s' to any role!", tostring(playerName)))
	end
end)

---------------------------------------------------
-- 판정 및 애니메이션 연출 표기 함수
---------------------------------------------------
local function showJudge(text, color)
	judgeText.Text = text
	judgeText.TextColor3 = color
	judgeText.Visible = true
	judgeText.TextTransparency = 0

	-- 모바일/진동 지원 기기에서 MISS 판정 시 짧은 햅틱 진동 효과 추가
	if text == "MISS" then
		task.spawn(function()
			local HapticService = game:GetService("HapticService")
			local motor = Enum.VibrationMotor.Small
			local success, isSupported = pcall(function()
				return HapticService:IsMotorSupported(Enum.UserInputType.Gamepad1, motor)
			end)
			if success and isSupported then
				pcall(function()
					HapticService:SetMotor(Enum.UserInputType.Gamepad1, motor, 1.0)
					task.wait(0.12)
					HapticService:SetMotor(Enum.UserInputType.Gamepad1, motor, 0.0)
				end)
			end
		end)
	end

	-- UIScale을 사용한 바운스 팝 연출
	local uiScale = judgeText:FindFirstChild("UIScale")
	if not uiScale then
		uiScale = Instance.new("UIScale")
		uiScale.Parent = judgeText
	end
	uiScale.Scale = 1.4
	TweenService:Create(uiScale, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = 1.0}):Play()

	-- 0.3초 후 페이드 아웃 소멸
	task.spawn(function()
		task.wait(0.3)
		for i = 0, 1, 0.1 do
			if judgeText then
				judgeText.TextTransparency = i
			end
			task.wait(0.02)
		end
		if judgeText then
			judgeText.Visible = false
		end
	end)
end

---------------------------------------------------
-- 노트 이동 및 자동 Miss 감지 루프
---------------------------------------------------
local function StartNoteMovementLoop()
	RunService.RenderStepped:Connect(function()
		if startTime == 0 or not gameActive then return end

		local currentTime = os.clock() - startTime + AUDIO_OFFSET

		for i = #activeNotes, 1, -1 do
			local note = activeNotes[i]
			local gui = note.gui

			if gui and gui.Parent then
				local timeUntilHit = note.hitTime - currentTime
				-- 판정선(0.85) 기준 정확한 시각 동기화 렌더링
				local progress = (1 - (timeUntilHit / FALL_TIME)) * 0.85

				gui.Position = UDim2.new(0, 0, progress, 0)

				-- 자동 MISS 판정 및 서버 전송
				if currentTime - note.hitTime > SongData.Judgement.Miss and not note.hit then
					note.hit = true
					showJudge("MISS", Color3.fromRGB(255, 0, 0))
					
					-- 서버로 판정 통보
					HitNote:FireServer("MISS")
					
					gui:Destroy()
					table.remove(activeNotes, i)
				end
			end
		end
	end)
end

---------------------------------------------------
-- 키보드 입력 기반 판정 함수
---------------------------------------------------
function judge(laneNumber)
	if startTime == 0 or not gameActive then 
		print(string.format("[리듬디버그] 입력 무시됨 - 게임 비활성 상태 (gameActive: %s, startTime: %f)", tostring(gameActive), startTime))
		return 
	end

	local currentTime = os.clock() - startTime + AUDIO_OFFSET
	print(string.format("[리듬디버그] %d번 레인 터치/클릭 감지 (현재시간: %.3f초)", laneNumber, currentTime))

	local foundNoteInLane = false
	for i, note in ipairs(activeNotes) do
		if note.lane == laneNumber and not note.hit then
			foundNoteInLane = true
			local diff = currentTime - note.hitTime
			local absDiff = math.abs(diff)
			print(string.format("  -> 노트 발견! 타겟시간: %.3f초, 시간차(diff): %.3f초", note.hitTime, diff))

			if absDiff <= SongData.Judgement.Miss then
				note.hit = true
				note.gui:Destroy()

				local judgment = "MISS"
				local color = Color3.fromRGB(255, 0, 0)

				if absDiff <= SongData.Judgement.Perfect then
					judgment = "PERFECT"
					color = Color3.fromRGB(255, 255, 0)
				elseif absDiff <= SongData.Judgement.Great then
					judgment = "GREAT"
					color = Color3.fromRGB(100, 255, 100)
				elseif absDiff <= SongData.Judgement.Good then
					judgment = "GOOD"
					color = Color3.fromRGB(0, 170, 255)
				end

				print(string.format("  -> 판정 성공! 판정결과: %s, 오차범위: %.3f초", judgment, diff))
				showJudge(judgment, color)
				triggerHitEffect(laneNumber, judgment)
				
				-- 서버로 판정 통보
				HitNote:FireServer(judgment)

				table.remove(activeNotes, i)
				return
			else
				print(string.format("  -> 판정 범위 초과 (시간차 %.3f초 > Miss기준 %.3f초)", absDiff, SongData.Judgement.Miss))
			end
		end
	end
	
	if not foundNoteInLane then
		print("  -> 이 레인에 활성화된 노트가 없습니다.")
	end
end

-- 키입력 연동 및 하단 입력 패드 점멸 피드백
UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if not gameActive then return end
	if UserInputService:GetFocusedTextBox() then return end

	local laneNum = nil
	if input.KeyCode == Enum.KeyCode.D then
		laneNum = 1
	elseif input.KeyCode == Enum.KeyCode.F then
		laneNum = 2
	elseif input.KeyCode == Enum.KeyCode.J then
		laneNum = 3
	elseif input.KeyCode == Enum.KeyCode.K then
		laneNum = 4
	end
	
	if laneNum then
		judge(laneNum)
		local lane = lanes[laneNum]
		local pad = lane and lane:FindFirstChild("KeyPad")
		if pad then
			pad.BackgroundTransparency = 0.5 -- 키를 누르는 동안 패드 배경을 밝게 하이라이트
		end
	end
end)

UserInputService.InputEnded:Connect(function(input, gameProcessed)
	if not gameActive then return end
	if UserInputService:GetFocusedTextBox() then return end

	local laneNum = nil
	if input.KeyCode == Enum.KeyCode.D then
		laneNum = 1
	elseif input.KeyCode == Enum.KeyCode.F then
		laneNum = 2
	elseif input.KeyCode == Enum.KeyCode.J then
		laneNum = 3
	elseif input.KeyCode == Enum.KeyCode.K then
		laneNum = 4
	end
	
	if laneNum then
		local lane = lanes[laneNum]
		local pad = lane and lane:FindFirstChild("KeyPad")
		if pad then
			pad.BackgroundTransparency = 0.85 -- 키를 떼면 원래의 은은한 투명도로 복원
		end
	end
end)

---------------------------------------------------
-- 6. 실시간 밴드원 합주 모니터 및 게임 시작 수신
---------------------------------------------------
local function CreateBandMonitor(activeRoles, activeVenue)
	activeVenue = activeVenue or "4PLAYER"
	-- 기존 모니터 프레임 제거
	if teamStatsGui then
		local oldMonitor = teamStatsGui:FindFirstChild("BandMonitorFrame")
		if oldMonitor then oldMonitor:Destroy() end
	end
	
	miniCards = {}
	rolePlayers = {}
	
	local possibleRoles = {"Guitar", "Drum", "Bass", "Keyboard"}
	local korRoleNames = {Guitar = "기타", Drum = "드럼", Bass = "베이스", Keyboard = "키보드"}
	local instrumentIcons = {Guitar = "🎸", Drum = "🥁", Bass = "🎻", Keyboard = "🎹"}
	
	-- 공연장별 허용 악기 구성 필터링
	local allowedRoles = {
		["1PLAYER"] = { Keyboard = true },
		["2PLAYER"] = { Drum = true, Keyboard = true },
		["3PLAYER"] = { Keyboard = true, Drum = true, Bass = true },
		["4PLAYER"] = { Guitar = true, Drum = true, Bass = true, Keyboard = true }
	}
	local allowed = allowedRoles[activeVenue] or allowedRoles["4PLAYER"]
	
	-- 전체 파트 밴드 멤버 매핑 (유저 혹은 봇)
	for _, role in ipairs(possibleRoles) do
		if allowed[role] then
			local pName = nil
			for name, r in pairs(activeRoles) do
				if r == role then
					pName = name
					break
				end
			end
			if not pName then
				pName = korRoleNames[role] .. " 봇"
			end
			rolePlayers[role] = pName
		end
	end
	
	-- 모니터 컨테이너 프레임 생성
	local monitorFrame = Instance.new("Frame")
	monitorFrame.Name = "BandMonitorFrame"
	monitorFrame.Size = UDim2.new(0.24, 0, 0.65, 0)
	monitorFrame.Position = UDim2.new(0.02, 0, 0.22, 0)
	monitorFrame.BackgroundTransparency = 1
	monitorFrame.Parent = teamStatsGui
	
	local listLayout = Instance.new("UIListLayout")
	listLayout.FillDirection = Enum.FillDirection.Vertical
	listLayout.VerticalAlignment = Enum.VerticalAlignment.Top
	listLayout.Padding = UDim.new(0, 12)
	listLayout.Parent = monitorFrame
	
	local camera = workspace.CurrentCamera
	local screenWidth = camera and camera.ViewportSize.X or 1000
	local showNotes = (screenWidth >= 800)
	
	for _, role in ipairs(possibleRoles) do
		if allowed[role] and role ~= myAssignedRole then
			local pName = rolePlayers[role]
			local theme = instrumentThemes[role] or instrumentThemes.Guitar
			
			-- 멤버 카드 프레임
			local card = Instance.new("Frame")
			card.Name = role .. "Card"
			card.Size = UDim2.new(1, 0, 0.28, 0)
			card.BackgroundColor3 = Color3.fromRGB(24, 20, 42)
			card.BackgroundTransparency = 0.4
			card.Parent = monitorFrame
			
			local cardCorner = Instance.new("UICorner")
			cardCorner.CornerRadius = UDim.new(0, 10)
			cardCorner.Parent = card
			
			local cardStroke = Instance.new("UIStroke")
			cardStroke.Color = theme.MainColor
			cardStroke.Thickness = 1.5
			cardStroke.Transparency = 0.5
			cardStroke.Parent = card
			
			-- 정보 프레임 (이름, 아이콘, 콤보)
			local infoFrame = Instance.new("Frame")
			infoFrame.Name = "Info"
			infoFrame.Size = showNotes and UDim2.new(0.65, 0, 1, 0) or UDim2.new(1, 0, 1, 0)
			infoFrame.BackgroundTransparency = 1
			infoFrame.Parent = card
			
			-- 악기 아이콘
			local icon = Instance.new("TextLabel")
			icon.Size = UDim2.new(0.3, 0, 0.8, 0)
			icon.Position = UDim2.new(0.05, 0, 0.1, 0)
			icon.BackgroundTransparency = 1
			icon.Text = instrumentIcons[role] or "🎵"
			icon.TextSize = 22
			icon.Parent = infoFrame
			
			-- 이름 레이블
			local nameLbl = Instance.new("TextLabel")
			nameLbl.Size = UDim2.new(0.6, 0, 0.2, 0)
			nameLbl.Position = UDim2.new(0.35, 0, 0.20, 0)
			nameLbl.AnchorPoint = Vector2.new(0, 0.5)
			nameLbl.BackgroundTransparency = 1
			nameLbl.Text = pName
			nameLbl.TextColor3 = Color3.new(1, 1, 1)
			nameLbl.Font = Enum.Font.GothamBold
			nameLbl.TextSize = 11
			nameLbl.TextXAlignment = Enum.TextXAlignment.Left
			nameLbl.Parent = infoFrame
			
			-- 실시간 점수 레이블
			local scoreLbl = Instance.new("TextLabel")
			scoreLbl.Size = UDim2.new(0.6, 0, 0.18, 0)
			scoreLbl.Position = UDim2.new(0.35, 0, 0.41, 0)
			scoreLbl.AnchorPoint = Vector2.new(0, 0.5)
			scoreLbl.BackgroundTransparency = 1
			scoreLbl.Text = "점수: 0"
			scoreLbl.TextColor3 = Color3.fromRGB(220, 220, 220)
			scoreLbl.Font = Enum.Font.GothamMedium
			scoreLbl.TextSize = 10
			scoreLbl.TextXAlignment = Enum.TextXAlignment.Left
			scoreLbl.Parent = infoFrame
			
			-- 콤보 레이블
			local comboLbl = Instance.new("TextLabel")
			comboLbl.Size = UDim2.new(0.6, 0, 0.18, 0)
			comboLbl.Position = UDim2.new(0.35, 0, 0.61, 0)
			comboLbl.AnchorPoint = Vector2.new(0, 0.5)
			comboLbl.BackgroundTransparency = 1
			comboLbl.Text = "0 콤보"
			comboLbl.TextColor3 = theme.MainColor
			comboLbl.Font = Enum.Font.GothamMedium
			comboLbl.TextSize = 10
			comboLbl.TextXAlignment = Enum.TextXAlignment.Left
			comboLbl.Parent = infoFrame
			
			-- 판정 레이블
			local judgeLbl = Instance.new("TextLabel")
			judgeLbl.Size = UDim2.new(0.6, 0, 0.18, 0)
			judgeLbl.Position = UDim2.new(0.35, 0, 0.81, 0)
			judgeLbl.AnchorPoint = Vector2.new(0, 0.5)
			judgeLbl.BackgroundTransparency = 1
			judgeLbl.Text = "판정: 대기 중"
			judgeLbl.TextColor3 = Color3.fromRGB(150, 150, 150)
			judgeLbl.Font = Enum.Font.GothamBold
			judgeLbl.TextSize = 10
			judgeLbl.TextXAlignment = Enum.TextXAlignment.Left
			judgeLbl.Parent = infoFrame
			
			-- 미니 플레이필드 프레임
			local miniPlayField = Instance.new("Frame")
			miniPlayField.Name = "MiniPlayField"
			miniPlayField.Size = UDim2.new(0.3, 0, 0.85, 0)
			miniPlayField.Position = UDim2.new(0.65, 0, 0.075, 0)
			miniPlayField.BackgroundColor3 = Color3.fromRGB(12, 10, 20)
			miniPlayField.BackgroundTransparency = 0.5
			miniPlayField.Visible = showNotes
			miniPlayField.Parent = card
			
			local mpCorner = Instance.new("UICorner")
			mpCorner.CornerRadius = UDim.new(0, 4)
			mpCorner.Parent = miniPlayField
			
			local mpStroke = Instance.new("UIStroke")
			mpStroke.Color = theme.MainColor
			mpStroke.Thickness = 1
			mpStroke.Transparency = 0.7
			mpStroke.Parent = miniPlayField
			
			-- 4개 미니 레인선
			local miniLanes = {}
			for i = 1, 4 do
				local miniLane = Instance.new("Frame")
				miniLane.Name = "MiniLane" .. i
				miniLane.Size = UDim2.new(0.25, 0, 1, 0)
				miniLane.Position = UDim2.new((i-1)*0.25, 0, 0, 0)
				miniLane.BackgroundTransparency = 1
				miniLane.Parent = miniPlayField
				miniLanes[i] = miniLane
				
				if i < 4 then
					local div = Instance.new("Frame")
					div.Size = UDim2.new(0, 1, 1, 0)
					div.Position = UDim2.new(1, -1, 0, 0)
					div.BackgroundColor3 = theme.LaneDividerColor or Color3.fromRGB(50, 50, 50)
					div.BackgroundTransparency = 0.5
					div.BorderSizePixel = 0
					div.Parent = miniLane
				end
			end
			
			-- 미니 판정선
			local miniHitLine = Instance.new("Frame")
			miniHitLine.Size = UDim2.new(1, 0, 0.03, 0)
			miniHitLine.Position = UDim2.new(0, 0, 0.82, 0)
			miniHitLine.BackgroundColor3 = theme.HitLineColor or Color3.new(1, 1, 1)
			miniHitLine.BorderSizePixel = 0
			miniHitLine.Parent = miniPlayField
			
			-- 카드 상태 백업
			miniCards[role] = {
				card = card,
				infoFrame = infoFrame,
				nameLbl = nameLbl,
				comboLbl = comboLbl,
				scoreLbl = scoreLbl,
				judgeLbl = judgeLbl,
				miniPlayField = miniPlayField,
				miniLanes = miniLanes,
				combo = 0,
				name = pName
			}
			
			-- 해당 파트 노트 스폰 루프 가동 (로컬 스케줄링)
			task.spawn(function()
				local rawNotes = SongData:GetActiveNotes(role)
				if not rawNotes then return end
				
				-- 음악 시작 시간(startTime)이 설정될 때까지 대기
				while startTime == 0 do
					if not gameActive then break end
					RunService.Heartbeat:Wait()
				end
				
				for _, note in ipairs(rawNotes) do
					if not gameActive then break end
					
					local spawnTargetTime = startTime + note.time - FALL_TIME - AUDIO_OFFSET
					while os.clock() < spawnTargetTime do
						if not gameActive then break end
						RunService.Heartbeat:Wait()
					end
					
					if not gameActive then break end
					
					-- 미니 노트를 해당 레인에 스폰
					local laneFrame = miniLanes[note.lane]
					if laneFrame and miniPlayField.Visible then
						local dot = Instance.new("Frame")
						dot.Size = UDim2.new(0.7, 0, 0, 3)
						dot.Position = UDim2.new(0.15, 0, 0, -3)
						dot.BackgroundColor3 = theme.MainColor
						dot.BorderSizePixel = 0
						dot.Parent = laneFrame
						
						local tween = TweenService:Create(dot, TweenInfo.new(FALL_TIME, Enum.EasingStyle.Linear), {
							Position = UDim2.new(0.15, 0, 0.82, 0)
						})
						tween.Completed:Connect(function()
							dot:Destroy()
						end)
						tween:Play()
					end
				end
			end)
		end
	end
	
	UpdateResponsiveLayout()
end

local function CleanUpGameplay()
	if not gameActive then return end
	gameActive = false
	startTime = 0
	
	-- 리듬게임 GUI 비활성화 및 동적 플레이필드 제거
	if rhythmGui then
		rhythmGui.Enabled = false
		local oldPlayField = rhythmGui:FindFirstChild("PlayField")
		if oldPlayField then
			oldPlayField:Destroy()
		end
	end
	
	-- 팀 성적 패널 제거
	if teamStatsGui then
		teamStatsGui:Destroy()
		teamStatsGui = nil
	end
	
	-- 카메라 원상 복귀 (Custom 모드로 지정 및 Humanoid Subject 연결)
	local camera = workspace.CurrentCamera
	if camera then
		camera.CameraType = Enum.CameraType.Custom
		local char = player.Character
		local humanoid = char and char:FindFirstChildOfClass("Humanoid")
		if humanoid then
			camera.CameraSubject = humanoid
		end
	end
	
	-- 재생 중이던 음악 중단
	if sound then
		sound:Stop()
	end
	
	setJumpButtonVisible(true)
	
	print("[RhythmClient] Performance cleaned up successfully.")
end

StartSong.OnClientEvent:Connect(function(songStartTime, activeRoles, activeVenue, selectedSongId, choices)
	if previewSound then
		previewSound:Stop()
		previewSound:Destroy()
		previewSound = nil
	end
	lastPreviewedSong = nil

	local HttpService = game:GetService("HttpService")
	print(string.format("[RhythmClient] StartSong received! activeRoles: %s, venue: %s, songId: %s", HttpService:JSONEncode(activeRoles), tostring(activeVenue), tostring(selectedSongId)))
	
	local success, err = xpcall(function()
		-- 대기실 제거
		local existingLobby = playerGui:FindFirstChild("RhythmLobbyGui")
		if existingLobby then
			existingLobby:Destroy()
		end
		lobbyGui = nil
		
		-- NPC 고용 다이얼로그 제거
		local existingPrompt = playerGui:FindFirstChild("RhythmPromptGui")
		if existingPrompt then
			existingPrompt:Destroy()
		end
		promptGui = nil
		
		-- 플레이어 역할 확인
		local assignedRole = activeRoles[player.Name]
		if not assignedRole then
			warn("[RhythmClient] Spectating mode: no role assigned.")
			return
		end
		
		myAssignedRole = assignedRole
		gameStartTime = songStartTime
		
		if selectedSongId then
			SongData:SetSelectedSong(selectedSongId)
			-- 로비에서 선택된 난이도를 SongData에 적용
			local activeSong = SongData.Songs[selectedSongId]
			if activeSong and lastLobbyData and lastLobbyData.SelectedDifficulty then
				activeSong.SelectedDifficulty = lastLobbyData.SelectedDifficulty
			end
		end
		
		FALL_TIME = SongData.ApproachTime or 1.5
		
		-- 악기 파트별 노트 로드
		local rawNoteData = SongData:GetActiveNotes(myAssignedRole)
		activeNotes = {}
		
		-- 게임 UI 구성 및 플레이필드 동적 생성
		CreateTeamStatsUI()
		CreateDynamicPlayField(myAssignedRole)
		rhythmGui.Enabled = true
		gameActive = true
		
		setJumpButtonVisible(false)
		
		-- 팀원 실시간 모니터 HUD 생성
		CreateBandMonitor(activeRoles, activeVenue)
	
		-- 룰렛 연출용 UI 생성 및 가동 (멀티플레이어 곡 추첨용)
		local rouletteGui = Instance.new("ScreenGui")
		rouletteGui.Name = "RhythmRouletteGui"
		rouletteGui.IgnoreGuiInset = true
		rouletteGui.ResetOnSpawn = false
		rouletteGui.DisplayOrder = 10
		rouletteGui.Parent = playerGui
	
		local bgFrame = Instance.new("Frame")
		bgFrame.Size = UDim2.new(1, 0, 1, 0)
		bgFrame.BackgroundColor3 = Color3.fromRGB(12, 10, 24)
		bgFrame.BackgroundTransparency = 1
		bgFrame.Parent = rouletteGui
	
		local rouletteCard = Instance.new("Frame")
		rouletteCard.Size = UDim2.new(0, 320, 0, 240)
		rouletteCard.Position = UDim2.new(0.5, 0, 0.45, 0)
		rouletteCard.AnchorPoint = Vector2.new(0.5, 0.5)
		rouletteCard.BackgroundColor3 = Color3.fromRGB(20, 16, 36)
		rouletteCard.BackgroundTransparency = 0.15
		rouletteCard.Parent = bgFrame
	
		local cardCorner = Instance.new("UICorner")
		cardCorner.CornerRadius = UDim.new(0, 16)
		cardCorner.Parent = rouletteCard
	
		local cardStroke = Instance.new("UIStroke")
		cardStroke.Thickness = 2.5
		cardStroke.Color = Color3.fromRGB(130, 90, 230)
		cardStroke.Parent = rouletteCard
	
		local titleLbl = Instance.new("TextLabel")
		titleLbl.Size = UDim2.new(1, 0, 0, 40)
		titleLbl.Position = UDim2.new(0, 0, 0, 12)
		titleLbl.BackgroundTransparency = 1
		titleLbl.Text = "⚡ 곡 추첨 중 (ROULETTE) ⚡"
		titleLbl.TextColor3 = Color3.fromRGB(255, 230, 100)
		titleLbl.Font = Enum.Font.GothamBold
		titleLbl.TextSize = 16
		titleLbl.Parent = rouletteCard
	
		local spinJacket = Instance.new("Frame")
		spinJacket.Size = UDim2.new(0, 110, 0, 110)
		spinJacket.Position = UDim2.new(0.5, 0, 0.5, 10)
		spinJacket.AnchorPoint = Vector2.new(0.5, 0.5)
		spinJacket.BackgroundColor3 = Color3.fromRGB(15, 12, 28)
		spinJacket.Parent = rouletteCard
	
		local jacketCorner = Instance.new("UICorner")
		jacketCorner.CornerRadius = UDim.new(0, 12)
		jacketCorner.Parent = spinJacket
	
		local jacketStroke = Instance.new("UIStroke")
		jacketStroke.Thickness = 2
		jacketStroke.Color = Color3.fromRGB(130, 90, 230)
		jacketStroke.Parent = spinJacket
	
		local jacketGrad = Instance.new("UIGradient")
		jacketGrad.Rotation = 45
		jacketGrad.Parent = spinJacket
	
		local spinLbl = Instance.new("TextLabel")
		spinLbl.Size = UDim2.new(1, 0, 1, 0)
		spinLbl.BackgroundTransparency = 1
		spinLbl.TextColor3 = Color3.fromRGB(240, 235, 255)
		spinLbl.Font = Enum.Font.GothamBold
		spinLbl.TextSize = 11
		spinLbl.TextWrapped = true
		spinLbl.Parent = spinJacket
	
		local songLbl = Instance.new("TextLabel")
		songLbl.Size = UDim2.new(1, 0, 0, 30)
		songLbl.Position = UDim2.new(0, 0, 0.85, 0)
		songLbl.BackgroundTransparency = 1
		songLbl.Text = "추첨 대기 중..."
		songLbl.TextColor3 = Color3.fromRGB(200, 190, 220)
		songLbl.Font = Enum.Font.GothamBold
		songLbl.TextSize = 15
		songLbl.Parent = rouletteCard
	
		TweenService:Create(bgFrame, TweenInfo.new(0.3), {BackgroundTransparency = 0.4}):Play()
	
		local cycleSongs = {"DontCry", "FunUpbeat"}
		local songMetadata = {
			DontCry = {
				name = "Don't Cry",
				theme = Color3.fromRGB(180, 70, 255),
				g1 = Color3.fromRGB(30, 10, 60),
				g2 = Color3.fromRGB(110, 30, 180),
				jacket = "💿\nDon't Cry\n[Purple Theme]"
			},
			FunUpbeat = {
				name = "Fun Upbeat Energetic Pop Rock",
				theme = Color3.fromRGB(255, 120, 0),
				g1 = Color3.fromRGB(80, 30, 0),
				g2 = Color3.fromRGB(220, 100, 0),
				jacket = "🎸\nPop Rock\n[Fun Upbeat]"
			}
		}
	
		task.spawn(function()
			local intervals = {0.05, 0.05, 0.05, 0.05, 0.07, 0.07, 0.08, 0.1, 0.12, 0.15, 0.2, 0.28, 0.38, 0.5}
			local cycleIdx = 1
	
			for _, delayTime in ipairs(intervals) do
				cycleIdx = cycleIdx % #cycleSongs + 1
				local currentSong = cycleSongs[cycleIdx]
				local meta = songMetadata[currentSong]
	
				if meta then
					spinLbl.Text = meta.jacket
					songLbl.Text = meta.name
					cardStroke.Color = meta.theme
					jacketStroke.Color = meta.theme
					jacketGrad.Color = ColorSequence.new({
						ColorSequenceKeypoint.new(0, meta.g1),
						ColorSequenceKeypoint.new(1, meta.g2)
					})
				end
				task.wait(delayTime)
			end
	
			local meta = songMetadata[selectedSongId]
			if meta then
				spinLbl.Text = meta.jacket
				songLbl.Text = "🎉 당첨: " .. meta.name .. " 🎉"
				songLbl.TextColor3 = Color3.fromRGB(255, 215, 0) -- Gold
				cardStroke.Color = meta.theme
				jacketStroke.Color = meta.theme
				jacketGrad.Color = ColorSequence.new({
					ColorSequenceKeypoint.new(0, meta.g1),
					ColorSequenceKeypoint.new(1, meta.g2)
				})
				
				TweenService:Create(rouletteCard, TweenInfo.new(0.3, Enum.EasingStyle.Back), {
					Size = UDim2.new(0, 340, 0, 260),
					BackgroundColor3 = Color3.fromRGB(30, 24, 50)
				}):Play()
			end
	
			task.wait(1.0)
	
			local fadeTween = TweenService:Create(bgFrame, TweenInfo.new(0.4), {
				BackgroundTransparency = 1
			})
			fadeTween:Play()
			TweenService:Create(rouletteCard, TweenInfo.new(0.4), {
				BackgroundTransparency = 1,
				Size = UDim2.new(0, 280, 0, 200)
			}):Play()
	
			fadeTween.Completed:Wait()
			rouletteGui:Destroy()
		end)
	
		-- 팀원 실시간 모니터 HUD 생성
		CreateBandMonitor(activeRoles, activeVenue)
		
		-- 카메라 3D 연출 시작 (Scriptable 전환 및 무대 쿼터뷰 조정)
		local camera = workspace.CurrentCamera
		if camera then
			camera.CameraType = Enum.CameraType.Scriptable
			
			local venuePositions = {
				["4PLAYER"] = Vector3.new(0, 8.0, -45)
			}
			local venuePos = (type(activeVenue) == "string" and venuePositions[activeVenue]) or Vector3.new(0, 8.0, 0)
			
			-- 무대 전면 왼쪽 위 공중에서 밴드 전체를 조명하도록 구도 설정
			camera.CFrame = CFrame.new(
				venuePos + Vector3.new(-8, 3.0, -3), -- 카메라 좌표 (관객석 부근 높이)
				venuePos + Vector3.new(1.0, 2.0, -14) -- 카메라가 비추는 초점 (무대 중심)
			)
		end
		
		-- 기존 재생 사운드 정리
		if sound then
			sound:Stop()
			sound.SoundId = SongData.SoundId
			updateDebugInfo("Loading music with ID: " .. tostring(sound.SoundId))
			
			-- ContentProvider를 사용하여 모바일 등에서 음원이 선점/로드되도록 강제화
			local ContentProvider = game:GetService("ContentProvider")
			local preloadSuccess, preloadErr = pcall(function()
				ContentProvider:PreloadAsync({sound})
			end)
			
			if not preloadSuccess then
				warn("[RhythmClient] PreloadAsync failed: " .. tostring(preloadErr))
				updateDebugInfo("PreloadAsync failed: " .. tostring(preloadErr))
			end
			
			-- 안전을 위한 로딩 대기 루프 (모바일 환경을 고려해 타임아웃을 10.0초로 상향)
			local timeout = 10.0
			while not sound.IsLoaded and timeout > 0 do
				task.wait(0.1)
				timeout = timeout - 0.1
			end
			
			if not sound.IsLoaded then
				local errMsg = "Sound failed to load! (ID: " .. tostring(sound.SoundId) .. ")\nCheck Roblox audio permissions!"
				warn("[RhythmClient] " .. errMsg)
				updateDebugInfo(errMsg)
			else
				print("[RhythmClient] Sound loaded successfully!")
				updateDebugInfo("Sound loaded successfully! (ID: " .. tostring(sound.SoundId) .. ")")
			end
		else
			warn("[RhythmClient] GameMusic sound object not found!")
			updateDebugInfo("GameMusic sound object not found!")
		end
		
		-- 서버 시작 시간에 도달할 때까지 정확하게 대기
		while workspace:GetServerTimeNow() < gameStartTime do
			RunService.Heartbeat:Wait()
		end
		
		-- 음악 시작 및 기준점(startTime) 설정
		if sound then
			sound:Play()
			updateDebugInfo("Playing: " .. tostring(sound.SoundId) .. " | Playing: " .. tostring(sound.IsPlaying) .. " | Vol: " .. tostring(sound.Volume))
		else
			updateDebugInfo("Play failed: sound is nil")
		end
		startTime = os.clock()
		print("[RhythmClient] Performance Started! Playing instrument:", myAssignedRole)
		
		-- 노트 스폰 및 이동 루프 가동
		StartNoteMovementLoop()
		
		-- 스케줄에 따른 노트 템플릿 복사
		task.spawn(function()
			for _, note in ipairs(rawNoteData) do
				local targetTime = startTime + note.time - FALL_TIME - AUDIO_OFFSET
				while os.clock() < targetTime do
					RunService.Heartbeat:Wait()
				end
				
				-- 스레드가 여전히 실행 중이고 게임이 진행 중일 때만 스폰
				if gameActive then
					local lane = lanes[note.lane]
					if lane then
						local guiNote = noteTemplate:Clone()
						guiNote.Visible = true
						guiNote.Parent = lane
						guiNote.Position = UDim2.new(0, 0, 0, -guiNote.Size.Y.Offset)
						
						table.insert(activeNotes, {
							gui = guiNote,
							hitTime = note.time,
							lane = note.lane,
							hit = false
						})
					end
				end
			end
		end)
		
		-- 카운트다운(프리카운트) 스케줄링
		if SongData.CountdownNotes and #SongData.CountdownNotes > 0 then
			print(string.format("[CountdownDebug] Scheduling %d countdown notes...", #SongData.CountdownNotes))
			task.spawn(function()
				for _, countNote in ipairs(SongData.CountdownNotes) do
					-- 프리카운트(카운트다운) 노트는 화면 가운데 바로 표시되므로 낙하 시간(FALL_TIME)을 차감하지 않고
					-- 유저가 MIDI 파일에 입력한 시간(countNote.time)에 정확히 맞추어 표시합니다.
					local targetTime = startTime + countNote.time + (SongData.Offset or 0)
					print(string.format("[CountdownDebug] Next countdown note: %d at targetTime: %.3f (current elapsed: %.3f)", countNote.number, targetTime - startTime, os.clock() - startTime))
					while os.clock() < targetTime do
						if not gameActive then break end
						RunService.Heartbeat:Wait()
					end
					if not gameActive then 
						print("[CountdownDebug] Loop cancelled: gameActive is false")
						break 
					end
					
					ShowVisualCountdown(countNote.number)
				end
				print("[CountdownDebug] Countdown thread finished.")
			end)
		end
	end, function(e)
		return tostring(e) .. "\n" .. debug.traceback()
	end)
	
	if not success then
		warn("[RhythmClient] CRITICAL ERROR IN StartSong:\n", err)
		
		-- 클라이언트 자체 에러를 붉은색 팝업창으로 강제 렌더링
		local existingFail = playerGui:FindFirstChild("RhythmFailGui")
		if existingFail then existingFail:Destroy() end
		
		local failGui = Instance.new("ScreenGui")
		failGui.Name = "RhythmFailGui"
		failGui.ResetOnSpawn = false
		failGui.Parent = playerGui
		
		local card = Instance.new("Frame")
		card.Size = UDim2.new(0.6, 200, 0.45, 100)
		card.Position = UDim2.new(0.5, 0, 0.5, 0)
		card.AnchorPoint = Vector2.new(0.5, 0.5)
		card.BackgroundColor3 = Color3.fromRGB(30, 10, 10)
		card.BorderSizePixel = 2
		card.Parent = failGui
		
		local title = Instance.new("TextLabel")
		title.Size = UDim2.new(1, 0, 0.15, 0)
		title.BackgroundTransparency = 1
		title.Text = "★ CLIENT ENGINE ERROR OCCURRED ★"
		title.TextColor3 = Color3.fromRGB(255, 55, 55)
		title.Font = Enum.Font.GothamBold
		title.TextSize = 22
		title.Parent = card
		
		local logText = Instance.new("TextBox")
		logText.Size = UDim2.new(0.94, 0, 0.7, 0)
		logText.Position = UDim2.new(0.03, 0, 0.2, 0)
		logText.BackgroundTransparency = 0.5
		logText.BackgroundColor3 = Color3.fromRGB(10, 5, 5)
		logText.Text = err
		logText.TextColor3 = Color3.fromRGB(255, 180, 180)
		logText.ClearTextOnFocus = false
		logText.TextEditable = false
		logText.TextWrapped = true
		logText.Font = Enum.Font.Code
		logText.TextSize = 10
		logText.TextXAlignment = Enum.TextXAlignment.Left
		logText.TextYAlignment = Enum.TextYAlignment.Top
		logText.Parent = card
		
		-- 닫기 버튼 추가
		local closeBtn = Instance.new("TextButton")
		closeBtn.Size = UDim2.new(0.2, 0, 0.1, 0)
		closeBtn.Position = UDim2.new(0.5, 0, 0.92, 0)
		closeBtn.AnchorPoint = Vector2.new(0.5, 0.5)
		closeBtn.Text = "닫기"
		closeBtn.TextColor3 = Color3.new(1, 1, 1)
		closeBtn.BackgroundColor3 = Color3.fromRGB(80, 20, 20)
		closeBtn.Parent = card
		closeBtn.MouseButton1Click:Connect(function()
			failGui:Destroy()
		end)
	end
end)

---------------------------------------------------
-- 초기 구동: 대기 및 이벤트 대기
---------------------------------------------------
ShowRoleSelection.OnClientEvent:Connect(function(show, failed)
	print("[RhythmClient] ShowRoleSelection.OnClientEvent received with show =", tostring(show), "failed =", tostring(failed))
	if show == false then
		if previewSound then
			previewSound:Stop()
			previewSound:Destroy()
			previewSound = nil
		end
		lastPreviewedSong = nil

		-- 연주 중이었다면 무대 3D 카메라 및 스킨 정리
		local wasActive = gameActive
		if gameActive then
			CleanUpGameplay()
		end
		
		local existingLobby = playerGui:FindFirstChild("RhythmLobbyGui")
		if existingLobby then
			print("[RhythmClient] Found RhythmLobbyGui, destroying it...")
			existingLobby:Destroy()
		else
			print("[RhythmClient] RhythmLobbyGui not found in playerGui.")
		end
		lobbyGui = nil
		
		local existingPrompt = playerGui:FindFirstChild("RhythmPromptGui")
		if existingPrompt then
			existingPrompt:Destroy()
		end
		promptGui = nil
		print("[RhythmClient] Closed lobby UI successfully.")
		
		-- 완곡 또는 중도 탈락(DROP) 배너 출력 연출
		if failed then
			if type(failed) == "string" then
				-- 서버 런타임 오류 추적용 붉은색 팝업 생성
				local existingFail = playerGui:FindFirstChild("RhythmFailGui")
				if existingFail then existingFail:Destroy() end
				
				local failGui = Instance.new("ScreenGui")
				failGui.Name = "RhythmFailGui"
				failGui.ResetOnSpawn = false
				failGui.Parent = playerGui
				
				local card = Instance.new("Frame")
				card.Size = UDim2.new(0.6, 200, 0.45, 100)
				card.Position = UDim2.new(0.5, 0, 0.5, 0)
				card.AnchorPoint = Vector2.new(0.5, 0.5)
				card.BackgroundColor3 = Color3.fromRGB(30, 10, 10)
				card.BorderSizePixel = 2
				card.Parent = failGui
				
				local title = Instance.new("TextLabel")
				title.Size = UDim2.new(1, 0, 0.15, 0)
				title.BackgroundTransparency = 1
				title.Text = "★ SERVER ERROR OCCURRED ★"
				title.TextColor3 = Color3.fromRGB(255, 55, 55)
				title.Font = Enum.Font.GothamBold
				title.TextSize = 22
				title.Parent = card
				
				local logText = Instance.new("TextBox")
				logText.Size = UDim2.new(0.94, 0, 0.7, 0)
				logText.Position = UDim2.new(0.03, 0, 0.2, 0)
				logText.BackgroundTransparency = 0.5
				logText.BackgroundColor3 = Color3.fromRGB(10, 5, 5)
				logText.Text = failed
				logText.TextColor3 = Color3.fromRGB(255, 180, 180)
				logText.ClearTextOnFocus = false
				logText.TextEditable = false
				logText.TextWrapped = true
				logText.Font = Enum.Font.Code
				logText.TextSize = 10
				logText.TextXAlignment = Enum.TextXAlignment.Left
				logText.TextYAlignment = Enum.TextYAlignment.Top
				logText.Parent = card
				
				-- 닫기 버튼 추가
				local closeBtn = Instance.new("TextButton")
				closeBtn.Size = UDim2.new(0.2, 0, 0.1, 0)
				closeBtn.Position = UDim2.new(0.5, 0, 0.92, 0)
				closeBtn.AnchorPoint = Vector2.new(0.5, 0.5)
				closeBtn.Text = "닫기"
				closeBtn.TextColor3 = Color3.new(1, 1, 1)
				closeBtn.BackgroundColor3 = Color3.fromRGB(80, 20, 20)
				closeBtn.Parent = card
				closeBtn.MouseButton1Click:Connect(function()
					failGui:Destroy()
				end)
				
				task.spawn(function()
					task.wait(15.0)
					if failGui then failGui:Destroy() end
				end)
			elseif wasActive then
				local existingFail = playerGui:FindFirstChild("RhythmFailGui")
				if existingFail then existingFail:Destroy() end
				
				local failGui = Instance.new("ScreenGui")
				failGui.Name = "RhythmFailGui"
				failGui.ResetOnSpawn = false
				failGui.Parent = playerGui
				
				local banner = Instance.new("TextLabel")
				banner.Size = UDim2.new(1, 0, 0.2, 0)
				banner.Position = UDim2.new(0, 0, 0.35, 0)
				banner.BackgroundTransparency = 0.3
				banner.BackgroundColor3 = Color3.fromRGB(25, 10, 10)
				banner.Text = "★ TRACK DROPPED ★"
				banner.TextColor3 = Color3.fromRGB(255, 55, 55)
				banner.Font = Enum.Font.GothamBold
				banner.TextSize = 36
				banner.Parent = failGui
				
				local subBanner = Instance.new("TextLabel")
				subBanner.Size = UDim2.new(1, 0, 0.08, 0)
				subBanner.Position = UDim2.new(0, 0, 0.55, 0)
				subBanner.BackgroundTransparency = 0.5
				subBanner.BackgroundColor3 = Color3.fromRGB(15, 5, 5)
				subBanner.Text = "MISS 횟수가 너무 많아 완곡에 실패했습니다. (경험치 0 XP)"
				subBanner.TextColor3 = Color3.fromRGB(220, 120, 120)
				subBanner.Font = Enum.Font.GothamMedium
				subBanner.TextSize = 13
				subBanner.Parent = failGui
				
				local uiScale = Instance.new("UIScale")
				uiScale.Parent = banner
				uiScale.Scale = 0.1
				TweenService:Create(uiScale, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = 1.0}):Play()
				
				task.spawn(function()
					task.wait(4.0)
					if failGui then failGui:Destroy() end
				end)
			end
		elseif wasActive then
			local existingClear = playerGui:FindFirstChild("RhythmClearGui")
			if existingClear then existingClear:Destroy() end
			
			local clearGui = Instance.new("ScreenGui")
			clearGui.Name = "RhythmClearGui"
			clearGui.ResetOnSpawn = false
			clearGui.Parent = playerGui
			
			local banner = Instance.new("TextLabel")
			banner.Size = UDim2.new(1, 0, 0.2, 0)
			banner.Position = UDim2.new(0, 0, 0.35, 0)
			banner.BackgroundTransparency = 0.3
			banner.BackgroundColor3 = Color3.fromRGB(10, 25, 15)
			banner.Text = "★ STAGE CLEAR ★"
			banner.TextColor3 = Color3.fromRGB(55, 255, 120)
			banner.Font = Enum.Font.GothamBold
			banner.TextSize = 36
			banner.Parent = clearGui
			
			local subBanner = Instance.new("TextLabel")
			subBanner.Size = UDim2.new(1, 0, 0.08, 0)
			subBanner.Position = UDim2.new(0, 0, 0.55, 0)
			subBanner.BackgroundTransparency = 0.5
			subBanner.BackgroundColor3 = Color3.fromRGB(5, 15, 10)
			subBanner.Text = "공연을 성공적으로 완곡하여 보상을 획득했습니다!"
			subBanner.TextColor3 = Color3.fromRGB(150, 240, 180)
			subBanner.Font = Enum.Font.GothamMedium
			subBanner.TextSize = 13
			subBanner.Parent = clearGui
			
			local uiScale = Instance.new("UIScale")
			uiScale.Parent = banner
			uiScale.Scale = 0.1
			TweenService:Create(uiScale, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = 1.0}):Play()
			
			task.spawn(function()
				task.wait(4.0)
				if clearGui then clearGui:Destroy() end
			end)
		end
	else
		print("[RhythmClient] Opening Lobby UI for venue:", tostring(show))
		local venueName = (type(show) == "string") and show or "4PLAYER"
		CreateLobbyUI(venueName)
		local existingPrompt = playerGui:FindFirstChild("RhythmPromptGui")
		if existingPrompt then
			existingPrompt:Destroy()
		end
		promptGui = nil
	end
end)

-- NPC 고용 다이얼로그 UI 빌더 및 신호 연동
local function CreateNPCHirePrompt(venueName)
	if promptGui then
		promptGui:Destroy()
		promptGui = nil
	end
	
	promptGui = Instance.new("ScreenGui")
	promptGui.Name = "RhythmPromptGui"
	promptGui.ResetOnSpawn = false
	promptGui.DisplayOrder = 15
	promptGui.Parent = playerGui
	
	-- 메인 카드 프레임 (다크 네온 글라스모피즘 스타일)
	local card = Instance.new("Frame")
	card.Name = "PromptCard"
	card.Size = UDim2.new(0.3, 300, 0.2, 120)
	card.Position = UDim2.new(0.5, 0, 0.5, 0)
	card.AnchorPoint = Vector2.new(0.5, 0.5)
	card.BackgroundColor3 = Color3.fromRGB(20, 16, 32)
	card.BackgroundTransparency = 0.15
	card.Parent = promptGui
	
	local cardCorner = Instance.new("UICorner")
	cardCorner.CornerRadius = UDim.new(0, 16)
	cardCorner.Parent = card
	
	local cardStroke = Instance.new("UIStroke")
	cardStroke.Color = Color3.fromRGB(150, 80, 255) -- 네온 퍼플
	cardStroke.Thickness = 2.5
	cardStroke.Transparency = 0.3
	cardStroke.Parent = card
	
	-- 안내 제목
	local title = Instance.new("TextLabel")
	title.Name = "Title"
	title.Size = UDim2.new(0.9, 0, 0.3, 0)
	title.Position = UDim2.new(0.5, 0, 0.12, 0)
	title.AnchorPoint = Vector2.new(0.5, 0)
	title.BackgroundTransparency = 1
	title.Text = "임시멤버를 고용하시겠습니까?"
	title.TextColor3 = Color3.fromRGB(255, 255, 255)
	title.Font = Enum.Font.GothamBold
	title.TextSize = 18
	title.Parent = card
	
	-- 안내 부제목
	local subtitle = Instance.new("TextLabel")
	subtitle.Name = "Subtitle"
	subtitle.Size = UDim2.new(0.9, 0, 0.2, 0)
	subtitle.Position = UDim2.new(0.5, 0, 0.42, 0)
	subtitle.AnchorPoint = Vector2.new(0.5, 0)
	subtitle.BackgroundTransparency = 1
	subtitle.Text = "부족한 파트는 NPC 봇이 연주해 줍니다."
	subtitle.TextColor3 = Color3.fromRGB(160, 150, 185)
	subtitle.Font = Enum.Font.Gotham
	subtitle.TextSize = 13
	subtitle.Parent = card
	
	-- 버튼용 가로 레이아웃 컨테이너
	local btnContainer = Instance.new("Frame")
	btnContainer.Name = "Buttons"
	btnContainer.Size = UDim2.new(0.9, 0, 0.22, 0)
	btnContainer.Position = UDim2.new(0.5, 0, 0.72, 0)
	btnContainer.AnchorPoint = Vector2.new(0.5, 0)
	btnContainer.BackgroundTransparency = 1
	btnContainer.Parent = card
	
	local listLayout = Instance.new("UIListLayout")
	listLayout.FillDirection = Enum.FillDirection.Horizontal
	listLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
	listLayout.Padding = UDim.new(0, 20)
	listLayout.Parent = btnContainer
	
	-- "예" 버튼
	local yesBtn = Instance.new("TextButton")
	yesBtn.Name = "YesBtn"
	yesBtn.Size = UDim2.new(0.4, 0, 1, 0)
	yesBtn.BackgroundColor3 = Color3.fromRGB(0, 180, 120) -- 네온 크롬 그린
	yesBtn.Text = "예"
	yesBtn.TextColor3 = Color3.new(1, 1, 1)
	yesBtn.Font = Enum.Font.GothamBold
	yesBtn.TextSize = 14
	yesBtn.Modal = true -- 마우스 해제 중요!
	yesBtn.Parent = btnContainer
	
	local yesCorner = Instance.new("UICorner")
	yesCorner.CornerRadius = UDim.new(0, 8)
	yesCorner.Parent = yesBtn
	
	yesBtn.MouseEnter:Connect(function()
		TweenService:Create(yesBtn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(0, 210, 140)}):Play()
	end)
	yesBtn.MouseLeave:Connect(function()
		TweenService:Create(yesBtn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(0, 180, 120)}):Play()
	end)
	yesBtn.MouseButton1Click:Connect(function()
		PromptHireNPC:FireServer(venueName, true)
		if promptGui then
			promptGui:Destroy()
			promptGui = nil
		end
	end)
	
	-- "아니오" 버튼
	local noBtn = Instance.new("TextButton")
	noBtn.Name = "NoBtn"
	noBtn.Size = UDim2.new(0.4, 0, 1, 0)
	noBtn.BackgroundColor3 = Color3.fromRGB(180, 55, 60) -- 네온 레드
	noBtn.Text = "아니오"
	noBtn.TextColor3 = Color3.new(1, 1, 1)
	noBtn.Font = Enum.Font.GothamBold
	noBtn.TextSize = 14
	noBtn.Modal = true
	noBtn.Parent = btnContainer
	
	local noCorner = Instance.new("UICorner")
	noCorner.CornerRadius = UDim.new(0, 8)
	noCorner.Parent = noBtn
	
	noBtn.MouseEnter:Connect(function()
		TweenService:Create(noBtn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(210, 70, 75)}):Play()
	end)
	noBtn.MouseLeave:Connect(function()
		TweenService:Create(noBtn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(180, 55, 60)}):Play()
	end)
	noBtn.MouseButton1Click:Connect(function()
		PromptHireNPC:FireServer(venueName, false)
		if promptGui then
			promptGui:Destroy()
			promptGui = nil
		end
	end)
	UpdateResponsiveLayout()
end

PromptHireNPC.OnClientEvent:Connect(function(venueName, show)
	if show == true then
		CreateNPCHirePrompt(venueName)
		print("[RhythmClient] Prompted to hire NPC for:", venueName)
	else
		local existingPrompt = playerGui:FindFirstChild("RhythmPromptGui")
		if existingPrompt then
			existingPrompt:Destroy()
		end
		promptGui = nil
		print("[RhythmClient] NPC Prompt cleared for:", venueName)
	end
end)

---------------------------------------------------
-- 7. 유저 레벨 및 NPC 레슨 진행정보 동기화 수신
---------------------------------------------------
local SyncProgress = RemoteFolder:WaitForChild("SyncProgress")
local LessonNPC = RemoteFolder:WaitForChild("LessonNPC")
local RenameNPC = RemoteFolder:WaitForChild("RenameNPC")

SyncProgress.OnClientEvent:Connect(function(progressData)
	print("[RhythmClient] SyncProgress received! NPCNames:", game:GetService("HttpService"):JSONEncode(progressData.NPCNames or {}))
	myProgress = progressData
	-- 로비 UI 갱신
	if lobbyGui and _G.updateLobbyProgressUI then
		_G.updateLobbyProgressUI()
	end
	-- 아카데미 UI 갱신
	if academyGui and updateAcademyUI then
		updateAcademyUI()
	end
end)

---------------------------------------------------
-- 8. 리듬 상점 (RHYTHM SHOP) UI 생성 및 처리
---------------------------------------------------
local shopGui = nil

local function OpenRhythmShopUI()
	if shopGui then
		shopGui:Destroy()
		shopGui = nil
		return
	end
	
	shopGui = Instance.new("ScreenGui")
	shopGui.Name = "RhythmShopGui"
	shopGui.ResetOnSpawn = false
	shopGui.Parent = playerGui
	
	-- 상점 메인 보드 (글라스모피즘 스타일)
	local board = Instance.new("Frame")
	board.Name = "ShopBoard"
	board.Size = UDim2.new(0.75, 0, 0.65, 0)
	board.Position = UDim2.new(0.5, 0, 0.5, 0)
	board.AnchorPoint = Vector2.new(0.5, 0.5)
	board.BackgroundColor3 = Color3.fromRGB(24, 20, 42)
	board.BackgroundTransparency = 0.15
	board.Parent = shopGui
	
	local boardCorner = Instance.new("UICorner")
	boardCorner.CornerRadius = UDim.new(0, 20)
	boardCorner.Parent = board
	
	local boardStroke = Instance.new("UIStroke")
	boardStroke.Color = Color3.fromRGB(150, 100, 255) -- 네온 퍼플
	boardStroke.Thickness = 2.5
	boardStroke.Transparency = 0.3
	boardStroke.Parent = board
	
	-- 상점 대제목
	local shopTitle = Instance.new("TextLabel")
	shopTitle.Size = UDim2.new(1, 0, 0.15, 0)
	shopTitle.Position = UDim2.new(0, 0, 0.05, 0)
	shopTitle.BackgroundTransparency = 1
	shopTitle.Text = "리듬 상점 (RHYTHM SHOP)"
	shopTitle.TextColor3 = Color3.fromRGB(255, 235, 100)
	shopTitle.Font = Enum.Font.GothamBold
	shopTitle.TextSize = 24
	shopTitle.Parent = board
	
	-- 상점 설명구
	local shopSubtitle = Instance.new("TextLabel")
	shopSubtitle.Size = UDim2.new(1, 0, 0.08, 0)
	shopSubtitle.Position = UDim2.new(0, 0, 0.18, 0)
	shopSubtitle.BackgroundTransparency = 1
	shopSubtitle.Text = "악기별 전용 장비 및 소모품을 구매하여 대응하는 NPC의 전수 경험치(XP)를 획득하세요!"
	shopSubtitle.TextColor3 = Color3.fromRGB(160, 150, 185)
	shopSubtitle.Font = Enum.Font.Gotham
	shopSubtitle.TextSize = 12
	shopSubtitle.Parent = board
	
	-- 닫기 버튼 (X)
	local closeBtn = Instance.new("TextButton")
	closeBtn.Name = "CloseButton"
	closeBtn.Size = UDim2.new(0.06, 0, 0.08, 0)
	closeBtn.Position = UDim2.new(0.92, 0, 0.04, 0)
	closeBtn.BackgroundColor3 = Color3.fromRGB(180, 55, 60)
	closeBtn.Text = "X"
	closeBtn.TextColor3 = Color3.new(1, 1, 1)
	closeBtn.Font = Enum.Font.GothamBold
	closeBtn.TextSize = 14
	closeBtn.Modal = true
	closeBtn.Parent = board
	
	local closeCorner = Instance.new("UICorner")
	closeCorner.CornerRadius = UDim.new(0, 8)
	closeCorner.Parent = closeBtn
	
	closeBtn.MouseButton1Click:Connect(function()
		if shopGui then
			shopGui:Destroy()
			shopGui = nil
		end
	end)
	
	-- 상품 가로 정렬 컨테이너
	local itemContainer = Instance.new("Frame")
	itemContainer.Name = "ItemContainer"
	itemContainer.Size = UDim2.new(0.94, 0, 0.6, 0)
	itemContainer.Position = UDim2.new(0.5, 0, 0.32, 0)
	itemContainer.AnchorPoint = Vector2.new(0.5, 0)
	itemContainer.BackgroundTransparency = 1
	itemContainer.Parent = board
	
	local listLayout = Instance.new("UIListLayout")
	listLayout.FillDirection = Enum.FillDirection.Horizontal
	listLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
	listLayout.VerticalAlignment = Enum.VerticalAlignment.Center
	listLayout.Padding = UDim.new(0, 10)
	listLayout.Parent = itemContainer
	
	-- 경험치 팩 상품 리스트 구성 (4대 악기 파트 소모품/장비 아이템 개편)
	local products = {
		{
			id = 1234567891,
			name = "베이스드럼 킥 팩",
			desc = "드럼 NPC 전용 연습 장비",
			xp = "+1,000 드럼 XP",
			priceText = "80 Robux",
			icon = "🥁",
			color = Color3.fromRGB(255, 90, 95)
		},
		{
			id = 1234567892,
			name = "프리미엄 기타줄",
			desc = "기타 NPC 전용 악기 소모품",
			xp = "+1,000 기타 XP",
			priceText = "80 Robux",
			icon = "🎸",
			color = Color3.fromRGB(0, 205, 140)
		},
		{
			id = 1234567893,
			name = "묵직한 베이스줄",
			desc = "베이스 NPC 전용 악기 소모품",
			xp = "+1,000 베이스 XP",
			priceText = "80 Robux",
			icon = "🎻",
			color = Color3.fromRGB(0, 150, 255)
		},
		{
			id = 1234567894,
			name = "고성능 음원 모듈",
			desc = "키보드 NPC 전용 사운드팩",
			xp = "+1,000 키보드 XP",
			priceText = "80 Robux",
			icon = "🎹",
			color = Color3.fromRGB(255, 180, 0)
		}
	}
	
	for _, prod in ipairs(products) do
		local card = Instance.new("Frame")
		card.Name = prod.name .. "Card"
		card.Size = UDim2.new(0.22, 0, 0.95, 0)
		card.BackgroundColor3 = Color3.fromRGB(38, 32, 60)
		card.Parent = itemContainer
		
		local cardCorner = Instance.new("UICorner")
		cardCorner.CornerRadius = UDim.new(0, 12)
		cardCorner.Parent = card
		
		local cardStroke = Instance.new("UIStroke")
		cardStroke.Color = prod.color
		cardStroke.Thickness = 1.5
		cardStroke.Transparency = 0.6
		cardStroke.Parent = card
		
		-- 상품 아이콘
		local iconLbl = Instance.new("TextLabel")
		iconLbl.Size = UDim2.new(1, 0, 0.3, 0)
		iconLbl.Position = UDim2.new(0, 0, 0.08, 0)
		iconLbl.BackgroundTransparency = 1
		iconLbl.Text = prod.icon
		iconLbl.TextSize = 32
		iconLbl.Parent = card
		
		-- 상품 이름
		local nameLbl = Instance.new("TextLabel")
		nameLbl.Size = UDim2.new(1, 0, 0.15, 0)
		nameLbl.Position = UDim2.new(0, 0, 0.38, 0)
		nameLbl.BackgroundTransparency = 1
		nameLbl.Text = prod.name
		nameLbl.TextColor3 = Color3.new(1, 1, 1)
		nameLbl.Font = Enum.Font.GothamBold
		nameLbl.TextSize = 14
		nameLbl.Parent = card
		
		-- 상품 설명
		local descLbl = Instance.new("TextLabel")
		descLbl.Size = UDim2.new(0.9, 0, 0.12, 0)
		descLbl.Position = UDim2.new(0.05, 0, 0.52, 0)
		descLbl.BackgroundTransparency = 1
		descLbl.Text = prod.desc
		descLbl.TextColor3 = Color3.fromRGB(150, 140, 175)
		descLbl.Font = Enum.Font.Gotham
		descLbl.TextSize = 10
		descLbl.Parent = card
		
		-- 획득 XP 표시
		local xpLbl = Instance.new("TextLabel")
		xpLbl.Size = UDim2.new(1, 0, 0.12, 0)
		xpLbl.Position = UDim2.new(0, 0, 0.65, 0)
		xpLbl.BackgroundTransparency = 1
		xpLbl.Text = prod.xp
		xpLbl.TextColor3 = Color3.fromRGB(100, 255, 180) -- 밝은 그린
		xpLbl.Font = Enum.Font.GothamBold
		xpLbl.TextSize = 16
		xpLbl.Parent = card
		
		-- 구매 가격 버튼
		local buyBtn = Instance.new("TextButton")
		buyBtn.Name = "BuyButton"
		buyBtn.Size = UDim2.new(0.8, 0, 0.12, 0)
		buyBtn.Position = UDim2.new(0.1, 0, 0.8, 0)
		buyBtn.BackgroundColor3 = Color3.fromRGB(60, 50, 90)
		buyBtn.Text = prod.priceText
		buyBtn.TextColor3 = Color3.new(1, 1, 1)
		buyBtn.Font = Enum.Font.GothamBold
		buyBtn.TextSize = 11
		buyBtn.Modal = true
		buyBtn.Parent = card
		
		local buyCorner = Instance.new("UICorner")
		buyCorner.CornerRadius = UDim.new(0, 8)
		buyCorner.Parent = buyBtn
		
		local buyStroke = Instance.new("UIStroke")
		buyStroke.Color = prod.color
		buyStroke.Thickness = 1.0
		buyStroke.Parent = buyBtn
		
		-- 호버 효과
		buyBtn.MouseEnter:Connect(function()
			TweenService:Create(buyBtn, TweenInfo.new(0.2), {BackgroundColor3 = prod.color, TextColor3 = Color3.fromRGB(15, 12, 28)}):Play()
		end)
		buyBtn.MouseLeave:Connect(function()
			TweenService:Create(buyBtn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(60, 50, 90), TextColor3 = Color3.new(1, 1, 1)}):Play()
		end)
		
		-- 클릭 결제 연결
		buyBtn.MouseButton1Click:Connect(function()
			print("[RhythmClient] Prompting purchase for Product ID:", prod.id)
			MarketplaceService:PromptProductPurchase(player, prod.id)
		end)
	end
end

_G.OpenRhythmShopUI = OpenRhythmShopUI

-- 상점 발판 Proximity 거리 감지 루프
local isNearShopPad = false

task.spawn(function()
	while true do
		task.wait(0.1)
		local character = player.Character
		local rootPart = character and character:FindFirstChild("HumanoidRootPart")
		
		if rootPart then
			local lobbyWorld = workspace:FindFirstChild("LobbyWorld")
			local shopBuilding = lobbyWorld and lobbyWorld:FindFirstChild("ShopBuilding")
			local shopPad = shopBuilding and shopBuilding:FindFirstChild("ShopPad")
			
			if shopPad then
				local distance = (rootPart.Position - shopPad.Position).Magnitude
				if distance <= 6 then
					if not isNearShopPad then
						isNearShopPad = true
						if not shopGui then
							OpenRhythmShopUI()
						end
					end
				else
					if isNearShopPad then
						isNearShopPad = false
						if shopGui then
							shopGui:Destroy()
							shopGui = nil
						end
					end
				end
			else
				if isNearShopPad then
					isNearShopPad = false
					if shopGui then
						shopGui:Destroy()
						shopGui = nil
					end
				end
			end
		end
	end
end)

---------------------------------------------------
-- 9. 밴드 아카데미 (BAND ACADEMY) UI 생성 및 처리
---------------------------------------------------
local myLvlLbl, spendableXpLbl, xpBarFill
local academyNpcCards = {}

local TEST_COOLDOWN = true -- 개발 검증용 플래그 (true=10초, false=30일)

-- 남은 시간 포맷팅 헬퍼 함수
local function formatTimeLeft(seconds)
	if seconds <= 0 then return "" end
	if seconds < 60 then
		return string.format("🔒 %d초 남음", math.ceil(seconds))
	elseif seconds < 3600 then
		return string.format("🔒 %d분 남음", math.ceil(seconds / 60))
	elseif seconds < 86400 then
		return string.format("🔒 %d시간 남음", math.ceil(seconds / 3600))
	else
		return string.format("🔒 %d일 남음", math.ceil(seconds / 86400))
	end
end

local upgradeCosts = {[1] = 200, [2] = 500, [3] = 1200, [4] = 3000}
local gradeNames = {[1] = "루키", [2] = "인디", [3] = "메이저", [4] = "스타", [5] = "레전드"}

-- UTF-8 문자열의 실제 글자 수를 안전하게 반환하는 헬퍼 함수
local function getUtf8Length(str)
	if not str then return 0 end
	local success, len = pcall(function()
		return utf8.len(str)
	end)
	if success and len then
		return len
	end
	-- 대체 방법: UTF-8 continuation byte가 아닌 바이트들만 카운트
	local _, count = string.gsub(str, "[^\128-\191]", "")
	return count
end

-- 멤버 이름 변경 다이얼로그 모달 오픈
local function OpenRenameDialog(role, currentName)
	if not academyGui then return end
	
	-- 기존 창 위에 덮어씌울 모달 다이얼로그 생성
	local board = academyGui:FindFirstChild("AcademyBoard")
	if not board then return end
	
	local dialogBg = Instance.new("Frame")
	dialogBg.Name = "RenameDialogBg"
	dialogBg.Size = UDim2.new(1, 0, 1, 0)
	dialogBg.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	dialogBg.BackgroundTransparency = 0.5
	dialogBg.ZIndex = 10
	dialogBg.Active = true -- 클릭 이벤트 관통 방지
	dialogBg.Parent = board
	
	local dialog = Instance.new("Frame")
	dialog.Size = UDim2.new(0.5, 0, 0.45, 0)
	dialog.Position = UDim2.new(0.5, 0, 0.5, 0)
	dialog.AnchorPoint = Vector2.new(0.5, 0.5)
	dialog.BackgroundColor3 = Color3.fromRGB(30, 24, 50)
	dialog.ZIndex = 11
	dialog.Parent = dialogBg
	
	local dialogCorner = Instance.new("UICorner")
	dialogCorner.CornerRadius = UDim.new(0, 12)
	dialogCorner.Parent = dialog
	
	local dialogStroke = Instance.new("UIStroke")
	dialogStroke.Color = Color3.fromRGB(0, 240, 255)
	dialogStroke.Thickness = 1.5
	dialogStroke.Parent = dialog
	
	local title = Instance.new("TextLabel")
	title.Size = UDim2.new(1, 0, 0.25, 0)
	title.BackgroundTransparency = 1
	title.Text = "✏️ 멤버 이름 변경"
	title.TextColor3 = Color3.new(1, 1, 1)
	title.Font = Enum.Font.GothamBold
	title.TextSize = 14
	title.ZIndex = 12
	title.Parent = dialog
	
	local subtitle = Instance.new("TextLabel")
	subtitle.Size = UDim2.new(0.9, 0, 0.15, 0)
	subtitle.Position = UDim2.new(0.05, 0, 0.22, 0)
	subtitle.BackgroundTransparency = 1
	subtitle.Text = "새로운 이름을 입력하세요 (1~12글자):"
	subtitle.TextColor3 = Color3.fromRGB(180, 180, 200)
	subtitle.Font = Enum.Font.Gotham
	subtitle.TextSize = 10
	subtitle.ZIndex = 12
	subtitle.Parent = dialog
	
	local textBox = Instance.new("TextBox")
	textBox.Size = UDim2.new(0.8, 0, 0.2, 0)
	textBox.Position = UDim2.new(0.1, 0, 0.4, 0)
	textBox.BackgroundColor3 = Color3.fromRGB(15, 12, 25)
	textBox.Text = currentName
	textBox.TextColor3 = Color3.new(1, 1, 1)
	textBox.Font = Enum.Font.GothamBold
	textBox.TextSize = 13
	textBox.ClearTextOnFocus = false
	textBox.ZIndex = 12
	textBox.Parent = dialog
	
	local tbCorner = Instance.new("UICorner")
	tbCorner.CornerRadius = UDim.new(0, 6)
	tbCorner.Parent = textBox
	
	local tbStroke = Instance.new("UIStroke")
	tbStroke.Color = Color3.fromRGB(0, 240, 255)
	tbStroke.Thickness = 1
	tbStroke.Parent = textBox
	
	-- 확인/취소 버튼 컨테이너
	local btnFrame = Instance.new("Frame")
	btnFrame.Size = UDim2.new(0.8, 0, 0.2, 0)
	btnFrame.Position = UDim2.new(0.1, 0, 0.7, 0)
	btnFrame.BackgroundTransparency = 1
	btnFrame.ZIndex = 12
	btnFrame.Parent = dialog
	
	local cancelBtn = Instance.new("TextButton")
	cancelBtn.Size = UDim2.new(0.45, 0, 1, 0)
	cancelBtn.BackgroundColor3 = Color3.fromRGB(120, 50, 60)
	cancelBtn.Text = "취소"
	cancelBtn.TextColor3 = Color3.new(1, 1, 1)
	cancelBtn.Font = Enum.Font.GothamBold
	cancelBtn.TextSize = 11
	cancelBtn.ZIndex = 13
	cancelBtn.Modal = true
	cancelBtn.Parent = btnFrame
	
	local cancelCorner = Instance.new("UICorner")
	cancelCorner.CornerRadius = UDim.new(0, 6)
	cancelCorner.Parent = cancelBtn
	
	cancelBtn.MouseButton1Click:Connect(function()
		dialogBg:Destroy()
	end)
	
	local confirmBtn = Instance.new("TextButton")
	confirmBtn.Size = UDim2.new(0.45, 0, 1, 0)
	confirmBtn.Position = UDim2.new(0.55, 0, 0, 0)
	confirmBtn.BackgroundColor3 = Color3.fromRGB(0, 180, 120)
	confirmBtn.Text = "확인"
	confirmBtn.TextColor3 = Color3.new(1, 1, 1)
	confirmBtn.Font = Enum.Font.GothamBold
	confirmBtn.TextSize = 11
	confirmBtn.ZIndex = 13
	confirmBtn.Modal = true
	confirmBtn.Parent = btnFrame
	
	local confirmCorner = Instance.new("UICorner")
	confirmCorner.CornerRadius = UDim.new(0, 6)
	confirmCorner.Parent = confirmBtn
	
	confirmBtn.MouseButton1Click:Connect(function()
		local txt = textBox.Text:match("^%s*(.-)%s*$") -- 공백 트리밍
		local charLen = getUtf8Length(txt)
		if charLen >= 1 and charLen <= 12 then
			print("[RhythmClient] Fire RenameNPC:", role, "->", txt)
			RenameNPC:FireServer(role, txt)
			dialogBg:Destroy()
		else
			-- 유효하지 않은 이름 피드백
			textBox.Text = "1~12글자 제한!"
			textBox.TextColor3 = Color3.fromRGB(255, 100, 100)
			task.delay(1.5, function()
				if textBox then
					textBox.Text = currentName
					textBox.TextColor3 = Color3.new(1, 1, 1)
				end
			end)
		end
	end)
end

-- 아카데미 UI 실시간 업데이트 함수
function updateAcademyUI()
	print("[RhythmClient] updateAcademyUI called. academyGui is not nil. myProgress exists:", tostring(myProgress ~= nil))
	if not academyGui then return end
	if not myProgress then return end
	print("[RhythmClient] myProgress.NPCNames: ", game:GetService("HttpService"):JSONEncode(myProgress.NPCNames or {}))
	
	local level = myProgress.Level or 1
	local levelName = myProgress.LevelName or "Rookie"
	local lifetimeXP = myProgress.LifetimeXP or 0
	local spendable = myProgress.SpendableXP or 0
	local npcLevels = myProgress.NPCLevels or {}
	local npcNames = myProgress.NPCNames or {Drum = "도현", Guitar = "한결", Bass = "서우", Keyboard = "예준"}
	
	local koreanTitles = {
		Rookie = "루키",
		Indie = "인디",
		Major = "메이저",
		Star = "스타",
		Legend = "레전드"
	}
	local displayTitle = koreanTitles[levelName] or levelName
	
	if myLvlLbl then
		myLvlLbl.Text = string.format("LV.%d %s\n(%d XP)", level, displayTitle, lifetimeXP)
	end
	if spendableXpLbl then
		local spendableInstXP = myProgress.SpendableInstrumentXP or {Drum = 0, Guitar = 0, Bass = 0, Keyboard = 0}
		spendableXpLbl.Text = string.format("보유 전수 XP\n🥁 %d  🎸 %d  🎻 %d  🎹 %d",
			spendableInstXP.Drum or 0,
			spendableInstXP.Guitar or 0,
			spendableInstXP.Bass or 0,
			spendableInstXP.Keyboard or 0
		)
	end
	
	if xpBarFill then
		local ratio = getLevelProgressRatio(lifetimeXP)
		xpBarFill.Size = UDim2.new(ratio, 0, 1, 0)
	end
	
	for role, cardData in pairs(academyNpcCards) do
		local currentNPCLevel = npcLevels[role] or 1
		local gradeName = gradeNames[currentNPCLevel] or "루키"
		local currentName = npcNames[role] or (role == "Guitar" and "한결" or role == "Drum" and "도현" or role == "Bass" and "서우" or "예준")
		
		local icon = "🎵"
		if role == "Guitar" then icon = "🎸"
		elseif role == "Drum" then icon = "🥁"
		elseif role == "Bass" then icon = "🎻"
		elseif role == "Keyboard" then icon = "🎹"
		end
		
		cardData.nameLabel.Text = icon .. " " .. currentName
		cardData.statusLabel.Text = string.format("LV.%d %s", currentNPCLevel, gradeName)
		
		-- 이름 변경 버튼 상태 및 쿨다운 갱신
		local renameBtn = cardData.renameBtn
		if renameBtn then
			local renameTimes = myProgress.NPCLastRenameTimes or {}
			local lastRename = renameTimes[role] or 0
			local now = os.time()
			local cooldownPeriod = TEST_COOLDOWN and 10 or (30 * 24 * 60 * 60)
			
			if now - lastRename < cooldownPeriod then
				local timeLeft = cooldownPeriod - (now - lastRename)
				renameBtn.Text = formatTimeLeft(timeLeft)
				renameBtn.BackgroundColor3 = Color3.fromRGB(35, 38, 45)
				renameBtn.TextColor3 = Color3.fromRGB(130, 135, 145)
				renameBtn.Active = false
			else
				renameBtn.Text = "✏️ 이름 변경"
				renameBtn.BackgroundColor3 = Color3.fromRGB(45, 55, 75)
				renameBtn.TextColor3 = Color3.fromRGB(200, 230, 255)
				renameBtn.Active = true
			end
		end
		
		local upBtn = cardData.upBtn
		if currentNPCLevel >= 5 then
			upBtn.Text = "최대 레벨"
			upBtn.BackgroundColor3 = Color3.fromRGB(50, 42, 70)
			upBtn.TextColor3 = Color3.fromRGB(150, 140, 160)
			upBtn.Active = false
		else
			local cost = upgradeCosts[currentNPCLevel] or 0
			local instXpTable = myProgress.SpendableInstrumentXP or {Drum = 0, Guitar = 0, Bass = 0, Keyboard = 0}
			local playerInstXP = instXpTable[role] or 0
			
			upBtn.Text = string.format("전수 (%d/%d XP)", playerInstXP, cost)
			if playerInstXP >= cost then
				upBtn.BackgroundColor3 = Color3.fromRGB(110, 50, 200)
				upBtn.TextColor3 = Color3.new(1, 1, 1)
				upBtn.Active = true
			else
				upBtn.BackgroundColor3 = Color3.fromRGB(50, 42, 70)
				upBtn.TextColor3 = Color3.fromRGB(150, 140, 160)
				upBtn.Active = false
			end
		end
	end
end

-- 밴드 아카데미 UI 모달 생성
local function OpenRhythmAcademyUI()
	if academyGui then
		academyGui:Destroy()
		academyGui = nil
		return
	end
	
	academyGui = Instance.new("ScreenGui")
	academyGui.Name = "RhythmAcademyGui"
	academyGui.ResetOnSpawn = false
	academyGui.Parent = playerGui
	
	-- 메인 보드 (글라스모피즘 스타일)
	local board = Instance.new("Frame")
	board.Name = "AcademyBoard"
	board.Size = UDim2.new(0.75, 0, 0.72, 0)
	board.Position = UDim2.new(0.5, 0, 0.5, 0)
	board.AnchorPoint = Vector2.new(0.5, 0.5)
	board.BackgroundColor3 = Color3.fromRGB(20, 24, 42)
	board.BackgroundTransparency = 0.15
	board.Parent = academyGui
	
	local boardCorner = Instance.new("UICorner")
	boardCorner.CornerRadius = UDim.new(0, 20)
	boardCorner.Parent = board
	
	local boardStroke = Instance.new("UIStroke")
	boardStroke.Color = Color3.fromRGB(0, 240, 255) -- 청록색 네온
	boardStroke.Thickness = 2.5
	boardStroke.Transparency = 0.3
	boardStroke.Parent = board
	
	-- 닫기 버튼 (X)
	local closeBtn = Instance.new("TextButton")
	closeBtn.Name = "CloseButton"
	closeBtn.Size = UDim2.new(0.05, 0, 0.07, 0)
	closeBtn.Position = UDim2.new(0.93, 0, 0.03, 0)
	closeBtn.BackgroundColor3 = Color3.fromRGB(180, 55, 60)
	closeBtn.Text = "X"
	closeBtn.TextColor3 = Color3.new(1, 1, 1)
	closeBtn.Font = Enum.Font.GothamBold
	closeBtn.TextSize = 14
	closeBtn.Modal = true
	closeBtn.Parent = board
	
	local closeCorner = Instance.new("UICorner")
	closeCorner.CornerRadius = UDim.new(0, 8)
	closeCorner.Parent = closeBtn
	
	closeBtn.MouseButton1Click:Connect(function()
		if academyGui then
			academyGui:Destroy()
			academyGui = nil
		end
	end)
	
	---------------------------------------------------
	-- [왼쪽 영역] 플레이어 정보 (0.32 width)
	---------------------------------------------------
	local leftPanel = Instance.new("Frame")
	leftPanel.Name = "LeftPanel"
	leftPanel.Size = UDim2.new(0.32, 0, 0.9, 0)
	leftPanel.Position = UDim2.new(0.03, 0, 0.05, 0)
	leftPanel.BackgroundColor3 = Color3.fromRGB(28, 32, 60)
	leftPanel.BackgroundTransparency = 0.4
	leftPanel.Parent = board
	
	local lpCorner = Instance.new("UICorner")
	lpCorner.CornerRadius = UDim.new(0, 16)
	lpCorner.Parent = leftPanel
	
	local lpStroke = Instance.new("UIStroke")
	lpStroke.Color = Color3.fromRGB(0, 240, 255)
	lpStroke.Thickness = 1
	lpStroke.Transparency = 0.6
	lpStroke.Parent = leftPanel
	
	-- 아카데미 메인 제목
	local acTitle = Instance.new("TextLabel")
	acTitle.Size = UDim2.new(0.9, 0, 0.12, 0)
	acTitle.Position = UDim2.new(0.05, 0, 0.06, 0)
	acTitle.BackgroundTransparency = 1
	acTitle.Text = "🏫 BAND ACADEMY"
	acTitle.TextColor3 = Color3.fromRGB(0, 240, 255)
	acTitle.Font = Enum.Font.GothamBold
	acTitle.TextSize = 18
	acTitle.TextXAlignment = Enum.TextXAlignment.Center
	acTitle.Parent = leftPanel
	
	-- 아카데미 부제목
	local acSub = Instance.new("TextLabel")
	acSub.Size = UDim2.new(0.9, 0, 0.1, 0)
	acSub.Position = UDim2.new(0.05, 0, 0.18, 0)
	acSub.BackgroundTransparency = 1
	acSub.Text = "멤버 육성 및 관리"
	acSub.TextColor3 = Color3.fromRGB(150, 200, 220)
	acSub.Font = Enum.Font.GothamMedium
	acSub.TextSize = 11
	acSub.Parent = leftPanel
	
	-- 구분선
	local sep = Instance.new("Frame")
	sep.Size = UDim2.new(0.8, 0, 0, 1)
	sep.Position = UDim2.new(0.1, 0, 0.32, 0)
	sep.BackgroundColor3 = Color3.fromRGB(0, 240, 255)
	sep.BackgroundTransparency = 0.7
	sep.BorderSizePixel = 0
	sep.Parent = leftPanel
	
	-- 내 레벨 정보
	myLvlLbl = Instance.new("TextLabel")
	myLvlLbl.Size = UDim2.new(0.9, 0, 0.12, 0)
	myLvlLbl.Position = UDim2.new(0.05, 0, 0.36, 0)
	myLvlLbl.BackgroundTransparency = 1
	myLvlLbl.Text = "LV.1 루키 (0 XP)"
	myLvlLbl.TextColor3 = Color3.fromRGB(255, 235, 100)
	myLvlLbl.Font = Enum.Font.GothamBold
	myLvlLbl.TextSize = 14
	myLvlLbl.Parent = leftPanel
	
	-- 보유 전수 경험치
	spendableXpLbl = Instance.new("TextLabel")
	spendableXpLbl.Size = UDim2.new(0.9, 0, 0.12, 0)
	spendableXpLbl.Position = UDim2.new(0.05, 0, 0.46, 0)
	spendableXpLbl.BackgroundTransparency = 1
	spendableXpLbl.Text = "보유 전수 XP:\n🥁 0  🎸 0  🎻 0  🎹 0"
	spendableXpLbl.TextColor3 = Color3.fromRGB(100, 255, 180)
	spendableXpLbl.Font = Enum.Font.GothamBold
	spendableXpLbl.TextSize = 10
	spendableXpLbl.TextWrapped = true
	spendableXpLbl.Parent = leftPanel
	
	-- 레벨 경험치 바 배경
	local xpBarBg = Instance.new("Frame")
	xpBarBg.Size = UDim2.new(0.8, 0, 0.04, 0)
	xpBarBg.Position = UDim2.new(0.1, 0, 0.6, 0)
	xpBarBg.BackgroundColor3 = Color3.fromRGB(45, 38, 70)
	xpBarBg.Parent = leftPanel
	
	local xpbCorner = Instance.new("UICorner")
	xpbCorner.CornerRadius = UDim.new(0, 4)
	xpbCorner.Parent = xpBarBg
	
	xpBarFill = Instance.new("Frame")
	xpBarFill.Size = UDim2.new(0, 0, 1, 0)
	xpBarFill.BackgroundColor3 = Color3.fromRGB(0, 240, 255)
	xpBarFill.Parent = xpBarBg
	
	local xpfCorner = Instance.new("UICorner")
	xpfCorner.CornerRadius = UDim.new(0, 4)
	xpfCorner.Parent = xpBarFill
	
	local tipLbl = Instance.new("TextLabel")
	tipLbl.Size = UDim2.new(0.9, 0, 0.22, 0)
	tipLbl.Position = UDim2.new(0.05, 0, 0.72, 0)
	tipLbl.BackgroundTransparency = 1
	tipLbl.Text = "💡 팁: 공연을 완곡하여 획득한 경험치는 멤버들에게 전수하여 연주 정확도를 상승시킬 수 있습니다."
	tipLbl.TextColor3 = Color3.fromRGB(140, 160, 180)
	tipLbl.Font = Enum.Font.Gotham
	tipLbl.TextSize = 9
	tipLbl.TextWrapped = true
	tipLbl.Parent = leftPanel
	
	---------------------------------------------------
	-- [오른쪽 영역] NPC 리스트 (0.58 width)
	---------------------------------------------------
	local rightPanel = Instance.new("Frame")
	rightPanel.Name = "RightPanel"
	rightPanel.Size = UDim2.new(0.58, 0, 0.9, 0)
	rightPanel.Position = UDim2.new(0.38, 0, 0.05, 0)
	rightPanel.BackgroundTransparency = 1
	rightPanel.Parent = board
	
	-- 리스트 타이틀
	local listTitle = Instance.new("TextLabel")
	listTitle.Size = UDim2.new(1, 0, 0.08, 0)
	listTitle.BackgroundTransparency = 1
	listTitle.Text = "👥 아카데미 훈련생 멤버 목록"
	listTitle.TextColor3 = Color3.new(1, 1, 1)
	listTitle.Font = Enum.Font.GothamBold
	listTitle.TextSize = 14
	listTitle.TextXAlignment = Enum.TextXAlignment.Left
	listTitle.Parent = rightPanel
	
	-- 리스트 스크롤러/컨테이너
	local npcList = Instance.new("Frame")
	npcList.Size = UDim2.new(1, 0, 0.88, 0)
	npcList.Position = UDim2.new(0, 0, 0.1, 0)
	npcList.BackgroundTransparency = 1
	npcList.Parent = rightPanel
	
	local npcLayout = Instance.new("UIListLayout")
	npcLayout.FillDirection = Enum.FillDirection.Vertical
	npcLayout.VerticalAlignment = Enum.VerticalAlignment.Top
	npcLayout.Padding = UDim.new(0, 8)
	npcLayout.Parent = npcList
	
	local roles = {"Drum", "Guitar", "Bass", "Keyboard"}
	local themeColors = {
		Drum = Color3.fromRGB(255, 90, 95),
		Guitar = Color3.fromRGB(0, 205, 140),
		Bass = Color3.fromRGB(0, 150, 255),
		Keyboard = Color3.fromRGB(255, 180, 0)
	}
	
	academyNpcCards = {}
	
	for _, role in ipairs(roles) do
		local cardItem = Instance.new("Frame")
		cardItem.Name = role .. "AcademyCard"
		cardItem.Size = UDim2.new(0.96, 0, 0.22, 0)
		cardItem.BackgroundColor3 = Color3.fromRGB(38, 32, 60)
		cardItem.Parent = npcList
		
		local cardCorner = Instance.new("UICorner")
		cardCorner.CornerRadius = UDim.new(0, 8)
		cardCorner.Parent = cardItem
		
		local cardStroke = Instance.new("UIStroke")
		cardStroke.Color = themeColors[role]
		cardStroke.Thickness = 1.5
		cardStroke.Transparency = 0.7
		cardStroke.Parent = cardItem
		
		-- NPC 역할 및 현재 이름
		local nameLabel = Instance.new("TextLabel")
		nameLabel.Name = "NameLabel"
		nameLabel.Size = UDim2.new(0.42, 0, 0.5, 0)
		nameLabel.Position = UDim2.new(0.04, 0, 0.1, 0)
		nameLabel.BackgroundTransparency = 1
		nameLabel.Text = role
		nameLabel.TextColor3 = Color3.new(1, 1, 1)
		nameLabel.Font = Enum.Font.GothamBold
		nameLabel.TextSize = 13
		nameLabel.TextXAlignment = Enum.TextXAlignment.Left
		nameLabel.Parent = cardItem
		
		-- NPC 등급 및 레벨
		local statusLabel = Instance.new("TextLabel")
		statusLabel.Name = "StatusLabel"
		statusLabel.Size = UDim2.new(0.04, 0, 0.5, 0) -- 임시 초기 설정 후 리사이즈
		statusLabel.Size = UDim2.new(0.42, 0, 0.4, 0)
		statusLabel.Position = UDim2.new(0.04, 0, 0.5, 0)
		statusLabel.BackgroundTransparency = 1
		statusLabel.Text = "LV.1 루키"
		statusLabel.TextColor3 = themeColors[role]
		statusLabel.Font = Enum.Font.GothamMedium
		statusLabel.TextSize = 11
		statusLabel.TextXAlignment = Enum.TextXAlignment.Left
		statusLabel.Parent = cardItem
		
		-- 이름 변경 버튼
		local renameBtn = Instance.new("TextButton")
		renameBtn.Name = "RenameButton"
		renameBtn.Size = UDim2.new(0.24, 0, 0.7, 0)
		renameBtn.Position = UDim2.new(0.46, 0, 0.15, 0)
		renameBtn.BackgroundColor3 = Color3.fromRGB(45, 55, 75)
		renameBtn.Text = "✏️ 이름 변경"
		renameBtn.TextColor3 = Color3.fromRGB(200, 230, 255)
		renameBtn.Font = Enum.Font.GothamBold
		renameBtn.TextSize = 10
		renameBtn.Modal = true
		renameBtn.Parent = cardItem
		
		local rnCorner = Instance.new("UICorner")
		rnCorner.CornerRadius = UDim.new(0, 6)
		rnCorner.Parent = renameBtn
		
		renameBtn.MouseButton1Click:Connect(function()
			local renameTimes = (myProgress and myProgress.NPCLastRenameTimes) or {}
			local lastRename = renameTimes[role] or 0
			local now = os.time()
			local cooldownPeriod = TEST_COOLDOWN and 10 or (30 * 24 * 60 * 60)
			if now - lastRename < cooldownPeriod then
				return
			end
			local currentName = (myProgress and myProgress.NPCNames and myProgress.NPCNames[role]) or (role == "Guitar" and "한결" or role == "Drum" and "도현" or role == "Bass" and "서우" or "예준")
			OpenRenameDialog(role, currentName)
		end)
		
		-- 레슨 전수 버튼
		local upBtn = Instance.new("TextButton")
		upBtn.Name = "UpgradeButton"
		upBtn.Size = UDim2.new(0.26, 0, 0.7, 0)
		upBtn.Position = UDim2.new(0.72, 0, 0.15, 0)
		upBtn.BackgroundColor3 = Color3.fromRGB(60, 50, 90)
		upBtn.Text = "전수"
		upBtn.TextColor3 = Color3.fromRGB(220, 210, 240)
		upBtn.Font = Enum.Font.GothamBold
		upBtn.TextSize = 10
		upBtn.Modal = true
		upBtn.Parent = cardItem
		
		local upCorner = Instance.new("UICorner")
		upCorner.CornerRadius = UDim.new(0, 6)
		upCorner.Parent = upBtn
		
		upBtn.MouseButton1Click:Connect(function()
			local npcLevels = (myProgress and myProgress.NPCLevels) or {}
			local currentNPCLevel = npcLevels[role] or 1
			if currentNPCLevel >= 5 then return end
			local cost = upgradeCosts[currentNPCLevel]
			local instXpTable = (myProgress and myProgress.SpendableInstrumentXP) or {}
			local playerInstXP = instXpTable[role] or 0
			if not cost or not myProgress or playerInstXP < cost then return end
			
			LessonNPC:FireServer(role)
		end)
		
		academyNpcCards[role] = {
			card = cardItem,
			nameLabel = nameLabel,
			statusLabel = statusLabel,
			upBtn = upBtn,
			renameBtn = renameBtn
		}
	end
	
	updateAcademyUI()
	
	-- 쿨다운 실시간 카운트다운을 위한 루프 스폰
	task.spawn(function()
		while academyGui do
			task.wait(1.0)
			if academyGui then
				updateAcademyUI()
			else
				break
			end
		end
	end)
	UpdateResponsiveLayout()
end
_G.OpenRhythmAcademyUI = OpenRhythmAcademyUI

-- 아카데미 발판 Proximity 거리 감지 루프
local isNearAcademyPad = false

task.spawn(function()
	while true do
		task.wait(0.1)
		local character = player.Character
		local rootPart = character and character:FindFirstChild("HumanoidRootPart")
		
		if rootPart then
			local lobbyWorld = workspace:FindFirstChild("LobbyWorld")
			local academyBuilding = lobbyWorld and lobbyWorld:FindFirstChild("AcademyBuilding")
			local academyPad = academyBuilding and academyBuilding:FindFirstChild("AcademyPad")
			
			if academyPad then
				local distance = (rootPart.Position - academyPad.Position).Magnitude
				if distance <= 6 then
					if not isNearAcademyPad then
						isNearAcademyPad = true
						if not academyGui then
							OpenRhythmAcademyUI()
						end
					end
				else
					if isNearAcademyPad then
						isNearAcademyPad = false
						if academyGui then
							academyGui:Destroy()
							academyGui = nil
						end
					end
				end
			else
				if isNearAcademyPad then
					isNearAcademyPad = false
					if academyGui then
						academyGui:Destroy()
						academyGui = nil
					end
				end
			end
		end
	end
end)

print("[RhythmClient] Client Lobby Setup Complete. Waiting for matchmaking...")


