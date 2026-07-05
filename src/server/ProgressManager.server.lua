local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local DataStoreService = game:GetService("DataStoreService")

local RemoteFolder = ReplicatedStorage:WaitForChild("RemoteEvents")
local LessonNPC = RemoteFolder:WaitForChild("LessonNPC")
local RenameNPC = RemoteFolder:WaitForChild("RenameNPC")
local SyncProgress = RemoteFolder:WaitForChild("SyncProgress")

-- DataStore 설정 (에러 방지용 pcall 감싸기)
local ProgressStore = nil
local dsSuccess, dsErr = pcall(function()
	ProgressStore = DataStoreService:GetDataStore("RhythmProgressStore_v1")
end)
if not dsSuccess then
	warn("[ProgressManager] DataStore Service access not enabled or failed. Utilizing in-memory fallback:", tostring(dsErr))
end

-- 서버 메모리 데이터 캐시
local playerCache = {}

-- NPC 레벨업 비용 정의 (대안 B 수치)
local NPC_UPGRADE_COSTS = {
	[1] = 200,   -- LV1 -> LV2
	[2] = 500,   -- LV2 -> LV3
	[3] = 1200,  -- LV3 -> LV4
	[4] = 3000   -- LV4 -> LV5
}

-- 경험치(XP) 기준 유저 레벨 및 칭호 계산 함수
local function calculateLevel(lifetimeXP)
	if lifetimeXP >= 15000 then
		return 5, "Legend"
	elseif lifetimeXP >= 7000 then
		return 4, "Star"
	elseif lifetimeXP >= 3000 then
		return 3, "Major"
	elseif lifetimeXP >= 1000 then
		return 2, "Indie"
	else
		return 1, "Rookie"
	end
end

-- 클라이언트로 진행 정보 실시간 동기화 및 Leaderstats 동기화
local function syncToClient(player)
	local data = playerCache[player.UserId]
	if not data then return end
	
	local totalSpendable = 0
	if data.SpendableInstrumentXP then
		totalSpendable = (data.SpendableInstrumentXP.Drum or 0)
			+ (data.SpendableInstrumentXP.Guitar or 0)
			+ (data.SpendableInstrumentXP.Bass or 0)
			+ (data.SpendableInstrumentXP.Keyboard or 0)
	end
	
	-- 리더보드(Leaderstats) 업데이트
	local leaderstats = player:FindFirstChild("leaderstats")
	if leaderstats then
		local lvlNum, lvlName = calculateLevel(data.LifetimeXP)
		local levelVal = leaderstats:FindFirstChild("Level")
		if levelVal then
			levelVal.Value = "LV" .. tostring(lvlNum) .. " (" .. lvlName .. ")"
		end
		
		local xpVal = leaderstats:FindFirstChild("XP")
		if xpVal then
			xpVal.Value = totalSpendable
		end
	end
	
	-- 클라이언트에 세부 등급 정보 원격 전송
	local lvlNum, lvlName = calculateLevel(data.LifetimeXP)
	SyncProgress:FireClient(player, {
		Level = lvlNum,
		LevelName = lvlName,
		LifetimeXP = data.LifetimeXP,
		SpendableXP = totalSpendable,
		SpendableInstrumentXP = data.SpendableInstrumentXP or {Drum = 0, Guitar = 0, Bass = 0, Keyboard = 0},
		NPCLevels = data.NPCLevels,
		NPCNames = data.NPCNames,
		NPCLastRenameTimes = data.NPCLastRenameTimes or {}
	})
end

