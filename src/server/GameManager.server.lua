local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")

local RemoteFolder = ReplicatedStorage:WaitForChild("RemoteEvents")
local StartSong = RemoteFolder:WaitForChild("StartSong")
local HitNote = RemoteFolder:WaitForChild("HitNote")
local SelectRole = RemoteFolder:WaitForChild("SelectRole")
local ToggleReady = RemoteFolder:WaitForChild("ToggleReady")
local UpdateLobbyStatus = RemoteFolder:WaitForChild("UpdateLobbyStatus")
local SyncGameStatus = RemoteFolder:WaitForChild("SyncGameStatus")
local ShowRoleSelection = RemoteFolder:WaitForChild("ShowRoleSelection")
local SelectSong = RemoteFolder:WaitForChild("SelectSong")
local SelectDifficulty = RemoteFolder:WaitForChild("SelectDifficulty")

local DataStoreService = game:GetService("DataStoreService")

-- 주간 리셋 키 계산 함수 (매주 월요일 00:00 UTC 기준)
local function getWeeklyKey()
	local secondsSinceMondayEpoch = os.time() - (3 * 24 * 60 * 60)
	local weekIndex = math.floor(secondsSinceMondayEpoch / 604800)
	local mondayTime = (weekIndex * 604800) + (3 * 24 * 60 * 60)
	local dateTable = os.date("!*t", mondayTime)
	return string.format("%d_%02d_%02d", dateTable.year, dateTable.month, dateTable.day)
end

local registerHit

local Modules = ReplicatedStorage:WaitForChild("Modules")
local SongData = require(Modules:WaitForChild("SongData"))

-- ========================================================
-- [NPC 봇 설정] 과금 및 난이도 연동용 봇 프로필 정의
-- ========================================================
local BotProfiles = {
	Basic = {
		Suffix = " 봇 (기본형)",
		PerfectProb = 60, -- PERFECT 확률 (%)
		GreatProb = 25,   -- GREAT 확률 (%)
		GoodProb = 10,    -- GOOD 확률 (%)
		MissProb = 5      -- MISS 확률 (%)
	},
	Premium = {
		Suffix = " 봇 (고급형)",
		PerfectProb = 85,
		GreatProb = 10,
		GoodProb = 5,
		MissProb = 0
	},
	God = {
		Suffix = " 봇 (마스터 VIP)",
		PerfectProb = 99,
		GreatProb = 1,
		GoodProb = 0,
		MissProb = 0
	}
}

-- [과금 연동용 설정] 비어있는 파트별 NPC 봇의 기본 등급 지정 ("Basic", "Premium", "God")
local BotLevelConfig = {
	Drum = "Basic",
	Guitar = "Basic",
	Bass = "Basic",
	Keyboard = "Basic"
}

-- [공연장별 허용 악기 구성 제한]
local VenueAllowedRoles = {
	["1PLAYER"] = { Keyboard = true },
	["2PLAYER"] = { Drum = true, Keyboard = true },
	["3PLAYER"] = { Keyboard = true, Drum = true, Bass = true },
	["4PLAYER"] = { Guitar = true, Drum = true, Bass = true, Keyboard = true }
}

-- [경험치 정산 가중치 설정]
local XP_CONFIG = {
	BaseXP = 100,
	IndividualWeight = 0.0005, -- 개인 점수 가중치
	CoopWeight = 0.0005,       -- 협동 점수 가중치
	VenueMultipliers = {
		["1PLAYER"] = 1.0,
		["2PLAYER"] = 1.2,
		["3PLAYER"] = 1.5,
		["4PLAYER"] = 2.0
	}
}

-- 로비 및 게임 상태를 공연장(venue)별로 개별 관리
local venues = {"1PLAYER", "2PLAYER", "3PLAYER", "4PLAYER"}
local lobbyStatuses = {}
local gameStatuses = {}
local countdownActives = {}
local countdownThreads = {}

for _, venue in ipairs(venues) do
	lobbyStatuses[venue] = {
		Drum = "",
		Guitar = "",
		Bass = "",
		Keyboard = "",
		Ready = {}, -- Name -> boolean
		UserSongs = {}, -- PlayerName -> SongName (e.g. "PusanDR", "DontCry", "Random")
		SelectedDifficulty = "Difficulty5" -- 공통 난이도 (Difficulty5/4/3)
	}
	
	gameStatuses[venue] = {
		Running = false,
		StartTime = 0,
		Score = 0,
		Combo = 0,
		Fever = 0, -- 0 to 100
		FeverActive = false,
		IndividualScores = {}, -- 플레이어별/봇별 누적 개인 점수
		IndividualMisses = {}, -- 플레이어별 누적 미스 개수
		IndividualTotalNotes = {}, -- 플레이어별 해당 파트의 총 노트 개수
		IndividualCombos = {}, -- 플레이어별 현재 콤보
		IndividualMaxCombos = {} -- 플레이어별 맥스 콤보
	}
	
	countdownActives[venue] = false
	countdownThreads[venue] = nil
end

_G.lobbyStatuses = lobbyStatuses
_G.gameStatuses = gameStatuses
_G.matchedPlayers = _G.matchedPlayers or {}

-- 플레이어가 속해 있는 공연장 이름 조회
local function getPlayerVenue(playerName)
	if _G.matchedPlayers and _G.matchedPlayers[playerName] then
		return _G.matchedPlayers[playerName]
	end
	for venueName, lobbyStatus in pairs(lobbyStatuses) do
		if lobbyStatus.Drum == playerName or lobbyStatus.Guitar == playerName or lobbyStatus.Bass == playerName or lobbyStatus.Keyboard == playerName then
			return venueName
		end
	end
	return nil
end

-- 특정 공연장에 매칭된 인간 플레이어 전원에게 원격 이벤트 전송
local function broadcastToVenue(venueName, remoteEvent, ...)
	if not _G.matchedPlayers then return end
	for _, p in ipairs(Players:GetPlayers()) do
		if _G.matchedPlayers[p.Name] == venueName then
			remoteEvent:FireClient(p, ...)
		end
	end
end

print("[RhythmServer] GameManager initialized.")

local possibleRoles = {"Guitar", "Drum", "Bass", "Keyboard"}
local activeVenueName = nil

-- 악기를 캐릭터 몸체에 Weld 연결해 메는 기능
local function slingInstrument(char, bodyPartName, neckPartName, themeColor, vModel, performanceGroup)
	local torsoPart = char:FindFirstChild("Torso") or char:FindFirstChild("UpperTorso")
	if not torsoPart then return end
	if not vModel then
		warn("[RhythmServer] slingInstrument failed: vModel is nil")
		return
	end
	
	local staticBody = vModel:FindFirstChild(bodyPartName)
	local staticNeck = vModel:FindFirstChild(neckPartName)
	if not staticBody or not staticNeck then
		warn("[RhythmServer] slingInstrument failed: Instrument parts not found in vModel:", bodyPartName, neckPartName)
		return
	end
	
	-- 무대 위의 정적 악기 가려줌
	staticBody.Transparency = 1
	staticNeck.Transparency = 1
	
	-- 악기 몸통 복제 및 가공
	local bodyClone = staticBody:Clone()
	bodyClone.Name = bodyPartName .. "_Cloned"
	bodyClone.Transparency = 0
	bodyClone.Anchored = false
	bodyClone.CanCollide = false
	bodyClone.Parent = performanceGroup
	
	-- 악기 넥 복제 및 가공
	local neckClone = staticNeck:Clone()
	neckClone.Name = neckPartName .. "_Cloned"
	neckClone.Transparency = 0
	neckClone.Anchored = false
	neckClone.CanCollide = false
	neckClone.Parent = performanceGroup
	
	-- 비스듬하게 아바타의 가슴/등 부근에 멜 수 있도록 좌표 연산
	bodyClone.CFrame = torsoPart.CFrame * CFrame.new(0, -0.2, -0.6) * CFrame.Angles(0, 0, math.rad(-35))
	neckClone.CFrame = bodyClone.CFrame * CFrame.new(0, 1.2, 0)
	
	-- WeldConstraint를 사용하여 캐릭터에 견고하게 부착
	local weldBody = Instance.new("WeldConstraint")
	weldBody.Part0 = torsoPart
	weldBody.Part1 = bodyClone
	weldBody.Parent = bodyClone
	
	local weldNeck = Instance.new("WeldConstraint")
	weldNeck.Part0 = bodyClone
	weldNeck.Part1 = neckClone
	weldNeck.Parent = neckClone
