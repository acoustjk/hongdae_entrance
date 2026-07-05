local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local RemoteFolder = ReplicatedStorage:WaitForChild("RemoteEvents")
local ShowRoleSelection = RemoteFolder:WaitForChild("ShowRoleSelection")
local UpdateLobbyStatus = RemoteFolder:WaitForChild("UpdateLobbyStatus")
local PromptHireNPC = RemoteFolder:WaitForChild("PromptHireNPC")

local lobbyWorld = Workspace:WaitForChild("LobbyWorld")

-- 매칭 상태 추적 (서버 공용 테이블로 등록)
_G.matchedPlayers = _G.matchedPlayers or {}
local matchedPlayers = _G.matchedPlayers

-- 플레이어 대기 시간 추적 용도
local playerWaitStart = {} -- Name -> {venue = venueName, time = os.clock(), prompted = false}

-- 공연장별 발판 그룹화 캐시
local padsByVenue = {}
for _, descendant in ipairs(lobbyWorld:GetDescendants()) do
	if descendant.Name:match("_Pad_") and descendant:IsA("Part") then
		local venueName = descendant.Name:split("_")[1] -- 예: "3PLAYER"
		padsByVenue[venueName] = padsByVenue[venueName] or {}
		table.insert(padsByVenue[venueName], descendant)
	end
end

print("[MatchmakingManager] Initializing matchmaking loop...")