-- 플레이어 데이터 로드
local function loadPlayerData(player)
	local data = nil
	if ProgressStore then
		local success, result = pcall(function()
			return ProgressStore:GetAsync(tostring(player.UserId))
		end)
		if success and result then
			data = result
		elseif not success then
			warn("[ProgressManager] Failed to load data for player " .. player.Name .. ": " .. tostring(result))
		end
	end
	
	-- 데이터가 없거나 첫 접속 시 기본 구조로 초기화
	if not data then
		data = {
			LifetimeXP = 0,
			SpendableXP = 0,
			SpendableInstrumentXP = {
				Drum = 0,
				Guitar = 0,
				Bass = 0,
				Keyboard = 0
			},
			NPCLevels = {
				Drum = 1,
				Guitar = 1,
				Bass = 1,
				Keyboard = 1
			},
			NPCNames = {
				Drum = "도현",
				Guitar = "한결",
				Bass = "서우",
				Keyboard = "예준"
			},
			NPCLastRenameTimes = {
				Drum = 0,
				Guitar = 0,
				Bass = 0,
				Keyboard = 0
			}
		}
	else
		-- 이전 스키마 하위 호환 처리
		data.LifetimeXP = data.LifetimeXP or 0
		data.SpendableXP = data.SpendableXP or 0
		
		data.SpendableInstrumentXP = data.SpendableInstrumentXP or {}
		data.SpendableInstrumentXP.Drum = data.SpendableInstrumentXP.Drum or 0
		data.SpendableInstrumentXP.Guitar = data.SpendableInstrumentXP.Guitar or 0
		data.SpendableInstrumentXP.Bass = data.SpendableInstrumentXP.Bass or 0
		data.SpendableInstrumentXP.Keyboard = data.SpendableInstrumentXP.Keyboard or 0
		
		-- 마이그레이션: 기존에 보유했던 SpendableXP가 있으면 모든 악기 XP로 균등하게 분배/이관
		if data.SpendableXP and data.SpendableXP > 0 then
			data.SpendableInstrumentXP.Drum = data.SpendableInstrumentXP.Drum + data.SpendableXP
			data.SpendableInstrumentXP.Guitar = data.SpendableInstrumentXP.Guitar + data.SpendableXP
			data.SpendableInstrumentXP.Bass = data.SpendableInstrumentXP.Bass + data.SpendableXP
			data.SpendableInstrumentXP.Keyboard = data.SpendableInstrumentXP.Keyboard + data.SpendableXP
			print(string.format("[ProgressManager] Migrated %d SpendableXP to all instrument XP pools for %s", data.SpendableXP, player.Name))
			data.SpendableXP = 0 -- 마이그레이션 완료 후 0으로 리셋
		end
		
		data.NPCLevels = data.NPCLevels or {}
		data.NPCLevels.Drum = data.NPCLevels.Drum or 1
		data.NPCLevels.Guitar = data.NPCLevels.Guitar or 1
		data.NPCLevels.Bass = data.NPCLevels.Bass or 1
		data.NPCLevels.Keyboard = data.NPCLevels.Keyboard or 1
		
		data.NPCNames = data.NPCNames or {}
		data.NPCNames.Drum = data.NPCNames.Drum or "도현"
		data.NPCNames.Guitar = data.NPCNames.Guitar or "한결"
		data.NPCNames.Bass = data.NPCNames.Bass or "서우"
		data.NPCNames.Keyboard = data.NPCNames.Keyboard or "예준"
		
		data.NPCLastRenameTimes = data.NPCLastRenameTimes or {}
		data.NPCLastRenameTimes.Drum = data.NPCLastRenameTimes.Drum or 0
		data.NPCLastRenameTimes.Guitar = data.NPCLastRenameTimes.Guitar or 0
		data.NPCLastRenameTimes.Bass = data.NPCLastRenameTimes.Bass or 0
		data.NPCLastRenameTimes.Keyboard = data.NPCLastRenameTimes.Keyboard or 0
	end
	
	playerCache[player.UserId] = data
	return data
end

-- 플레이어 데이터 저장
local function savePlayerData(player)
	local data = playerCache[player.UserId]
	if not data then return end
	
	if ProgressStore then
		local success, err = pcall(function()
			ProgressStore:SetAsync(tostring(player.UserId), data)
		end)
		if not success then
			warn("[ProgressManager] Failed to save data for player " .. player.Name .. ": " .. tostring(err))
		end
	end
end

-- 플레이어 입장/퇴장 이벤트 연결
Players.PlayerAdded:Connect(function(player)
	local data = loadPlayerData(player)
	
	-- 리더보드 폴더 생성
	local leaderstats = Instance.new("Folder")
	leaderstats.Name = "leaderstats"
	leaderstats.Parent = player
	
	local levelVal = Instance.new("StringValue")
	levelVal.Name = "Level"
	levelVal.Parent = leaderstats
	
	local xpVal = Instance.new("IntValue")
	xpVal.Name = "XP"
	xpVal.Parent = leaderstats
	
	task.wait(0.5) -- 클라이언트 접속 안정화 대기
	syncToClient(player)
end)

Players.PlayerRemoving:Connect(function(player)
	savePlayerData(player)
	playerCache[player.UserId] = nil
end)