end

-- 봇 NPC 생성 함수
local function createBandBotNPC(role, position, facingDirection, themeColor, npcLevel, customName)
	npcLevel = npcLevel or 1
	local npc = Instance.new("Model")
	npc.Name = role .. "BotNPC"
	
	-- Torso
	local torso = Instance.new("Part")
	torso.Name = "Torso"
	torso.Size = Vector3.new(2, 2.5, 1)
	torso.Color = themeColor
	torso.Material = Enum.Material.SmoothPlastic
	torso.Anchored = true
	torso.CanCollide = false
	torso.Parent = npc
	torso.Position = position
	npc.PrimaryPart = torso
	
	-- Head
	local head = Instance.new("Part")
	head.Name = "Head"
	head.Size = Vector3.new(1.2, 1.2, 1.2)
	head.Color = Color3.fromRGB(255, 220, 180) -- 살구색 스킨톤
	head.Material = Enum.Material.SmoothPlastic
	head.Shape = Enum.PartType.Ball
	head.Anchored = true
	head.CanCollide = false
	head.Parent = npc
	head.Position = position + Vector3.new(0, 1.85, 0)
	
	-- Billboard 이름표
	local bb = Instance.new("BillboardGui")
	bb.Size = UDim2.new(0, 160, 0, 30) -- 등급 칭호 가로폭 확보
	bb.Adornee = head
	bb.AlwaysOnTop = true
	bb.StudsOffset = Vector3.new(0, 1.5, 0)
	bb.Parent = head
	
	local lbl = Instance.new("TextLabel")
	lbl.Size = UDim2.new(1, 0, 1, 0)
	lbl.BackgroundTransparency = 1
	
	local korRoles = {Guitar = "기타", Drum = "드럼", Bass = "베이스", Keyboard = "키보드"}
	local levelNames = {[1] = "루키", [2] = "인디", [3] = "메이저", [4] = "스타", [5] = "레전드"}
	local levelColors = {
		[1] = Color3.fromRGB(200, 200, 200),
		[2] = Color3.fromRGB(100, 255, 100),
		[3] = Color3.fromRGB(100, 180, 255),
		[4] = Color3.fromRGB(200, 100, 255),
		[5] = Color3.fromRGB(255, 180, 0)
	}
	
	local lvlName = levelNames[npcLevel] or "루키"
	local nameToShow = customName or (korRoles[role] .. " 봇")
	lbl.Text = "[LV" .. tostring(npcLevel) .. " " .. lvlName .. "] " .. nameToShow
	lbl.TextColor3 = levelColors[npcLevel] or themeColor
	lbl.Font = Enum.Font.GothamBold
	lbl.TextSize = 12
	lbl.Parent = bb
	
	-- CFrame 방향 조정 (관객석을 바라보도록 설정)
	torso.CFrame = CFrame.new(torso.Position, torso.Position + facingDirection)
	head.CFrame = CFrame.new(head.Position, head.Position + facingDirection)
	
	-- 가벼운 연주 바운스 애니메이션
	task.spawn(function()
		local bobSpeed = 4 + math.random() * 2
		local bobOffset = math.random() * math.pi * 2
		local baseTorsoY = torso.Position.Y
		local baseHeadY = head.Position.Y
		
		while npc.Parent ~= nil do
			local t = os.clock() * bobSpeed + bobOffset
			local dy = math.sin(t) * 0.15
			
			if torso and head then
				torso.Position = Vector3.new(torso.Position.X, baseTorsoY + dy, torso.Position.Z)
				head.Position = Vector3.new(head.Position.X, baseHeadY + dy, head.Position.Z)
			else
				break
			end
			task.wait(0.05)
		end
	end)
	
	return npc
end