-- 매치메이킹 감지 루프
task.spawn(function()
	while true do
		task.wait(0.4)
		
		-- 매칭된 플레이어 목록 검증 (서버에서 이탈한 플레이어 리셋)
		local currentPlayers = {}
		for _, p in ipairs(Players:GetPlayers()) do
			currentPlayers[p.Name] = true
		end
		for name, _ in pairs(matchedPlayers) do
			if not currentPlayers[name] then
				matchedPlayers[name] = nil
			end
		end
		
		-- 이번 틱에서 발판 위에 있는 대기 플레이어 집합
		local activeWaitingPlayers = {}
		
		-- 각 공연장별 매치메이킹 스캔
		for venueName, venuePads in pairs(padsByVenue) do
			local targetCount = tonumber(venueName:match("%d")) or 1
			local playersInVenue = {}
			
			-- 해당 공연장의 발판들 위에 올라서 있는 독특한 플레이어 수집
			for _, player in ipairs(Players:GetPlayers()) do
				if not matchedPlayers[player.Name] then
					local char = player.Character
					local hrp = char and char:FindFirstChild("HumanoidRootPart")
					
					if hrp then
						for _, pad in ipairs(venuePads) do
							local flatDist = (Vector3.new(hrp.Position.X, pad.Position.Y, hrp.Position.Z) - pad.Position).Magnitude
							local heightDiff = math.abs(hrp.Position.Y - pad.Position.Y)
							
							-- 발판 반경 4.5 studs 이내, 높이 차이 4 studs 이내에 서 있으면 감지
							if flatDist <= 4.5 and heightDiff <= 4 then
								table.insert(playersInVenue, player)
								break -- 한 명의 플레이어가 여러 발판에 동시 인식되는 현상 방지
							end
						end
					end
				end
			end
			
			-- 2명 이상을 요구하는 공연장의 경우 타이머 관리
			if targetCount > 1 then
				for _, player in ipairs(playersInVenue) do
					local playerName = player.Name
					activeWaitingPlayers[playerName] = true
					
					local entry = playerWaitStart[playerName]
					if not entry or entry.venue ~= venueName then
						-- 신규 대기자 또는 공연장이 바뀐 경우
						playerWaitStart[playerName] = {
							venue = venueName,
							time = os.clock(),
							prompted = false
						}
					else
						-- 대기 시간이 8초 경과되었고 아직 팝업을 띄우지 않았으며 정원 미달인 경우
						if not entry.prompted and (os.clock() - entry.time >= 8.0) and (#playersInVenue < targetCount) then
							entry.prompted = true
							print("[MatchmakingManager] Prompting player", playerName, "for NPC hire in", venueName)
							PromptHireNPC:FireClient(player, venueName, true)
						end
					end
				end
			end
			
			-- 해당 공연장의 모든 발판 빌보드 GUI 갱신 (각 발판마다 점유 상태를 개별 감지하여 카운트 표시)
			for _, pad in ipairs(venuePads) do
				local gui = pad:FindFirstChild("MatchmakingGui")
				local countLbl = gui and gui:FindFirstChild("CountLabel", true)
				local descLbl = countLbl and countLbl.Parent:FindFirstChild("TextLabel")
				
				if countLbl then
					-- 이 발판 위에 유저가 서 있는지 개별 판정
					local padOccupied = false
					for _, player in ipairs(playersInVenue) do
						local char = player.Character
						local hrp = char and char:FindFirstChild("HumanoidRootPart")
						if hrp then
							local flatDist = (Vector3.new(hrp.Position.X, pad.Position.Y, hrp.Position.Z) - pad.Position).Magnitude
							local heightDiff = math.abs(hrp.Position.Y - pad.Position.Y)
							if flatDist <= 4.5 and heightDiff <= 4 then
								padOccupied = true
								break
							end
						end
					end
					
					if padOccupied then
						countLbl.Text = "[ 1 / " .. tostring(targetCount) .. " ]"
						countLbl.TextColor3 = Color3.fromRGB(100, 255, 100) -- 연두색 활성화
						if descLbl then
							descLbl.Text = "WAITING FOR PLAYERS"
							descLbl.TextColor3 = Color3.fromRGB(180, 230, 180)
						end
					else
						countLbl.Text = "[ 0 / " .. tostring(targetCount) .. " ]"
						countLbl.TextColor3 = Color3.fromRGB(240, 240, 245)
						if descLbl then
							descLbl.Text = "WAIT FOR MATCH"
							descLbl.TextColor3 = Color3.fromRGB(150, 140, 175)
						end
					end
				end
			end
			
			-- 공연장별 매칭 정원 달성 확인
			if #playersInVenue >= targetCount and targetCount > 0 then
				print("[MatchmakingManager] Match Found in Venue:", venueName, "Target count:", targetCount)
				
				-- 매칭된 플레이어 락인 (Lock-in)
				for _, p in ipairs(playersInVenue) do
					matchedPlayers[p.Name] = venueName
					
					-- 타이머 정리 및 팝업 닫기 지시
					if playerWaitStart[p.Name] then
						if playerWaitStart[p.Name].prompted then
							PromptHireNPC:FireClient(p, venueName, false)
						end
						playerWaitStart[p.Name] = nil
					end
					
					-- 아바타 움직임 일시정지 (Anchored)
					local hrp = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
					if hrp then
						hrp.Anchored = true
					end
					
					-- 악기 선택창 활성화 원격 전송
					ShowRoleSelection:FireClient(p, venueName)
					
					-- 초기 로비 상태 정보 전송
					if _G.lobbyStatuses and _G.lobbyStatuses[venueName] then
						local ls = _G.lobbyStatuses[venueName]
						UpdateLobbyStatus:FireClient(p, {
							Drum = ls.Drum,
							Guitar = ls.Guitar,
							Bass = ls.Bass,
							Keyboard = ls.Keyboard,
							Ready = ls.Ready,
							UserSongs = ls.UserSongs,
							SelectedSong = "DontCry",
							SelectedDifficulty = ls.SelectedDifficulty
						})
					end
				end
				
				-- 해당 공연장 모든 발판의 빌보드를 연주 상태로 변경
				for _, pad in ipairs(venuePads) do
					local gui = pad:FindFirstChild("MatchmakingGui")
					local countLbl = gui and gui:FindFirstChild("CountLabel", true)
					local descLbl = countLbl and countLbl.Parent:FindFirstChild("TextLabel")
					
					if countLbl then
						countLbl.Text = "[ PLAYING ]"
						countLbl.TextColor3 = Color3.fromRGB(255, 200, 0)
						if descLbl then
							descLbl.Text = "PERFORMANCE IN PROGRESS"
							descLbl.TextColor3 = Color3.fromRGB(255, 230, 150)
						end
					end
				end
			end
		end
		
		-- 발판을 이탈한 플레이어 감지 및 정리
		for playerName, entry in pairs(playerWaitStart) do
			if not activeWaitingPlayers[playerName] then
				-- 이탈함! 만약 팝업이 전송된 상태였다면 팝업 닫기 지시
				if entry.prompted then
					local p = Players:FindFirstChild(playerName)
					if p then
						print("[MatchmakingManager] Player left pad. Closing prompt for:", playerName)
						PromptHireNPC:FireClient(p, entry.venue, false)
					end
				end
				playerWaitStart[playerName] = nil
			end
		end
	end
end)

-- NPC 고용 수락/거절 원격 처리
PromptHireNPC.OnServerEvent:Connect(function(player, venueName, accept)
	local playerName = player.Name
	local entry = playerWaitStart[playerName]
	
	if not entry or entry.venue ~= venueName then
		warn("[MatchmakingManager] Player", playerName, "is not waiting for venue:", venueName)
		return
	end
	
	if accept then
		print("[MatchmakingManager] Player", playerName, "accepted NPC hire for", venueName)
		
		-- 해당 공연장의 현재 대기자 수집 (발판 위에 있는 다른 플레이어들도 같이 매치)
		local venuePads = padsByVenue[venueName]
		if not venuePads then return end
		
		local targetCount = tonumber(venueName:match("%d")) or 1
		local playersInVenue = {}
		for _, p in ipairs(Players:GetPlayers()) do
			if not matchedPlayers[p.Name] then
				local char = p.Character
				local hrp = char and char:FindFirstChild("HumanoidRootPart")
				if hrp then
					for _, pad in ipairs(venuePads) do
						local flatDist = (Vector3.new(hrp.Position.X, pad.Position.Y, hrp.Position.Z) - pad.Position).Magnitude
						local heightDiff = math.abs(hrp.Position.Y - pad.Position.Y)
						if flatDist <= 4.5 and heightDiff <= 4 then
							table.insert(playersInVenue, p)
							break
						end
					end
				end
			end
		end
		
		-- 매칭 시작
		if #playersInVenue > 0 then
			print("[MatchmakingManager] Forcing match with bots in", venueName, "Players count:", #playersInVenue)
			for _, p in ipairs(playersInVenue) do
				matchedPlayers[p.Name] = venueName
				
				-- 타이머 정리 및 팝업 닫기 지시
				if playerWaitStart[p.Name] then
					if playerWaitStart[p.Name].prompted then
						PromptHireNPC:FireClient(p, venueName, false)
					end
					playerWaitStart[p.Name] = nil
				end
				
				-- 아바타 움직임 일시정지 (Anchored)
				local hrp = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
				if hrp then
					hrp.Anchored = true
				end
				
				-- 악기 선택창 활성화 원격 전송
				ShowRoleSelection:FireClient(p, venueName)
				
				-- 초기 로비 상태 정보 전송
				if _G.lobbyStatuses and _G.lobbyStatuses[venueName] then
					local ls = _G.lobbyStatuses[venueName]
					UpdateLobbyStatus:FireClient(p, {
						Drum = ls.Drum,
						Guitar = ls.Guitar,
						Bass = ls.Bass,
						Keyboard = ls.Keyboard,
						Ready = ls.Ready,
						UserSongs = ls.UserSongs,
						SelectedSong = "DontCry",
						SelectedDifficulty = ls.SelectedDifficulty
					})
				end
			end
			
			-- 해당 공연장 모든 발판의 빌보드를 연주 상태로 변경
			for _, pad in ipairs(venuePads) do
				local gui = pad:FindFirstChild("MatchmakingGui")
				local countLbl = gui and gui:FindFirstChild("CountLabel", true)
				local descLbl = countLbl and countLbl.Parent:FindFirstChild("TextLabel")
				
				if countLbl then
					countLbl.Text = "[ PLAYING ]"
					countLbl.TextColor3 = Color3.fromRGB(255, 200, 0)
					if descLbl then
						descLbl.Text = "PERFORMANCE IN PROGRESS"
						descLbl.TextColor3 = Color3.fromRGB(255, 230, 150)
					end
				end
			end
		end
	else
		print("[MatchmakingManager] Player", playerName, "declined NPC hire for", venueName)
		-- "아니오" 클릭 시 타이머 리셋
		if entry then
			entry.time = os.clock()
			entry.prompted = false
			-- 팝업 닫기 명시적 지시
			PromptHireNPC:FireClient(player, venueName, false)
		end
	end
end)

-- 플레이어 복귀 이벤트 수신 시 해제 처리
ReplicatedStorage.RemoteEvents.StartSong.OnServerEvent:Connect(function(player)
	-- 혹시 강제로 스크립트 연결을 재구동하거나 해제할 때 사용 가능하도록 정의
end)