-- NPC 레슨(경험치 전수) 요청 처리
LessonNPC.OnServerEvent:Connect(function(player, role)
	local data = playerCache[player.UserId]
	if not data then return end
	
	-- 역할 유효성 검증
	if not (role == "Drum" or role == "Guitar" or role == "Bass" or role == "Keyboard") then
		warn("[ProgressManager] Invalid role requested for lesson:", tostring(role))
		return
	end
	
	local currentLvl = data.NPCLevels[role] or 1
	if currentLvl >= 5 then
		warn("[ProgressManager] " .. role .. " NPC is already at Max Level (LV5)")
		return
	end
	
	local cost = NPC_UPGRADE_COSTS[currentLvl]
	if not cost then return end
	
	-- 경험치가 부족하지 않은지 재검증 (악기별 개별 경험치 풀 체크)
	data.SpendableInstrumentXP = data.SpendableInstrumentXP or {}
	local currentInstXP = data.SpendableInstrumentXP[role] or 0
	if currentInstXP >= cost then
		data.SpendableInstrumentXP[role] = currentInstXP - cost
		data.NPCLevels[role] = currentLvl + 1
		
		print(string.format("[ProgressManager] %s upgraded %s NPC to Level %d (Spent %d %s XP)", player.Name, role, data.NPCLevels[role], cost, role))
		
		-- 동기화 및 즉각 영구 저장
		syncToClient(player)
		savePlayerData(player)
	else
		warn(string.format("[ProgressManager] %s has insufficient spendable %s XP (%d/%d)", player.Name, role, currentInstXP, cost))
	end
end)

-- UTF-8 문자열의 실제 글자 수를 안전하게 반환하는 헬퍼 함수
-- 로컬 간이 금칙어 리스트 (스튜디오 오프라인 테스트용)
local LOCAL_BLACKLIST = {
	"시발", "씨발", "시발년", "개새끼", "개새", "병신", "엠창", "느금마", "느개비", 
	"새끼", "닥쳐", "미친놈", "미친년", "존나", "좆", "fuck", "shit", "bitch", "asshole"
}

-- 간이 금칙어 포함 여부 검사 함수
local function containsProfanity(text)
	local lowerText = string.lower(text)
	for _, word in ipairs(LOCAL_BLACKLIST) do
		if string.find(lowerText, word) then
			return true
		end
	end
	return false
end

-- 로블록스 공식 텍스트 필터링 적용 함수 (실패 시 폴백 지원)
local function filterText(text, player)
	local TextService = game:GetService("TextService")
	local filterResult
	local success, err = pcall(function()
		filterResult = TextService:FilterStringAsync(text, player.UserId)
	end)
	if success and filterResult then
		local broadcastString
		local success2, err2 = pcall(function()
			broadcastString = filterResult:GetNonChatStringForBroadcastAsync()
		end)
		if success2 and broadcastString then
			return true, broadcastString
		end
	end
	return false, text
end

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