local function spawnCheeringAudience(venueName, venuePos, themeColor)
	local lobbyWorld = workspace:FindFirstChild("LobbyWorld")
	local vModel = lobbyWorld and lobbyWorld:FindFirstChild(venueName .. "Building")
	local perfGroup = vModel and vModel:FindFirstChild("PerformanceGroup")
	if not perfGroup then return end
	
	local audienceFolder = Instance.new("Folder")
	audienceFolder.Name = "Audience"
	audienceFolder.Parent = perfGroup
	
	-- 관객 12~18명 소환
	local numNPCs = math.random(12, 18)
	local audienceColors = {
		Color3.fromRGB(240, 240, 240),
		Color3.fromRGB(180, 180, 190),
		Color3.fromRGB(150, 150, 160),
		Color3.fromRGB(255, 100, 100),
		Color3.fromRGB(100, 255, 100),
		Color3.fromRGB(100, 100, 255),
		Color3.fromRGB(255, 200, 50),
		themeColor
	}
	
	for i = 1, numNPCs do
		local npc = Instance.new("Model")
		npc.Name = "AudienceMember_" .. i
		
		-- 몸통
		local torso = Instance.new("Part")
		torso.Name = "Torso"
		torso.Size = Vector3.new(2, 2.5, 1)
		torso.Color = audienceColors[math.random(1, #audienceColors)]
		torso.Material = Enum.Material.SmoothPlastic
		torso.Anchored = true
		torso.CanCollide = false
		torso.Parent = npc
		
		-- 머리
		local head = Instance.new("Part")
		head.Name = "Head"
		head.Size = Vector3.new(1.2, 1.2, 1.2)
		head.Color = Color3.fromRGB(255, 220, 180)
		head.Material = Enum.Material.SmoothPlastic
		head.Shape = Enum.PartType.Ball
		head.Anchored = true
		head.CanCollide = false
		head.Parent = npc
		
		-- 관객 위치 지정 (무대 정면 관객석 구역)
		-- X: -14 ~ +14, Z: -5 ~ +13, Y: Floor Y = -2.0 (Torso center Y = -0.75)
		local relX = math.random(-140, 140) / 10
		local relZ = math.random(-50, 130) / 10
		local absPos = venuePos + Vector3.new(relX, -0.75, relZ)
		
		torso.Position = absPos
		head.Position = absPos + Vector3.new(0, 1.85, 0)
		
		npc.PrimaryPart = torso
		npc.Parent = audienceFolder
		
		-- 무대를 바라보도록 설정 (Z축 음수 방향)
		torso.CFrame = CFrame.new(torso.Position, torso.Position - Vector3.new(0, 0, 1))
		head.CFrame = CFrame.new(head.Position, head.Position - Vector3.new(0, 0, 1))
		
		-- 신나서 뛰는(점핑) 애니메이션 루프
		task.spawn(function()
			local bobOffset = math.random() * math.pi * 2
			local bobSpeed = 3.5 + math.random() * 2
			local baseTorsoY = torso.Position.Y
			local baseHeadY = head.Position.Y
			
			while npc.Parent ~= nil do
				local t = os.clock() * bobSpeed + bobOffset
				local dy = math.sin(t) * 0.35
				
				if torso and head then
					torso.Position = Vector3.new(torso.Position.X, baseTorsoY + dy, torso.Position.Z)
					head.Position = Vector3.new(head.Position.X, baseHeadY + dy, head.Position.Z)
				else
					break
				end
				task.wait(0.05)
			end
		end)
	end
end

-- 로비 데이터 직렬화 함수
local function getLobbyData(venueName)
	local lobbyStatus = lobbyStatuses[venueName]
	return {
		Drum = lobbyStatus.Drum,
		Guitar = lobbyStatus.Guitar,
		Bass = lobbyStatus.Bass,
		Keyboard = lobbyStatus.Keyboard,
		Ready = lobbyStatus.Ready,
		UserSongs = lobbyStatus.UserSongs,
		SelectedSong = "DontCry", -- 하위 호환성 유지용
		SelectedDifficulty = lobbyStatus.SelectedDifficulty
	}
end

-- 로비 상태 브로드캐스트
local function broadcastLobbyStatus(venueName)
	broadcastToVenue(venueName, UpdateLobbyStatus, getLobbyData(venueName))
end


-- 게임 종료 처리 및 청소
local function EndPerformance(venueName, failed)
	local lobbyStatus = lobbyStatuses[venueName]
	local gameStatus = gameStatuses[venueName]
	if not gameStatus.Running then return end
	gameStatus.Running = false
	
	-- 완곡 경험치(XP) 정산 및 저장 (개인/협동 합산 정밀 정산 공식 적용)
	local capacity = 0
	local allowedRoles = VenueAllowedRoles[venueName] or VenueAllowedRoles["4PLAYER"]
	for _ in pairs(allowedRoles) do
		capacity = capacity + 1
	end
	if capacity == 0 then capacity = 1 end
	
	local teamAverageScore = gameStatus.Score / capacity
	local venueMult = XP_CONFIG.VenueMultipliers[venueName] or 1.0
	
	-- 실제 참가한 유저 수 계산 (협동 보너스 배율용)
	local humanCount = 0
	for _, r in ipairs(possibleRoles) do
		local nameStr = lobbyStatus[r]
		if nameStr and nameStr ~= "" and Players:FindFirstChild(nameStr) then
			humanCount = humanCount + 1
		end
	end
	if humanCount == 0 then humanCount = 1 end
	
	print(string.format("[RhythmServer] Performance Completed. Failed: %s, Venue: %s, Total Score: %d, Capacity: %d, Team Avg: %.1f, Human Players: %d", tostring(failed), tostring(venueName), gameStatus.Score, capacity, teamAverageScore, humanCount))
	
	-- 연주 그룹 유저들 원위치 복귀 및 해제
	for _, role in ipairs(possibleRoles) do
		local pNameStr = lobbyStatus[role]
		if pNameStr and pNameStr ~= "" then
			local p = Players:FindFirstChild(pNameStr)
			if p then
				local xpEarned = 0
				if not failed then
					local indivScore = gameStatus.IndividualScores[pNameStr] or 0
					local totalNotes = gameStatus.IndividualTotalNotes[pNameStr] or 1
					local maxScore = totalNotes * 100 -- 노트당 PERFECT가 100점
					local scoreRatio = math.clamp(indivScore / maxScore, 0, 1)
					
					-- 1. 기본 완곡 XP (50 XP)
					local baseXP = 50
					
					-- 2. 개인 정확도 XP (최대 50 XP)
					local accuracyXp = 50 * scoreRatio
					
					-- 3. 맥스 콤보 보너스 (Max Combo * 0.05, 최대 20 XP)
					local maxCombo = gameStatus.IndividualMaxCombos[pNameStr] or 0
					local comboXp = math.min(maxCombo * 0.05, 20)
					
					local rawXp = baseXP + accuracyXp + comboXp
					
					-- 4. 악기 난이도 배율 (1.0 + Rating * 0.1)
					local rating = (SongData.InstrumentRatings and SongData.InstrumentRatings[role]) or 4
					local diffMult = 1.0 + (rating * 0.1)
					
					-- 5. 협동 보너스 배율 (1.0 + (humanCount - 1) * 0.1)
					local coopMult = 1.0 + (humanCount - 1) * 0.1
					
					-- 최종 정산 (반올림)
					xpEarned = math.floor(rawXp * diffMult * coopMult * venueMult + 0.5)
				end
				
				print(string.format("[RhythmServer] Awarding %d XP to %s (Failed: %s, Earned: %d XP)", xpEarned, pNameStr, tostring(failed), xpEarned))
				
				-- 경험치 지급 (해당 악기 전용 경험치 풀에 지급)
				if xpEarned > 0 and _G.ProgressManager then
					if _G.ProgressManager.AddInstrumentXP then
						_G.ProgressManager.AddInstrumentXP(p, role, xpEarned)
					elseif _G.ProgressManager.AddXP then
						_G.ProgressManager.AddXP(p, xpEarned)
					end
				end
				
				-- 주간 유저 랭킹 데이터스토어에 XP 누적 업데이트
				if xpEarned > 0 then
					task.spawn(function()
						local s, err = pcall(function()
							local weeklyKey = getWeeklyKey()
							local weeklyStore = DataStoreService:GetOrderedDataStore("WeeklyXPLeaderboard_" .. weeklyKey)
							local currentXP = weeklyStore:GetAsync(pNameStr) or 0
							weeklyStore:SetAsync(pNameStr, currentXP + xpEarned)
							print(string.format("[RhythmLeaderboard] Updated %s Weekly XP by +%d (Total: %d)", pNameStr, xpEarned, currentXP + xpEarned))
						end)
						if not s then
							warn("[RhythmLeaderboard] Failed to update weekly leaderboard XP:", err)
						end
					end)
				end
				
				-- 락 해제
				if _G.matchedPlayers then
					_G.matchedPlayers[pNameStr] = nil
				end
				
				local char = p.Character
				local hrp = char and char:FindFirstChild("HumanoidRootPart")
				if hrp then
					hrp.Anchored = false
					-- 8번출구 스폰 위치로 텔레포트
					char:MoveTo(Vector3.new(0, -4.5, 70.5))
				end
				
				-- 클라이언트 UI 정리 지시 (실패 여부도 함께 넘김, 서버 에러 메시지 포함 가능)
				ShowRoleSelection:FireClient(p, false, _G.LastServerError or failed)
			end
		end
	end
	
	-- 공연장 내의 정적 악기 가시성 원복
	local lobbyWorld = workspace:FindFirstChild("LobbyWorld")
	local vModel = lobbyWorld and lobbyWorld:FindFirstChild(venueName .. "Building")
	if vModel then
		local instruments = {
			"_GuitarBody", "_GuitarNeck",
			"_BassBody", "_BassNeck"
		}
		for _, suffix in ipairs(instruments) do
			local part = vModel:FindFirstChild(venueName .. suffix)
			if part then
				part.Transparency = 0
			end
		end
	end
	
	-- 공연 그룹 소멸 (관객, 봇, 드럼 의자 등 청소)
	if vModel then
		local pg = vModel:FindFirstChild("PerformanceGroup")
		if pg then
			pg:Destroy()
		end
	end
	
	-- 로비 상태 리셋
	lobbyStatus.Drum = ""
	lobbyStatus.Guitar = ""
	lobbyStatus.Bass = ""
	lobbyStatus.Keyboard = ""
	lobbyStatus.Ready = {}
	lobbyStatus.UserSongs = {}
	
	_G.LastServerError = nil -- 에러 메세지 캐시 비우기
	broadcastLobbyStatus(venueName)
	print("[RhythmServer] Performance finished. Cleaned up and players returned to lobby for venue:", venueName)
end

-- 방장(호스트) 플레이어의 특정 악기 NPC 레벨 조회
local function getHostNPCLevel(venueName, role)
	local lobbyStatus = lobbyStatuses[venueName]
	for _, r in ipairs({"Guitar", "Drum", "Bass", "Keyboard"}) do
		local pName = lobbyStatus[r]
		if pName ~= "" and _G.matchedPlayers and _G.matchedPlayers[pName] then
			if _G.ProgressManager and _G.ProgressManager.GetNPCLevelByPlayerName then
				return _G.ProgressManager.GetNPCLevelByPlayerName(pName, role)
			end
		end
	end
	return 1
end

-- 방장(호스트) 플레이어의 특정 악기 NPC 커스텀 이름 조회
local function getHostNPCName(venueName, role)
	local lobbyStatus = lobbyStatuses[venueName]
	for _, r in ipairs({"Guitar", "Drum", "Bass", "Keyboard"}) do
		local pName = lobbyStatus[r]
		if pName ~= "" and _G.matchedPlayers and _G.matchedPlayers[pName] then
			if _G.ProgressManager and _G.ProgressManager.GetNPCNameByPlayerName then
				return _G.ProgressManager.GetNPCNameByPlayerName(pName, role)
			end
		end
	end
	local defaults = {Guitar = "한결", Drum = "도현", Bass = "서우", Keyboard = "예준"}
	return defaults[role] or "봇"
end

-- NPC 등급별 연주 판단 프로필 매핑
local function getNPCBotProfile(npcLevel)
	if npcLevel == 5 then
		return { -- 레전드 (God)
			Suffix = " (레전드)",
			PerfectProb = 98,
			GreatProb = 2,
			GoodProb = 0,
			MissProb = 0
		}
	elseif npcLevel == 4 then
		return { -- 스타
			Suffix = " (스타)",
			PerfectProb = 90,
			GreatProb = 8,
			GoodProb = 2,
			MissProb = 0
		}
	elseif npcLevel == 3 then
		return { -- 메이저
			Suffix = " (메이저)",
			PerfectProb = 80,
			GreatProb = 15,
			GoodProb = 5,
			MissProb = 0
		}
	elseif npcLevel == 2 then
		return { -- 인디
			Suffix = " (인디)",
			PerfectProb = 70,
			GreatProb = 20,
			GoodProb = 8,
			MissProb = 2
		}
	else
		return { -- 루키 (Basic)
			Suffix = " (루키)",
			PerfectProb = 60,
			GreatProb = 25,
			GoodProb = 10,
			MissProb = 5
		}
	end
end

-- 게임 시작 프로세스
local function StartGame(venueName)
	local lobbyStatus = lobbyStatuses[venueName]
	local gameStatus = gameStatuses[venueName]
	if gameStatus.Running then return end
	
	local success, err = xpcall(function()
		gameStatus.Running = true
		gameStatus.Score = 0
		gameStatus.Combo = 0
		gameStatus.Fever = 0
		gameStatus.FeverActive = false
		gameStatus.IndividualScores = {}
		gameStatus.IndividualMisses = {}
		gameStatus.IndividualTotalNotes = {}
		gameStatus.IndividualCombos = {}
		gameStatus.IndividualMaxCombos = {}
		
		-- 서버 시간 기준으로 8초 뒤에 음악 시작 (룰렛 연출 3초 + 카운트다운 3초 + 준비 2초)
		local gameStartTime = workspace:GetServerTimeNow() + 8
		gameStatus.StartTime = gameStartTime
		
		-- 어떤 공연장(venue)에서 게임이 시작되는지 감지
		local activeVenue = venueName
		
		-- 해당 공연장(venue)의 허용 역할 리스트
		local allowedRoles = VenueAllowedRoles[activeVenue] or VenueAllowedRoles["4PLAYER"]
		
		-- 활성화된 역할 정보 수집 (허용된 역할만 수집, 빈 파트는 봇 이름으로 매핑)
		local activeRoles = {}
		local korRoleNames = {Guitar = "기타", Drum = "드럼", Bass = "베이스", Keyboard = "키보드"}
		for _, role in ipairs(possibleRoles) do
			if allowedRoles[role] then
				local pName = lobbyStatus[role]
				if pName ~= "" then
					activeRoles[pName] = role
				else
					local npcLevel = getHostNPCLevel(activeVenue, role)
					local customName = getHostNPCName(activeVenue, role)
					local levelNames = {[1] = "루키", [2] = "인디", [3] = "메이저", [4] = "스타", [5] = "레전드"}
					local lvlName = levelNames[npcLevel] or "루키"
					local botName = "[LV" .. tostring(npcLevel) .. " " .. lvlName .. "] " .. customName
					activeRoles[botName] = role
				end
			end
		end
		
		-- 개별 플레이어가 선택한 곡 모으기 (룰렛 추첨 풀 생성)
		local choices = {}
		for _, role in ipairs(possibleRoles) do
			local pName = lobbyStatus[role]
			if pName ~= "" and not pName:find("^%[LV") then
				local chosen = lobbyStatus.UserSongs[pName] or "DontCry"
				if chosen == "Random" then
					local playable = {"DontCry", "FunUpbeat"}
					table.insert(choices, playable[math.random(1, #playable)])
				else
					table.insert(choices, chosen)
				end
			end
		end
		
		-- 매칭된 사람이 없는 디버그용 예외 처리
		if #choices == 0 then
			choices = {"DontCry"}
		end
		
		-- 룰렛에서 최종 한 곡 추첨
		local selectedSong = choices[math.random(1, #choices)]
		print("[RhythmServer] Song Roulette Spin! Final song selected:", selectedSong, "from choices:", table.concat(choices, ", "))
		SongData:SetSelectedSong(selectedSong)
		
		-- 주간 인기 곡 플레이 횟수 누적 업데이트
		task.spawn(function()
			local s, err = pcall(function()
				local weeklyKey = getWeeklyKey()
				local songStore = DataStoreService:GetOrderedDataStore("WeeklySongPlays_" .. weeklyKey)
				local currentPlays = songStore:GetAsync(selectedSong) or 0
				songStore:SetAsync(selectedSong, currentPlays + 1)
				print(string.format("[RhythmLeaderboard] Incremented Weekly Plays for %s (Total: %d)", selectedSong, currentPlays + 1))
			end)
			if not s then
				warn("[RhythmLeaderboard] Failed to update weekly song play count:", err)
			end
		end)

		-- 선택된 난이도를 활성 SongData 모듈에 적용
		local activeSongData = SongData.Songs[selectedSong]
		if activeSongData then
			activeSongData.SelectedDifficulty = lobbyStatus.SelectedDifficulty or "Difficulty5"
			print("[RhythmServer] Difficulty set to:", activeSongData.SelectedDifficulty)
		end

		broadcastToVenue(activeVenue, StartSong, gameStartTime, activeRoles, activeVenue, selectedSong, choices)
		
		-- 초기 게임 상태 동기화
		broadcastToVenue(activeVenue, SyncGameStatus, gameStatus.Score, gameStatus.Combo, gameStatus.Fever, gameStatus.FeverActive, gameStatus.IndividualScores, gameStatus.IndividualCombos)
		print("[RhythmServer] Game starting at:", gameStartTime, "in venue:", activeVenue)
		
		-- 공연장 내 무대 위에 관객 및 봇 스폰
		local venuePositions = {
			["4PLAYER"] = Vector3.new(0, 8.0, -45)
		}
		local venuePos = venuePositions[activeVenue] or Vector3.new(0, 8.0, 0)
		local lobbyWorld = workspace:FindFirstChild("LobbyWorld") or workspace:WaitForChild("LobbyWorld", 5)
		local vModel = lobbyWorld and lobbyWorld:FindFirstChild(activeVenue .. "Building")
		local performanceGroup = nil
		if vModel then
			performanceGroup = Instance.new("Model")
			performanceGroup.Name = "PerformanceGroup"
			performanceGroup.Parent = vModel
		end
		
		-- 드럼 전용 Seat 및 시각적 드럼 스툴 생성 (무대 위)
		local drumSeat = nil
		if performanceGroup then
			-- 스툴 다리 기둥 (높이를 6.6으로 높여 드럼 세트 위로 완전히 노출 및 앉은 자세 최적화)
			local stoolLeg = Instance.new("Part")
			stoolLeg.Name = "StoolLeg"
			stoolLeg.Size = Vector3.new(0.4, 6.6, 0.4)
			stoolLeg.Color = Color3.fromRGB(50, 50, 50)
			stoolLeg.Material = Enum.Material.Metal
			stoolLeg.Anchored = true
			stoolLeg.CanCollide = false
			stoolLeg.CFrame = CFrame.new(venuePos + Vector3.new(0, -1.7, -18.0))
			stoolLeg.Parent = performanceGroup
			
			-- 스툴 시트 패드
			local stoolPad = Instance.new("Part")
			stoolPad.Name = "StoolPad"
			stoolPad.Size = Vector3.new(1.6, 0.3, 1.6)
			stoolPad.Color = Color3.fromRGB(20, 20, 20)
			stoolPad.Material = Enum.Material.SmoothPlastic
			stoolPad.Anchored = true
			stoolPad.CanCollide = false
			stoolPad.CFrame = CFrame.new(venuePos + Vector3.new(0, 1.75, -18.0))
			stoolPad.Parent = performanceGroup
			
			-- 실제 로블록스 Seat 인스턴스 (물리 간섭 최소화를 위해 CanCollide = false)
			drumSeat = Instance.new("Seat")
			drumSeat.Name = "DrumSeat"
			drumSeat.Size = Vector3.new(1.6, 0.2, 1.6)
			drumSeat.Transparency = 1 -- 보이지 않는 기능적 시트
			drumSeat.CanCollide = false
			drumSeat.CFrame = CFrame.new(venuePos + Vector3.new(0, 2.0, -18.0), venuePos + Vector3.new(0, 2.0, -17.0)) -- Z축 정방향을 보도록 회전 설정
			drumSeat.Parent = performanceGroup
		end
		
		-- 관객 소환
		if performanceGroup then
			spawnCheeringAudience(activeVenue, venuePos, Color3.fromRGB(0, 230, 255))
		end
		
		local themeColors = {
			Guitar = Color3.fromRGB(0, 230, 255),
			Drum = Color3.fromRGB(255, 60, 80),
			Bass = Color3.fromRGB(150, 50, 255),
			Keyboard = Color3.fromRGB(255, 180, 0)
		}
		
		local rolePositions = {
			Drum = venuePos + Vector3.new(0, -5.0, -18.0),
			Guitar = venuePos + Vector3.new(4, -5.0, -10.5),
			Bass = venuePos + Vector3.new(12, -5.0, -10.5),
			Keyboard = venuePos + Vector3.new(-9, -5.0, -14.5)
		}
		
		local korRoleNames = {Guitar = "기타", Drum = "드럼", Bass = "베이스", Keyboard = "키보드"}
		
		for _, role in ipairs(possibleRoles) do
			-- 해당 공연장(venue)에서 허용하지 않는 역할은 완전히 스킵
			if not allowedRoles[role] then
				continue
			end
			
			local pName = lobbyStatus[role]
			local targetPos = rolePositions[role]
			local facingDir = Vector3.new(0, 0, 1) -- 관객석(Z축 정방향)을 바라봄
			
			if pName and type(pName) == "string" and pName ~= "" then
				print(string.format("[RhythmServer] Teleport thread STARTED for player '%s', role: '%s'", pName, role))
				-- 플레이어의 경우 무대 위로 이동 (비동기 처리를 통해 로딩 렉 병목 방지)
				task.spawn(function()
					local p = Players:FindFirstChild(pName)
					if p then
						-- 노트수 기록 및 미스카운트 초기화
						local activeSong = SongData.Songs[selectedSong]
						local rawNotes = activeSong and activeSong:GetActiveNotes(role) or {}
						local totalNotes = rawNotes and #rawNotes or 1
						gameStatus.IndividualTotalNotes[pName] = totalNotes
						gameStatus.IndividualMisses[pName] = 0
						
						-- 모바일 렉을 감안하여 캐릭터 및 HumanoidRootPart가 완전히 로드될 때까지 안전 대기
						local char = p.Character or p.CharacterAdded:Wait()
						local hrp = char:WaitForChild("HumanoidRootPart", 5)
						local humanoid = char:WaitForChild("Humanoid", 5)
						
						if hrp and humanoid then
							print(string.format("[RhythmServer] Player '%s' HRP found! Applying CFrame teleport...", pName))
							if role == "Drum" and drumSeat then
								hrp.Anchored = false
								hrp.CFrame = drumSeat.CFrame + Vector3.new(0, 1.5, 0)
								task.wait(0.1)
								drumSeat:Sit(humanoid)
								print(string.format("[RhythmServer] Drummer '%s' seated on drumSeat.", pName))
								
								-- 드럼 연주자만 앉은 후 앵커 적용
								task.spawn(function()
									task.wait(0.3)
									if hrp then
										hrp.Anchored = true
										print(string.format("[RhythmServer] Drummer '%s' Anchored.", pName))
									end
								end)
							else
								-- 서 있는 악기 세션 정렬 (물리 낙사 방지를 위해 앵커를 유지한 채 CFrame만 안전하게 설정)
								hrp.CFrame = CFrame.new(targetPos + Vector3.new(0, 3.0, 0), targetPos + Vector3.new(0, 3.0, 0) + facingDir)
								hrp.Anchored = true
								print(string.format("[RhythmServer] Standing player '%s' CFrame set and Anchored at targetPos.", pName))
								
								-- 기타나 베이스는 무대 위 정적 악기를 숨기고 등 뒤에 슬링 웰딩
								if role == "Guitar" then
									slingInstrument(char, activeVenue .. "_GuitarBody", activeVenue .. "_GuitarNeck", themeColors.Guitar, vModel, performanceGroup)
									print(string.format("[RhythmServer] Guitar slung on player '%s'.", pName))
								elseif role == "Bass" then
									slingInstrument(char, activeVenue .. "_BassBody", activeVenue .. "_BassNeck", themeColors.Bass, vModel, performanceGroup)
									print(string.format("[RhythmServer] Bass slung on player '%s'.", pName))
								end
							end
						else
							warn("[RhythmServer] Failed to teleport player " .. pName .. " (HumanoidRootPart/Humanoid loading timeout)")
						end
					else
						warn("[RhythmServer] Teleport failed: Player object not found for name: " .. tostring(pName))
					end
				end)
			else
				-- 비어있는 역할은 NPC 봇 스폰
				local npcLevel = getHostNPCLevel(activeVenue, role)
				local customName = getHostNPCName(activeVenue, role)
				if performanceGroup then
					local botNPC = createBandBotNPC(role, targetPos + Vector3.new(0, 1.25, 0), facingDir, themeColors[role], npcLevel, customName)
					botNPC.Parent = performanceGroup
					
					-- 봇이 드럼인 경우 의자 높이에 맞춤
					if role == "Drum" and drumSeat then
						botNPC:SetPrimaryPartCFrame(CFrame.new(targetPos + Vector3.new(0, 8.1, 0), targetPos + Vector3.new(0, 8.1, 0) + facingDir))
					elseif role == "Guitar" then
						slingInstrument(botNPC, activeVenue .. "_GuitarBody", activeVenue .. "_GuitarNeck", themeColors.Guitar, vModel, performanceGroup)
					elseif role == "Bass" then
						slingInstrument(botNPC, activeVenue .. "_BassBody", activeVenue .. "_BassNeck", themeColors.Bass, vModel, performanceGroup)
					end
				end
				
				-- 봇 오토플레이 스레드 가동
				local profile = getNPCBotProfile(npcLevel)
				local levelNames = {[1] = "루키", [2] = "인디", [3] = "메이저", [4] = "스타", [5] = "레전드"}
				local lvlName = levelNames[npcLevel] or "루키"
				local botName = "[LV" .. tostring(npcLevel) .. " " .. lvlName .. "] " .. customName
				
				print("[RhythmServer] Spawning NPC Bot for unoccupied role:", role, "Level (Cost Profile):", lvlName, "Name:", customName)
				
				task.spawn(function()
					local activeSong = SongData.Songs[selectedSong]
					local rawNotes = activeSong and activeSong:GetActiveNotes(role) or {}
					if not rawNotes or #rawNotes == 0 then
						warn("[RhythmServer] No notes found for role:", role)
						return
					end
					
					for _, note in ipairs(rawNotes) do
						if not gameStatus.Running then break end
						
						local targetTime = gameStartTime + note.time
						while workspace:GetServerTimeNow() < targetTime do
							task.wait(0.05)
							if not gameStatus.Running then break end
						end
						
						if not gameStatus.Running then break end
						
						local roll = math.random(1, 100)
						local currentSum = 0
						local judgment = "MISS"
						
						currentSum = currentSum + profile.PerfectProb
						if roll <= currentSum then
							judgment = "PERFECT"
						else
							currentSum = currentSum + profile.GreatProb
							if roll <= currentSum then
								judgment = "GREAT"
							else
								currentSum = currentSum + profile.GoodProb
								if roll <= currentSum then
									judgment = "GOOD"
								end
							end
						end
						
						registerHit(activeVenue, botName, judgment)
					end
					print("[RhythmServer] NPC Bot for role", role, "finished playing.")
				end)
			end
		end
		
		-- 게임 종료 스케줄러 (곡이 끝난 후 초기화)
		task.spawn(function()
			local maxNoteTime = 0
			for _, role in ipairs(possibleRoles) do
				local activeSong = SongData.Songs[selectedSong]
				local rawNotes = activeSong and activeSong:GetActiveNotes(role) or {}
				if rawNotes then
					for _, note in ipairs(rawNotes) do
						if note.time and note.time > maxNoteTime then
							maxNoteTime = note.time
						end
					end
				end
			end
			
			-- 8초의 게임 시작 전 카운트다운 + 곡의 가장 마지막 노트 시간 + 5초 여운을 합산하여 동적 대기
			local waitDuration = math.max(95, maxNoteTime + 13)
			print(string.format("[RhythmServer] Dynamically calculated song duration. Max note time: %.2f seconds. Waiting for: %.2f seconds.", maxNoteTime, waitDuration))
			
			task.wait(waitDuration)
			if gameStatus.Running then
				EndPerformance(activeVenue)
			end
		end)
	end, function(e)
		return tostring(e) .. "\n" .. debug.traceback()
	end)
	
	if not success then
		warn("[RhythmServer] CRITICAL ERROR IN StartGame:\n", err)
		-- 에러 내용을 클라이언트에 노출하며 게임 종료
		task.spawn(function()
			_G.LastServerError = err
			EndPerformance(venueName, true) -- failed = true
		end)
	end
end

-- 게임 시작 조건 체크 및 카운트다운
local function checkStartConditions(venueName)
	local lobbyStatus = lobbyStatuses[venueName]
	local gameStatus = gameStatuses[venueName]
	-- 최소 1명 이상이 파트를 골라야 함
	local hasAnyPlayer = (lobbyStatus.Drum ~= "" or lobbyStatus.Guitar ~= "" or lobbyStatus.Bass ~= "" or lobbyStatus.Keyboard ~= "")
	if not hasAnyPlayer then
		if countdownActives[venueName] then
			countdownActives[venueName] = false
			if countdownThreads[venueName] then task.cancel(countdownThreads[venueName]) end
			print("[RhythmServer] Starting cancelled for " .. venueName .. ": No players selected roles.")
		end
		return
	end
	
	-- 파트를 선택한 모든 플레이어가 준비 완료했는지 확인
	local allReady = true
	local activeCount = 0
	
	local rolesList = {lobbyStatus.Drum, lobbyStatus.Guitar, lobbyStatus.Bass, lobbyStatus.Keyboard}
	for _, name in ipairs(rolesList) do
		if name ~= "" then
			activeCount = activeCount + 1
			if not lobbyStatus.Ready[name] then
				allReady = false
			end
		end
	end
	
	if allReady and activeCount > 0 then
		if not countdownActives[venueName] then
			countdownActives[venueName] = true
			print("[RhythmServer] Starting countdown for " .. venueName .. "...")
			countdownThreads[venueName] = task.spawn(function()
				task.wait(2) -- 대기 시간 후 게임 자동 시작
				if countdownActives[venueName] then
					countdownActives[venueName] = false
					StartGame(venueName)
				end
			end)
		end
	else
		if countdownActives[venueName] then
			countdownActives[venueName] = false
			if countdownThreads[venueName] then task.cancel(countdownThreads[venueName]) end
			print("[RhythmServer] Starting cancelled for " .. venueName .. ": Not all active players are ready.")
		end
	end
end

local function isPlayerInMatch(playerName)
	local venueName = getPlayerVenue(playerName)
	if not venueName then return false end
	local gameStatus = gameStatuses[venueName]
	return gameStatus.Running
end

local function setupCharacterRespawnHandling(player)
	local function onCharacterAdded(character)
		local humanoid = character:WaitForChild("Humanoid", 10)
		if humanoid then
			humanoid.Died:Connect(function()
				local venueName = getPlayerVenue(player.Name)
				if venueName then
					local gameStatus = gameStatuses[venueName]
					if gameStatus.Running then
						print(string.format("[RhythmServer] Player %s died/reset during match. Ending performance in venue %s.", player.Name, venueName))
						EndPerformance(venueName, true) -- failed = true
					end
				end
			end)
		end
	end
	
	player.CharacterAdded:Connect(onCharacterAdded)
	if player.Character then
		task.spawn(onCharacterAdded, player.Character)
	end
end

for _, player in ipairs(Players:GetPlayers()) do
	setupCharacterRespawnHandling(player)
end

------------------------------------------------
-- 플레이어 접속 및 해제 처리
------------------------------------------------
Players.PlayerAdded:Connect(function(player)
	setupCharacterRespawnHandling(player)
	print("[RhythmServer] Player joined lobby:", player.Name)
end)

Players.PlayerRemoving:Connect(function(player)
	-- 플레이어 퇴장 시 역할 반납
	local name = player.Name
	local venueName = getPlayerVenue(name)
	if venueName then
		local lobbyStatus = lobbyStatuses[venueName]
		local gameStatus = gameStatuses[venueName]
		
		if lobbyStatus.Drum == name then lobbyStatus.Drum = "" end
		if lobbyStatus.Guitar == name then lobbyStatus.Guitar = "" end
		if lobbyStatus.Bass == name then lobbyStatus.Bass = "" end
		if lobbyStatus.Keyboard == name then lobbyStatus.Keyboard = "" end
		lobbyStatus.Ready[name] = nil
		lobbyStatus.UserSongs[name] = nil
		
		if _G.matchedPlayers then
			_G.matchedPlayers[name] = nil
		end
		
		broadcastLobbyStatus(venueName)
		checkStartConditions(venueName)
		print("[RhythmServer] Player left lobby:", name, "for venue", venueName)
		
		-- 게임 도중 나가고 남은 인원이 없으면 게임 종료
		if gameStatus.Running then
			local hasAnyLeft = false
			for _, p in ipairs(Players:GetPlayers()) do
				if p.Name == lobbyStatus.Drum or p.Name == lobbyStatus.Guitar or p.Name == lobbyStatus.Bass or p.Name == lobbyStatus.Keyboard then
					hasAnyLeft = true
					break
				end
			end
			if not hasAnyLeft then
				EndPerformance(venueName)
				print("[RhythmServer] All active players left. Game reset and cleaned up for venue:", venueName)
			end
		end
	end
end)

------------------------------------------------
-- 역할 선택 처리
------------------------------------------------
SelectRole.OnServerEvent:Connect(function(player, role)
	local name = player.Name
	local venueName = getPlayerVenue(name)
	if not venueName then return end
	local lobbyStatus = lobbyStatuses[venueName]
	local gameStatus = gameStatuses[venueName]
	
	if gameStatus.Running then return end
	
	-- 1. 기존에 맡고 있던 역할 해제
	if lobbyStatus.Drum == name then lobbyStatus.Drum = "" end
	if lobbyStatus.Guitar == name then lobbyStatus.Guitar = "" end
	if lobbyStatus.Bass == name then lobbyStatus.Bass = "" end
	if lobbyStatus.Keyboard == name then lobbyStatus.Keyboard = "" end
	
	-- 2. 새 역할 배정 또는 매칭 그룹 나가기 또는 선택 취소 처리
	if role == "Leave" then
		lobbyStatus.Ready[name] = nil
		lobbyStatus.UserSongs[name] = nil
		
		-- 플레이어가 속해 있던 공연장 이름 조회 후 matchedPlayers에서 제거
		local venueName = nil
		if _G.matchedPlayers then
			venueName = _G.matchedPlayers[name]
			_G.matchedPlayers[name] = nil
		end
		
		print("[RhythmServer] Player", name, "clicked Leave. Teleporting to venue:", tostring(venueName))
		
		-- 아바타 해제 (Unanchor) 및 공연장 문 앞으로 텔레포트 (발판 위에서 즉각 떼어놓음으로써 무한 루프 감지 방지)
		local char = player.Character
		local hrp = char and char:FindFirstChild("HumanoidRootPart")
		if hrp then
			hrp.Anchored = false
			
			-- 각 공연장별 문 앞 위치 매핑 (Y=2, Z = center.Z + 24)
			local venuePositions = {
				["4PLAYER"] = Vector3.new(0, 2.0, -21)
			}
			
			local teleportPos = (type(venueName) == "string" and venuePositions[venueName]) or Vector3.new(0, -13.5, 92)
			char:MoveTo(teleportPos)
			print("[RhythmServer] Player", name, "teleported to position:", tostring(teleportPos))
		end
		
		-- 클라이언트 UI 닫기 지시 (ShowRoleSelection에 false 전송)
		ShowRoleSelection:FireClient(player, false)
		print("[RhythmServer]", name, "left the matchmaking group.")
	elseif role == "Cancel" then
		lobbyStatus.Ready[name] = nil
		print("[RhythmServer]", name, "canceled their selection.")
	else
		-- 공연장별 허용 악기 롤 검증
		local venueName = _G.matchedPlayers and _G.matchedPlayers[name]
		if venueName then
			local allowed = VenueAllowedRoles[venueName] or VenueAllowedRoles["4PLAYER"]
			if not allowed[role] then
				warn("[RhythmServer] Player", name, "attempted to select invalid role", role, "for venue", venueName)
				return
			end
		end

		if role == "Drum" and lobbyStatus.Drum == "" then
			lobbyStatus.Drum = name
		elseif role == "Guitar" and lobbyStatus.Guitar == "" then
			lobbyStatus.Guitar = name
		elseif role == "Bass" and lobbyStatus.Bass == "" then
			lobbyStatus.Bass = name
		elseif role == "Keyboard" and lobbyStatus.Keyboard == "" then
			lobbyStatus.Keyboard = name
		end
	end
	
	broadcastLobbyStatus(venueName)
	checkStartConditions(venueName)
	print("[RhythmServer]", name, "role processing complete for role:", role, "for venue", venueName)
end)

------------------------------------------------
-- 준비 상태 토글 처리
------------------------------------------------
ToggleReady.OnServerEvent:Connect(function(player)
	local name = player.Name
	local venueName = getPlayerVenue(name)
	if not venueName then return end
	local lobbyStatus = lobbyStatuses[venueName]
	local gameStatus = gameStatuses[venueName]
	
	if gameStatus.Running then return end
	
	-- 파트를 선택한 플레이어만 준비 완료 가능
	local hasRole = (lobbyStatus.Drum == name or lobbyStatus.Guitar == name or lobbyStatus.Bass == name or lobbyStatus.Keyboard == name)
	if not hasRole then return end
	
	lobbyStatus.Ready[name] = not (lobbyStatus.Ready[name] or false)
	
	broadcastLobbyStatus(venueName)
	checkStartConditions(venueName)
	print("[RhythmServer]", name, "toggled ready:", lobbyStatus.Ready[name], "for venue", venueName)
end)

------------------------------------------------
-- 판정 및 실시간 점수/피버 동기화 처리
------------------------------------------------
function registerHit(venueName, playerName, judgment)
	local gameStatus = gameStatuses[venueName]
	if not gameStatus.Running then return end
	
	-- 점수 판정 가중치
	local pts = 0
	local comboInc = true
	local feverInc = 0
	
	if judgment == "PERFECT" then
		pts = 100
		feverInc = 1.5
	elseif judgment == "GREAT" then
		pts = 70
		feverInc = 1.0
	elseif judgment == "GOOD" then
		pts = 40
		feverInc = 0.5
	elseif judgment == "MISS" then
		pts = 0
		comboInc = false
		feverInc = -5.0
		
		-- 봇이 아닌 실제 플레이어의 MISS 횟수 누적 및 50% 임계값 검증
		local isBot = playerName:find("[LV", 1, true) ~= nil
		if not isBot and gameStatus.IndividualMisses[playerName] then
			local elapsed = workspace:GetServerTimeNow() - gameStatus.StartTime
			local totalNotes = gameStatus.IndividualTotalNotes[playerName] or 0
			
			-- 게임 시작 후 10초 동안의 유예 기간 적용 및 totalNotes가 0보다 클 때만 판정 작동
			if elapsed >= 10 and totalNotes > 0 then
				gameStatus.IndividualMisses[playerName] = gameStatus.IndividualMisses[playerName] + 1
				local currentMisses = gameStatus.IndividualMisses[playerName]
				
				-- MISS가 전체 노트의 절반 이상(>= 50%)일 때 즉시 DROP(실패) 처리
				if currentMisses >= math.ceil(totalNotes / 2) then
					print(string.format("[RhythmServer] Player %s exceeded 50%% Misses (%d/%d). Triggering DROP!", playerName, currentMisses, totalNotes))
					
					-- 모든 클라이언트에 DROP 알림 전송 및 게임 종료
					task.spawn(function()
						EndPerformance(venueName, true) -- failed = true
					end)
					return
				end
			else
				print(string.format("[RhythmServer] Miss ignored (Grace Period or invalid notes). Player: %s, Elapsed: %.2fs, TotalNotes: %d", playerName, elapsed, totalNotes))
			end
		end
	end
	
	-- 피버 모드일 경우 점수 2배 가산
	if gameStatus.FeverActive then
		pts = pts * 2
	end
	
	-- 콤보 계산
	if comboInc then
		gameStatus.Combo = gameStatus.Combo + 1
		
		-- 개인 콤보 및 맥스 콤보 계산
		gameStatus.IndividualCombos[playerName] = (gameStatus.IndividualCombos[playerName] or 0) + 1
		local currentMax = gameStatus.IndividualMaxCombos[playerName] or 0
		if gameStatus.IndividualCombos[playerName] > currentMax then
			gameStatus.IndividualMaxCombos[playerName] = gameStatus.IndividualCombos[playerName]
		end
	else
		gameStatus.Combo = 0
		
		-- 개인 콤보 리셋
		gameStatus.IndividualCombos[playerName] = 0
	end
	
	-- 점수 누적
	gameStatus.Score = gameStatus.Score + pts
	if gameStatus.IndividualScores then
		gameStatus.IndividualScores[playerName] = (gameStatus.IndividualScores[playerName] or 0) + pts
	end
	
	-- 피버 게이지 계산
	if not gameStatus.FeverActive then
		gameStatus.Fever = math.clamp(gameStatus.Fever + feverInc, 0, 100)
		
		-- 피버 100% 도달 시 피버 타임 발동
		if gameStatus.Fever >= 100 then
			gameStatus.FeverActive = true
			print("[RhythmServer] FEVER MODE ACTIVE!")
			
			-- 10초 뒤 피버 모드 종료 처리
			task.spawn(function()
				task.wait(10)
				if gameStatus.Running then
					gameStatus.FeverActive = false
					gameStatus.Fever = 0
					broadcastToVenue(venueName, SyncGameStatus, gameStatus.Score, gameStatus.Combo, gameStatus.Fever, gameStatus.FeverActive, gameStatus.IndividualScores, gameStatus.IndividualCombos)
					print("[RhythmServer] FEVER MODE ENDED.")
				end
			end)
		end
	end
	
	-- 모든 플레이어에게 점수 상황 및 연주자 판정 브로드캐스트
	broadcastToVenue(venueName, SyncGameStatus, gameStatus.Score, gameStatus.Combo, gameStatus.Fever, gameStatus.FeverActive, gameStatus.IndividualScores, gameStatus.IndividualCombos)
	broadcastToVenue(venueName, HitNote, playerName, judgment)
end

HitNote.OnServerEvent:Connect(function(player, judgment)
	local venueName = getPlayerVenue(player.Name)
	if venueName then
		registerHit(venueName, player.Name, judgment)
	end
end)

SelectSong.OnServerEvent:Connect(function(player, nextSong)
	local venueName = getPlayerVenue(player.Name)
	if not venueName then return end
	local lobbyStatus = lobbyStatuses[venueName]
	local gameStatus = gameStatuses[venueName]
	
	if gameStatus.Running then return end
	if nextSong == "DontCry" or nextSong == "FunUpbeat" or nextSong == "Random" then
		lobbyStatus.UserSongs[player.Name] = nextSong
		broadcastLobbyStatus(venueName)
		print("[RhythmServer] Player", player.Name, "selected song:", nextSong, "for venue", venueName)
	end
end)

SelectDifficulty.OnServerEvent:Connect(function(player, difficultyKey)
	local venueName = getPlayerVenue(player.Name)
	if not venueName then return end
	local lobbyStatus = lobbyStatuses[venueName]
	local gameStatus = gameStatuses[venueName]
	
	if gameStatus.Running then return end
	local valid = {Difficulty5 = true, Difficulty4 = true, Difficulty3 = true}
	if valid[difficultyKey] then
		lobbyStatus.SelectedDifficulty = difficultyKey
		broadcastLobbyStatus(venueName)
		print("[RhythmServer] Player", player.Name, "set difficulty:", difficultyKey, "for venue", venueName)
	end
end)

------------------------------------------------
-- 랭킹 전광판 갱신 루틴 및 백그라운드 루프
------------------------------------------------
local function updateLeaderboards()
	local successKey, weeklyKey = pcall(getWeeklyKey)
	if not successKey or not weeklyKey then return end
	
	-- 1. 주간 유저 랭킹 전광판 업데이트
	pcall(function()
		local lobbyWorld = workspace:FindFirstChild("LobbyWorld")
		local kiosk = lobbyWorld and lobbyWorld:FindFirstChild("WeeklyUserKiosk_Frame")
		local main = kiosk and kiosk:FindFirstChild("SurfaceGui") and kiosk.SurfaceGui:FindFirstChild("Frame")
		if main then
			local weeklyStore = DataStoreService:GetOrderedDataStore("WeeklyXPLeaderboard_" .. weeklyKey)
			local pages = weeklyStore:GetSortedAsync(false, 5) -- 내림차순 (점수 높은 순)
			local currentPage = pages:GetCurrentPage()
			
			for i = 1, 5 do
				local data = currentPage[i]
				local nameLbl = main:FindFirstChild("RankName_" .. i)
				local valLbl = main:FindFirstChild("RankValue_" .. i)
				
				if nameLbl and valLbl then
					if data then
						nameLbl.Text = string.format("%d.  %s", i, tostring(data.key))
						valLbl.Text = string.format("%s XP", tostring(data.value))
					else
						-- 모의/테스트 데이터 폴백 (데이터스토어가 비어 있을 때 썰렁하지 않도록 유지)
						local defaults = {
							{ name = "NekoGamer", value = "2,845,900 XP" },
							{ name = "RobloxPro_KR", value = "2,510,400 XP" },
							{ name = "RhythmKing", value = "2,198,000 XP" },
							{ name = "Beat_Master", value = "1,850,200 XP" },
							{ name = "SoundLover_S2", value = "1,420,000 XP" }
						}
						nameLbl.Text = string.format("%d.  %s", i, defaults[i].name)
						valLbl.Text = defaults[i].value
					end
				end
			end
		end
	end)
	
	-- 2. 주간 인기곡 랭킹 전광판 업데이트
	pcall(function()
		local lobbyWorld = workspace:FindFirstChild("LobbyWorld")
		local kiosk = lobbyWorld and lobbyWorld:FindFirstChild("WeeklySongKiosk_Frame")
		local main = kiosk and kiosk:FindFirstChild("SurfaceGui") and kiosk.SurfaceGui:FindFirstChild("Frame")
		if main then
			local songStore = DataStoreService:GetOrderedDataStore("WeeklySongPlays_" .. weeklyKey)
			local pages = songStore:GetSortedAsync(false, 5)
			local currentPage = pages:GetCurrentPage()
			
			local songTitles = {
				DontCry = "Don't Cry",
				FunUpbeat = "Fun Upbeat Energetic"
			}
			
			for i = 1, 5 do
				local data = currentPage[i]
				local nameLbl = main:FindFirstChild("RankName_" .. i)
				local valLbl = main:FindFirstChild("RankValue_" .. i)
				
				if nameLbl and valLbl then
					if data then
						local rawName = tostring(data.key)
						local prettyName = songTitles[rawName] or rawName
						nameLbl.Text = string.format("%d.  %s", i, prettyName)
						valLbl.Text = string.format("%s Plays", tostring(data.value))
					else
						-- 모의/테스트 데이터 폴백
						local defaults = {
							{ name = "Don't Cry", value = "42,910 Plays" },
							{ name = "Fun Upbeat Energetic", value = "31,850 Plays" },
							{ name = "Midnight City (Lofi)", value = "18,400 Plays" },
							{ name = "Cyberpunk Sunset", value = "12,500 Plays" },
							{ name = "Neon Beat Symphony", value = "9,200 Plays" }
						}
						nameLbl.Text = string.format("%d.  %s", i, defaults[i].name)
						valLbl.Text = defaults[i].value
					end
				end
			end
		end
	end)
end

-- 백그라운드 갱신 루프 가동 (60초 간격)
task.spawn(function()
	task.wait(6) -- 맵 생성 안정화 대기
	while true do
		updateLeaderboards()
		task.wait(60)
	end
end)