-- NPC 이름 변경 요청 처리
RenameNPC.OnServerEvent:Connect(function(player, role, newName)
	print(string.format("[ProgressManager] RenameNPC event received from player %s: role=%s, name=%s", player.Name, tostring(role), tostring(newName)))
	local data = playerCache[player.UserId]
	if not data then 
		warn("[ProgressManager] No cached data found for player: " .. player.Name)
		return 
	end
	
	if not (role == "Drum" or role == "Guitar" or role == "Bass" or role == "Keyboard") then
		warn("[ProgressManager] Rejecting rename. Invalid role: " .. tostring(role))
		return
	end
	
	if type(newName) ~= "string" then 
		warn("[ProgressManager] Rejecting rename. Expected string, got: " .. type(newName))
		return 
	end
	newName = newName:match("^%s*(.-)%s*$") -- 앞뒤 공백 제거
	
	-- 1. 이름 변경 쿨다운 검증 (30일 제한)
	data.NPCLastRenameTimes = data.NPCLastRenameTimes or {}
	local lastRenameTime = data.NPCLastRenameTimes[role] or 0
	local now = os.time()
	local TEST_COOLDOWN = true -- 개발 검증용 플래그 (true=10초, false=30일)
	local cooldownPeriod = TEST_COOLDOWN and 10 or (30 * 24 * 60 * 60)
	
	if now - lastRenameTime < cooldownPeriod then
		local timeLeft = cooldownPeriod - (now - lastRenameTime)
		warn(string.format("[ProgressManager] Rejecting rename. %s is on cooldown. %d seconds remaining", role, timeLeft))
		return
	end
	
	-- 2. 글자수 검증 (1~12글자)
	local charLen = getUtf8Length(newName)
	print(string.format("[ProgressManager] Evaluating rename. Trimmed name: '%s', length: %d", newName, charLen))
	if charLen < 1 or charLen > 12 then
		warn(string.format("[ProgressManager] Rejecting rename. Invalid custom name length: %d (limit is 1~12)", charLen))
		return
	end
	
	-- 3. 금칙어 검증 (로컬 간이 블랙리스트)
	if containsProfanity(newName) then
		warn("[ProgressManager] Rejecting rename. Name contains local profanity/blacklisted word.")
		return
	end
	
	-- 4. 금칙어 필터링 (로블록스 TextService)
	local filterSuccess, filteredName = filterText(newName, player)
	if filterSuccess then
		-- 필터링 결과 문자 검증 (전부 ### 로 검열된 경우 부적절한 단어로 간주해 거절)
		if filteredName:match("^#+$") and charLen > 0 then
			warn("[ProgressManager] Rejecting rename. Name is fully censored by Roblox filter.")
			return
		end
		newName = filteredName
	else
		print("[ProgressManager] TextService filtering failed or offline. Using local validation fallback.")
	end
	
	-- 5. 이름 적용 및 쿨다운 타임스탬프 기록
	data.NPCNames = data.NPCNames or {}
	data.NPCNames[role] = newName
	
	data.NPCLastRenameTimes = data.NPCLastRenameTimes or {}
	data.NPCLastRenameTimes[role] = now
	
	print(string.format("[ProgressManager] Player %s successfully renamed %s NPC to '%s'", player.Name, role, newName))
	
	syncToClient(player)
	savePlayerData(player)
end)

-- 글로벌 API 노출 (_G 활용)
_G.ProgressManager = {
	-- 특정 악기 경험치 가산 API
	AddInstrumentXP = function(player, role, amount)
		local data = playerCache[player.UserId]
		if not data then return end
		
		data.LifetimeXP = data.LifetimeXP + amount
		data.SpendableInstrumentXP = data.SpendableInstrumentXP or {}
		data.SpendableInstrumentXP[role] = (data.SpendableInstrumentXP[role] or 0) + amount
		
		print(string.format("[ProgressManager] Added %d %s XP to %s. Total %s XP: %d", amount, role, player.Name, role, data.SpendableInstrumentXP[role]))
		
		syncToClient(player)
		savePlayerData(player)
	end,
	
	-- 경험치 가산 API (기존 및 글로벌 보상용 - 4가지 악기 모두 가산)
	AddXP = function(player, amount)
		local data = playerCache[player.UserId]
		if not data then return end
		
		data.LifetimeXP = data.LifetimeXP + amount
		data.SpendableInstrumentXP = data.SpendableInstrumentXP or {}
		data.SpendableInstrumentXP.Drum = (data.SpendableInstrumentXP.Drum or 0) + amount
		data.SpendableInstrumentXP.Guitar = (data.SpendableInstrumentXP.Guitar or 0) + amount
		data.SpendableInstrumentXP.Bass = (data.SpendableInstrumentXP.Bass or 0) + amount
		data.SpendableInstrumentXP.Keyboard = (data.SpendableInstrumentXP.Keyboard or 0) + amount
		
		print("[ProgressManager] Added global " .. tostring(amount) .. " XP to all instruments of " .. player.Name)
		
		syncToClient(player)
		savePlayerData(player)
	end,
	
	-- 플레이어 NPC 레벨 조회 API
	GetNPCLevel = function(player, role)
		local data = playerCache[player.UserId]
		if data and data.NPCLevels then
			return data.NPCLevels[role] or 1
		end
		return 1
	end,
	
	-- 플레이어 이름 기준 NPC 레벨 조회 API (동작 호환용)
	GetNPCLevelByPlayerName = function(playerName, role)
		local player = Players:FindFirstChild(playerName)
		if player then
			local data = playerCache[player.UserId]
			if data and data.NPCLevels then
				return data.NPCLevels[role] or 1
			end
		end
		return 1
	end,
	
	-- 플레이어 이름 기준 NPC 이름 조회 API (커스텀 명칭 대응)
	GetNPCNameByPlayerName = function(playerName, role)
		local player = Players:FindFirstChild(playerName)
		local defaults = {Guitar = "한결", Drum = "도현", Bass = "서우", Keyboard = "예준"}
		if player then
			local data = playerCache[player.UserId]
			if data and data.NPCNames then
				return data.NPCNames[role] or defaults[role]
			end
		end
		return defaults[role]
	end
}

print("[ProgressManager] Global Server Manager Initialized successfully.")
