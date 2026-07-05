local Workspace = game:GetService("Workspace")
local TweenService = game:GetService("TweenService")

-- [개선] 기존에 깔려 있는 기본 베이스플레이트(Baseplate) 및 기본 템플릿의 스폰지점(SpawnLocation) 제거
local baseplate = Workspace:FindFirstChild("Baseplate")
if baseplate then
	baseplate:Destroy()
end

for _, child in ipairs(Workspace:GetChildren()) do
	if child:IsA("SpawnLocation") then
		child:Destroy()
	end
end

local modelName = "LobbyWorld"
local existingModel = Workspace:FindFirstChild(modelName)
if existingModel then
	existingModel:Destroy()
end

local lobbyModel = Instance.new("Model")
lobbyModel.Name = modelName
lobbyModel.Parent = Workspace

print("[LobbyMapCreator] Generating Lobby Map...")

-- [개선 4] 메인 로비 밤거리 분위기(달빛/가로등)를 위한 Lighting 서비스 구성
local Lighting = game:GetService("Lighting")
Lighting.ClockTime = 2.0 -- 2:00 AM 새벽 시간
Lighting.Brightness = 2.2 -- 밤하늘 밝기 대폭 증폭 (직사광 강화)
Lighting.OutdoorAmbient = Color3.fromRGB(130, 140, 175) -- 한층 더 밝고 풍부한 푸른 새벽 달빛
Lighting.Ambient = Color3.fromRGB(90, 95, 115) -- 환경광을 추가로 대폭 높여 지상 그림자 거의 없앰
Lighting.GlobalShadows = true
Lighting.GeographicLatitude = 41.8
Lighting.FogColor = Color3.fromRGB(30, 32, 45) -- 밤하늘 안개 색상 밝게 조절
Lighting.FogStart = 100
Lighting.FogEnd = 400

-- 기본 템플릿의 대기 효과(Atmosphere)가 밤을 지나치게 어둡게 하므로 제거
for _, child in ipairs(Lighting:GetChildren()) do
	if child:IsA("Atmosphere") then
		child:Destroy()
	end
end

------------------------------------------------
-- 헬퍼 함수: Part 생성 자동화
------------------------------------------------
local function createPart(name, size, position, color, material, transparency, canCollide, parent)
	local part = Instance.new("Part")
	part.Name = name
	part.Size = size
	part.Position = position
	part.Color = color or Color3.fromRGB(163, 162, 165)
	part.Material = material or Enum.Material.SmoothPlastic
	part.Transparency = transparency or 0
	part.CanCollide = (canCollide == nil) and true or canCollide
	part.Anchored = true
	part.Parent = parent or lobbyModel
	return part
end

------------------------------------------------
-- 1. 도로 및 경계 벽면 생성
------------------------------------------------
-- [개선 3] 메인 광장 도로 (지하철역 계단 통로 구멍을 뚫기 위해 4개의 부분 파트로 나누어 생성)
-- 구멍 규격: 가로 28 (X: -14 to 14), 세로 24 (Z: 58 to 82)
-- Z: 82 to 110 구간은 도로로 덮어 그 아래를 완벽한 지하고로 구축합니다.
local floorL = createPart("MainStreetL", Vector3.new(76, 4, 220), Vector3.new(-52, -2, 0), Color3.fromRGB(110, 112, 120), Enum.Material.Concrete)
local floorR = createPart("MainStreetR", Vector3.new(76, 4, 220), Vector3.new(52, -2, 0), Color3.fromRGB(110, 112, 120), Enum.Material.Concrete)
local floorFront = createPart("MainStreetFront", Vector3.new(28, 4, 28), Vector3.new(0, -2, 96), Color3.fromRGB(110, 112, 120), Enum.Material.Concrete) -- Z: 82 to 110
local floorBack = createPart("MainStreetBack", Vector3.new(28, 4, 168), Vector3.new(0, -2, -26), Color3.fromRGB(110, 112, 120), Enum.Material.Concrete) -- Z: -110 to 58

-- 외곽 경계 벽 (다크 콘크리트 디자인)
local wallL = createPart("WallLeft", Vector3.new(4, 25, 220), Vector3.new(-90, 10.5, 0), Color3.fromRGB(18, 16, 22), Enum.Material.Concrete)
local wallR = createPart("WallRight", Vector3.new(4, 25, 220), Vector3.new(90, 10.5, 0), Color3.fromRGB(18, 16, 22), Enum.Material.Concrete)
local wallB = createPart("WallBack", Vector3.new(180, 25, 4), Vector3.new(0, 10.5, -110), Color3.fromRGB(18, 16, 22), Enum.Material.Concrete)
local wallF = createPart("WallFront", Vector3.new(180, 25, 4), Vector3.new(0, 10.5, 110), Color3.fromRGB(18, 16, 22), Enum.Material.Concrete)

------------------------------------------------
-- 2. 홍대입구역 8번출구 입구 연출 (계단, 캐노피, 표지판)
------------------------------------------------
-- [개선 3] 지하철역 플랫폼을 지하 14블록 레벨로 구축 (스폰 및 통로 연결)
local exitBottomPlatform = createPart("ExitBottomPlatform", Vector3.new(27, 1, 20), Vector3.new(0, -14.5, 92), Color3.fromRGB(70, 70, 75), Enum.Material.Granite)

-- [개선 4] 지하철 내부 벽면을 하얀색 타일 재질(Brick 재질을 흰색으로 도색)로 스타일링
local bottomWallL = createPart("BottomWallL", Vector3.new(1, 10, 20), Vector3.new(-13.5, -9, 92), Color3.fromRGB(245, 245, 245), Enum.Material.Brick)
local bottomWallR = createPart("BottomWallR", Vector3.new(1, 10, 20), Vector3.new(13.5, -9, 92), Color3.fromRGB(245, 245, 245), Enum.Material.Brick)
local bottomWallB = createPart("BottomWallB", Vector3.new(28, 10, 1), Vector3.new(0, -9, 102.5), Color3.fromRGB(245, 245, 245), Enum.Material.Brick)

-- 지하철 플랫폼 천장 추가 (지상 도로 바로 아래)
local bottomPlatformCeiling = createPart("BottomPlatformCeiling", Vector3.new(27, 0.2, 20), Vector3.new(0, -4.1, 92), Color3.fromRGB(240, 240, 240), Enum.Material.SmoothPlastic)

-- [개선 4] 계단 좌우측 지하 통로 벽면도 하얀색 타일(Brick)로 통일
local stairWallL = createPart("StairWallL", Vector3.new(1, 17, 24), Vector3.new(-13.5, -5.5, 70), Color3.fromRGB(245, 245, 245), Enum.Material.Brick)
local stairWallR = createPart("StairWallR", Vector3.new(1, 17, 24), Vector3.new(13.5, -5.5, 70), Color3.fromRGB(245, 245, 245), Enum.Material.Brick)

-- 지하철 계단 (지하 Y=-14에서 광장 Y=0까지 경사로를 이룸)
-- 14개 계단 스텝 생성
for i = 1, 14 do
	-- 지하 Y=-14에서 지상 Y=0까지 연결
	-- Z축 간격 82 - 58 = 24를 14개 계단으로 균등 분할 (24 / 14 = 1.71428)하여 틈새(낙사 구간) 제거
	local stepZ = 58 + i * (24 / 14) - ((24 / 14) / 2)
	local step = createPart(
		"ExitStep_" .. tostring(i),
		Vector3.new(26, 1.0, 1.8),
		Vector3.new(0, -i, stepZ),
		Color3.fromRGB(80, 80, 85),
		Enum.Material.Granite
	)
end

-- [개선 4] 지하 역사 형광등 조명 장치 (Neon 재질 + 물리 광원 추가)
local function createFluorescentLight(position, size, name)
	local fixture = createPart(name, size or Vector3.new(6, 0.2, 0.5), position, Color3.fromRGB(255, 255, 255), Enum.Material.Neon)
	fixture.CastShadow = false -- 조명 기구가 자기 불빛을 가려서 그림자를 지게 하는 것 차단
	
	local pointLight = Instance.new("PointLight")
	pointLight.Range = 24
	pointLight.Brightness = 2.5
	pointLight.Color = Color3.fromRGB(230, 245, 255) -- 밝고 차가운 백색광 형광등
	pointLight.Shadows = true
	pointLight.Parent = fixture
	return fixture
end

-- 지하 통로 천장에 형광등 3개 배치
createFluorescentLight(Vector3.new(0, -4.3, 86), Vector3.new(1, 0.2, 5), "UndergroundLight1")
createFluorescentLight(Vector3.new(0, -4.3, 92), Vector3.new(1, 0.2, 5), "UndergroundLight2")
createFluorescentLight(Vector3.new(0, -4.3, 98), Vector3.new(1, 0.2, 5), "UndergroundLight3")

-- 계단 벽면에 형광등 촘촘히 배치
local wallLightIndices = {3, 7, 11}
for _, idx in ipairs(wallLightIndices) do
	local zPos = 58 + idx * (24 / 14)
	local yPos = -idx + 3
	local lLight = createFluorescentLight(Vector3.new(-12.8, yPos, zPos), Vector3.new(0.2, 0.4, 4), "StairWallLightL_" .. idx)
	lLight.Orientation = Vector3.new(0, 0, 0)
	
	local rLight = createFluorescentLight(Vector3.new(12.8, yPos, zPos), Vector3.new(0.2, 0.4, 4), "StairWallLightR_" .. idx)
	rLight.Orientation = Vector3.new(0, 0, 0)
end

-- [개선 3] 지하철 계단 출구 주변에 플레이어가 낙하하지 않도록 투명 유리 캐노피 및 유리 펜스 난간 배치
local canopyL = createPart("CanopyGlassL", Vector3.new(0.5, 8, 24), Vector3.new(-14, 7, 70), Color3.fromRGB(0, 160, 200), Enum.Material.Glass, 0.7)
local canopyR = createPart("CanopyGlassR", Vector3.new(0.5, 8, 24), Vector3.new(14, 7, 70), Color3.fromRGB(0, 160, 200), Enum.Material.Glass, 0.7)
local canopyB = createPart("CanopyGlassB", Vector3.new(28, 8, 0.5), Vector3.new(0, 7, 82), Color3.fromRGB(0, 160, 200), Enum.Material.Glass, 0.7)

local canopyRoof = createPart("CanopyRoof", Vector3.new(28.2, 0.5, 25), Vector3.new(0, 11, 70), Color3.fromRGB(0, 160, 200), Enum.Material.Glass, 0.6)
canopyRoof.Orientation = Vector3.new(8, 0, 0) -- 지붕 경사각

-- 세로형 지하철 폴사인(안내판) 기둥 생성 (광장 출구 우측 및 더 앞으로 배치)
-- 정사각 기둥 형태로 크기를 넓히고 앞으로 전진배치 (올라오면서 바로 확인 가능하도록 Z: 60 -> 48)
local verticalSignBoard = createPart("SubwaySignBoard", Vector3.new(2.4, 15, 2.4), Vector3.new(16, 7.5, 48), Color3.fromRGB(20, 20, 20), Enum.Material.SmoothPlastic)

-- 세로형 간판 SurfaceGui 드로잉 헬퍼 함수
local function drawVerticalSignGui(face, board)
	local sg = Instance.new("SurfaceGui")
	sg.Face = face
	sg.CanvasSize = Vector2.new(200, 1200)
	sg.Parent = board
	
	local main = Instance.new("Frame")
	main.Size = UDim2.new(1, 0, 1, 0)
	main.BackgroundColor3 = Color3.fromRGB(0, 85, 100) -- 서울 지하철 청록색
	main.BorderSizePixel = 0
	main.Parent = sg
	
	-- 노란색 상단 밴드
	local top = Instance.new("Frame")
	top.Size = UDim2.new(1, 0, 0.22, 0)
	top.BackgroundColor3 = Color3.fromRGB(255, 205, 0)
	top.BorderSizePixel = 0
	top.Parent = main
	
	-- 메트로 M 아이콘
	local logo = Instance.new("TextLabel")
	logo.Size = UDim2.new(1, 0, 0.25, 0)
	logo.Position = UDim2.new(0, 0, 0.05, 0)
	logo.BackgroundTransparency = 1
	logo.Text = "🚇"
	logo.TextSize = 44
	logo.Parent = top
	
	-- 8번 출구
	local exitLbl = Instance.new("TextLabel")
	exitLbl.Size = UDim2.new(1, 0, 0.45, 0)
	exitLbl.Position = UDim2.new(0, 0, 0.32, 0)
	exitLbl.BackgroundTransparency = 1
	exitLbl.Text = "8"
	exitLbl.TextColor3 = Color3.new(0, 0, 0)
	exitLbl.Font = Enum.Font.GothamBold
	exitLbl.TextSize = 88 -- 텍스트 크기 대폭 확대 (32 -> 88)
	exitLbl.Parent = top
	
	local exitText = Instance.new("TextLabel")
	exitText.Size = UDim2.new(1, 0, 0.15, 0)
	exitText.Position = UDim2.new(0, 0, 0.78, 0)
	exitText.BackgroundTransparency = 1
	exitText.Text = "출구 / Exit"
	exitText.TextColor3 = Color3.fromRGB(40, 40, 40)
	exitText.Font = Enum.Font.GothamBold
	exitText.TextSize = 16 -- 텍스트 크기 확대 (12 -> 16)
	exitText.Parent = top
	
	-- 세로역명 "홍 대 입 구" (한 줄 세로쓰기로 아래로 늘어뜨림)
	local nameLbl = Instance.new("TextLabel")
	nameLbl.Size = UDim2.new(1, 0, 0.5, 0)
	nameLbl.Position = UDim2.new(0, 0, 0.24, 0) -- 겹치지 않게 조절
	nameLbl.BackgroundTransparency = 1
	nameLbl.Text = "홍\n대\n입\n구" -- 한 줄 세로쓰기 배열
	nameLbl.TextColor3 = Color3.new(1, 1, 1)
	nameLbl.Font = Enum.Font.GothamBold
	nameLbl.TextSize = 80 -- 텍스트 크기 대폭 확대 (36 -> 80)
	nameLbl.LineHeight = 1.15
	nameLbl.Parent = main
	
	local engName = Instance.new("TextLabel")
	engName.Size = UDim2.new(1, 0, 0.1, 0)
	engName.Position = UDim2.new(0, 0, 0.74, 0) -- 겹치지 않게 하단으로 이동
	engName.BackgroundTransparency = 1
	engName.Text = "Hongik\nUniv."
	engName.TextColor3 = Color3.fromRGB(200, 200, 200)
	engName.Font = Enum.Font.Gotham
	engName.TextSize = 20 -- 텍스트 크기 확대 (16 -> 20)
	engName.Parent = main
	
	-- 노선 원형 마크 (2호선 초록, 공항철도 파랑, 경의중앙선 옥색)
	local lineFrame = Instance.new("Frame")
	lineFrame.Size = UDim2.new(1, 0, 0.12, 0)
	lineFrame.Position = UDim2.new(0, 0, 0.86, 0) -- 하단으로 더 밀어냄
	lineFrame.BackgroundTransparency = 1
	lineFrame.Parent = main
	
	local layout = Instance.new("UIListLayout")
	layout.FillDirection = Enum.FillDirection.Horizontal
	layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
	layout.VerticalAlignment = Enum.VerticalAlignment.Center
	layout.Padding = UDim.new(0, 4)
	layout.Parent = lineFrame
	
	local function addLineCircle(color, text)
		local circle = Instance.new("Frame")
		circle.Size = UDim2.new(0.25, 0, 0.8, 0)
		circle.BackgroundColor3 = color
		circle.Parent = lineFrame
		
		local corner = Instance.new("UICorner")
		corner.CornerRadius = UDim.new(0.5, 0)
		corner.Parent = circle
		
		local lbl = Instance.new("TextLabel")
		lbl.Size = UDim2.new(1, 0, 1, 0)
		lbl.BackgroundTransparency = 1
		lbl.Text = text
		lbl.TextColor3 = Color3.new(1, 1, 1)
		lbl.Font = Enum.Font.GothamBold
		lbl.TextSize = 11
		lbl.Parent = circle
	end
	
	addLineCircle(Color3.fromRGB(50, 190, 50), "2")
	addLineCircle(Color3.fromRGB(0, 150, 220), "A")
	addLineCircle(Color3.fromRGB(0, 190, 170), "K")
end

drawVerticalSignGui(Enum.NormalId.Front, verticalSignBoard)
drawVerticalSignGui(Enum.NormalId.Back, verticalSignBoard)
drawVerticalSignGui(Enum.NormalId.Left, verticalSignBoard)
drawVerticalSignGui(Enum.NormalId.Right, verticalSignBoard)

-- 플레이어 최초 스폰 장소를 지하철역 내부 플랫폼(지하 14 레벨)으로 변경
local spawnLoc = Instance.new("SpawnLocation")
spawnLoc.Name = "LobbySpawnLocation"
spawnLoc.Size = Vector3.new(8, 0.2, 8)
spawnLoc.Position = Vector3.new(0, -13.5, 92)
spawnLoc.Transparency = 1
spawnLoc.CanCollide = false
spawnLoc.Anchored = true
spawnLoc.Parent = lobbyModel

------------------------------------------------
-- 3. 명예의 전당 (Leaderboard) 전광판
------------------------------------------------
local leaderBoardWall = createPart("LeaderboardWall", Vector3.new(65, 35, 3), Vector3.new(0, 15.5, -98), Color3.fromRGB(30, 25, 55), Enum.Material.SmoothPlastic)
local boardStroke = createPart("LeaderboardBorder", Vector3.new(67, 37, 1), Vector3.new(0, 15.5, -99), Color3.fromRGB(130, 90, 230), Enum.Material.Neon)

-- 명예의 전당 UI 설정
local lbGui = Instance.new("SurfaceGui")
lbGui.Face = Enum.NormalId.Front
lbGui.Parent = leaderBoardWall

local lbFrame = Instance.new("Frame")
lbFrame.Size = UDim2.new(1, 0, 1, 0)
lbFrame.BackgroundColor3 = Color3.fromRGB(15, 12, 28)
lbFrame.Parent = lbGui

local lbTitle = Instance.new("TextLabel")
lbTitle.Size = UDim2.new(1, 0, 0.2, 0)
lbTitle.BackgroundTransparency = 1
lbTitle.Text = "🏆 명예의 전당 (HALL OF FAME) 🏆"
lbTitle.TextColor3 = Color3.fromRGB(255, 235, 100)
lbTitle.Font = Enum.Font.GothamBold
lbTitle.TextSize = 44
lbTitle.Parent = lbFrame

-- 모의 랭킹 데이터 리스트 표기
local function addRank(rankNum, name, score, yPos)
	local rankLbl = Instance.new("TextLabel")
	rankLbl.Size = UDim2.new(0.9, 0, 0.12, 0)
	rankLbl.Position = UDim2.new(0.05, 0, yPos, 0)
	rankLbl.BackgroundTransparency = 1
	rankLbl.TextXAlignment = Enum.TextXAlignment.Left
	rankLbl.Text = tostring(rankNum) .. ".  " .. name
	rankLbl.TextColor3 = Color3.fromRGB(240, 235, 255)
	rankLbl.Font = Enum.Font.GothamMedium
	rankLbl.TextSize = 28
	rankLbl.Parent = lbFrame
	
	local scoreLbl = Instance.new("TextLabel")
	scoreLbl.Size = UDim2.new(0.9, 0, 0.12, 0)
	scoreLbl.Position = UDim2.new(0.05, 0, yPos, 0)
	scoreLbl.BackgroundTransparency = 1
	scoreLbl.TextXAlignment = Enum.TextXAlignment.Right
	scoreLbl.Text = tostring(score) .. " pts"
	scoreLbl.TextColor3 = Color3.fromRGB(0, 255, 150)
	scoreLbl.Font = Enum.Font.GothamBold
	scoreLbl.TextSize = 28
	scoreLbl.Parent = lbFrame
	
	if rankNum == 1 then
		rankLbl.TextColor3 = Color3.fromRGB(255, 215, 0) -- 금색
	elseif rankNum == 2 then
		rankLbl.TextColor3 = Color3.fromRGB(192, 192, 192) -- 은색
	elseif rankNum == 3 then
		rankLbl.TextColor3 = Color3.fromRGB(205, 127, 50) -- 동색
	end
end

addRank(1, "RhythmGod_Hongdae", 9851200, 0.25)
addRank(2, "Beat_Master", 8942300, 0.38)
addRank(3, "Drummer_Lee", 7630000, 0.51)
addRank(4, "Roblox_Rider", 6825000, 0.64)
addRank(5, "BassLine99", 5912000, 0.77)

------------------------------------------------
-- 3-1. 주간 랭킹 키오스크 전광판 양옆 배치
------------------------------------------------
-- 유저 기준으로 계단을 올라와서(Z=58) 약 10걸음(약 35스터드) 전진한 위치(Z=23)에서
-- 좌측(X=-45)을 바라보면 정면(X+ 방향)으로 보이도록 배치
-- 왼쪽(Z=29)은 유저 랭킹, 오른쪽(Z=17)은 인기곡 랭킹으로 정렬
local function createKioskLeaderboard(name, position, neonColor, titleText, items)
	-- 기둥
	local post = createPart(name .. "_Post", Vector3.new(1.2, 4, 1.2), position + Vector3.new(0, 2, 0), Color3.fromRGB(50, 50, 50), Enum.Material.Metal)
	post.Orientation = Vector3.new(0, -90, 0)
	
	-- 네온 보더 (Glow 효과)
	local border = createPart(name .. "_Border", Vector3.new(12.4, 10.4, 1.2), position + Vector3.new(0, 9, 0), neonColor, Enum.Material.Neon)
	border.Orientation = Vector3.new(0, -90, 0)
	
	-- 메인 디스플레이 프레임 (Z-fighting 방지를 위해 살짝 앞으로(X+) 밀고 두껍게 제작)
	local frame = createPart(name .. "_Frame", Vector3.new(12, 10, 1.4), position + Vector3.new(0.1, 9, 0), Color3.fromRGB(20, 20, 25), Enum.Material.SmoothPlastic)
	frame.Orientation = Vector3.new(0, -90, 0)
	
	-- SurfaceGui 설정 (회전되었으므로 앞면(Front)을 바라봄 -> X 증가 방향인 우측 도로 중심을 향함)
	local sg = Instance.new("SurfaceGui")
	sg.Face = Enum.NormalId.Front
	sg.CanvasSize = Vector2.new(600, 500)
	sg.Parent = frame
	
	local main = Instance.new("Frame")
	main.Size = UDim2.new(1, 0, 1, 0)
	main.BackgroundColor3 = Color3.fromRGB(15, 12, 28)
	main.BorderSizePixel = 0
	main.Parent = sg
	
	-- 타이틀
	local title = Instance.new("TextLabel")
	title.Size = UDim2.new(1, 0, 0.18, 0)
	title.Position = UDim2.new(0, 0, 0.02, 0)
	title.BackgroundTransparency = 1
	title.Text = titleText
	title.TextColor3 = Color3.fromRGB(255, 235, 100)
	title.Font = Enum.Font.GothamBold
	title.TextSize = 24
	title.Parent = main
	
	-- 얇은 구분선
	local divider = Instance.new("Frame")
	divider.Size = UDim2.new(0.9, 0, 0, 2)
	divider.Position = UDim2.new(0.05, 0, 0.20, 0)
	divider.BackgroundColor3 = neonColor
	divider.BorderSizePixel = 0
	divider.Parent = main
	
	-- 항목 5개 배치
	for i = 1, 5 do
		local item = items[i]
		if not item then break end
		
		local yPos = 0.23 + (i - 1) * 0.15
		
		-- 랭킹 번호 및 이름 (좌측 정렬)
		local rankLbl = Instance.new("TextLabel")
		rankLbl.Name = "RankName_" .. tostring(i)
		rankLbl.Size = UDim2.new(0.6, 0, 0.12, 0)
		rankLbl.Position = UDim2.new(0.08, 0, yPos, 0)
		rankLbl.BackgroundTransparency = 1
		rankLbl.TextXAlignment = Enum.TextXAlignment.Left
		rankLbl.Text = string.format("%d.  %s", i, item.name)
		rankLbl.TextColor3 = Color3.fromRGB(240, 235, 255)
		rankLbl.Font = Enum.Font.GothamMedium
		rankLbl.TextSize = 20
		rankLbl.Parent = main
		
		-- 점수/횟수 (우측 정렬)
		local valLbl = Instance.new("TextLabel")
		valLbl.Name = "RankValue_" .. tostring(i)
		valLbl.Size = UDim2.new(0.6, 0, 0.12, 0)
		valLbl.Position = UDim2.new(0.32, 0, yPos, 0)
		valLbl.BackgroundTransparency = 1
		valLbl.TextXAlignment = Enum.TextXAlignment.Right
		valLbl.Text = item.value
		valLbl.TextColor3 = Color3.fromRGB(240, 235, 255)
		valLbl.Font = Enum.Font.GothamBold
		valLbl.TextSize = 18
		valLbl.Parent = main
		
		-- 순위에 따른 색상 특화 (1/2/3등 금/은/동)
		if i == 1 then
			rankLbl.TextColor3 = Color3.fromRGB(255, 215, 0)
			valLbl.TextColor3 = Color3.fromRGB(255, 215, 0)
		elseif i == 2 then
			rankLbl.TextColor3 = Color3.fromRGB(192, 192, 192)
			valLbl.TextColor3 = Color3.fromRGB(192, 192, 192)
		elseif i == 3 then
			rankLbl.TextColor3 = Color3.fromRGB(205, 127, 50)
			valLbl.TextColor3 = Color3.fromRGB(205, 127, 50)
		else
			valLbl.TextColor3 = neonColor
		end
	end
end

-- 1) 왼쪽: 주간 유저 랭킹 보드 (X = -45, Z = 29)
createKioskLeaderboard(
	"WeeklyUserKiosk",
	Vector3.new(-45, 0, 29),
	Color3.fromRGB(150, 80, 255), -- 네온 퍼플
	"🏆 주간 유저 랭킹 (Weekly Users)",
	{
		{ name = "NekoGamer", value = "2,845,900 XP" },
		{ name = "RobloxPro_KR", value = "2,510,400 XP" },
		{ name = "RhythmKing", value = "2,198,000 XP" },
		{ name = "Beat_Master", value = "1,850,200 XP" },
		{ name = "SoundLover_S2", value = "1,420,000 XP" }
	}
)

-- 2) 오른쪽: 주간 인기곡 랭킹 보드 (X = -45, Z = 17)
createKioskLeaderboard(
	"WeeklySongKiosk",
	Vector3.new(-45, 0, 17),
	Color3.fromRGB(0, 230, 150), -- 네온 민트/그린
	"🎵 주간 인기 곡 (Weekly Most Played)",
	{
		{ name = "Don't Cry", value = "42,910 Plays" },
		{ name = "Fun Upbeat Energetic", value = "31,850 Plays" },
		{ name = "Midnight City (Lofi)", value = "18,400 Plays" },
		{ name = "Cyberpunk Sunset", value = "12,500 Plays" },
		{ name = "Neon Beat Symphony", value = "9,200 Plays" }
	}
)

------------------------------------------------
-- 4. 1PLAYER ~ 4PLAYER 공연장 건물 생성
------------------------------------------------
local function buildVenue(name, position, neonColor, textSign)
	local vModel = Instance.new("Model")
	vModel.Name = name .. "Building"
	vModel.Parent = lobbyModel

	-- [개선 2] 솔리드 박스 대신 실제 플레이어가 걸어서 드나들 수 있는 내부가 빈(Hollow) 벽체 빌딩 구성
	local isShop = (name == "Shop" or name == "Academy")
	local width = isShop and 20 or 38
	local depth = isShop and 20 or 38
	local height = 20 -- 높이는 전 건물 통일하여 균형감 유지
	local doorWidth = isShop and 6 or 10
	local doorHeight = 12
	local wallThick = 1

	local buildingCenter = position + Vector3.new(0, - (20 - height)/2, 0)

	local wallColor = isShop and Color3.fromRGB(240, 240, 245) or Color3.fromRGB(70, 70, 75)
	local wallMaterial = isShop and Enum.Material.Marble or Enum.Material.Concrete
	local roofColor = isShop and Color3.fromRGB(35, 35, 40) or Color3.fromRGB(55, 55, 60)
	local roofMaterial = isShop and Enum.Material.SmoothPlastic or Enum.Material.Concrete

	-- 좌우 벽면
	local wallL = createPart(name .. "_WallL", Vector3.new(wallThick, height, depth), buildingCenter + Vector3.new(-width/2 + wallThick/2, 0, 0), wallColor, wallMaterial, 0, true, vModel)
	local wallR = createPart(name .. "_WallR", Vector3.new(wallThick, height, depth), buildingCenter + Vector3.new(width/2 - wallThick/2, 0, 0), wallColor, wallMaterial, 0, true, vModel)
	
	-- 후면 벽면
	local wallB = createPart(name .. "_WallB", Vector3.new(width - 2 * wallThick, height, wallThick), buildingCenter + Vector3.new(0, 0, -depth/2 + wallThick/2), wallColor, wallMaterial, 0, true, vModel)
	
	-- 천장(지붕)
	local roof = createPart(name .. "_Roof", Vector3.new(width, 1, depth), buildingCenter + Vector3.new(0, height/2, 0), roofColor, roofMaterial, 0, true, vModel)
	
	-- 정면 벽면 및 문 개구부 설정
	if isShop then
		-- 쇼윈도 유리창 (좌, 우, 상)
		createPart(name .. "_FrontL", Vector3.new((width - doorWidth)/2 - 0.2, height, 0.4), buildingCenter + Vector3.new(-width/4 - doorWidth/4, 0, depth/2 - 0.4), Color3.fromRGB(180, 230, 255), Enum.Material.Glass, 0.6, true, vModel)
		createPart(name .. "_FrontR", Vector3.new((width - doorWidth)/2 - 0.2, height, 0.4), buildingCenter + Vector3.new(width/4 + doorWidth/4, 0, depth/2 - 0.4), Color3.fromRGB(180, 230, 255), Enum.Material.Glass, 0.6, true, vModel)
		createPart(name .. "_FrontT", Vector3.new(doorWidth, height - doorHeight, 0.4), buildingCenter + Vector3.new(0, doorHeight/2, depth/2 - 0.4), Color3.fromRGB(180, 230, 255), Enum.Material.Glass, 0.6, true, vModel)
		
		-- 블랙 메탈 프레임 (기둥 및 보)
		createPart(name .. "_FrameColL", Vector3.new(0.6, height, 0.6), buildingCenter + Vector3.new(-width/2 + 0.3, 0, depth/2 - 0.3), Color3.fromRGB(30, 30, 32), Enum.Material.Metal, 0, true, vModel)
		createPart(name .. "_FrameColR", Vector3.new(0.6, height, 0.6), buildingCenter + Vector3.new(width/2 - 0.3, 0, depth/2 - 0.3), Color3.fromRGB(30, 30, 32), Enum.Material.Metal, 0, true, vModel)
		createPart(name .. "_FrameColDoorL", Vector3.new(0.6, height, 0.6), buildingCenter + Vector3.new(-doorWidth/2, 0, depth/2 - 0.3), Color3.fromRGB(30, 30, 32), Enum.Material.Metal, 0, true, vModel)
		createPart(name .. "_FrameColDoorR", Vector3.new(0.6, height, 0.6), buildingCenter + Vector3.new(doorWidth/2, 0, depth/2 - 0.3), Color3.fromRGB(30, 30, 32), Enum.Material.Metal, 0, true, vModel)
		createPart(name .. "_FrameBeamT", Vector3.new(width, 0.6, 0.6), buildingCenter + Vector3.new(0, height/2, depth/2 - 0.3), Color3.fromRGB(30, 30, 32), Enum.Material.Metal, 0, true, vModel)
		createPart(name .. "_FrameBeamDoorT", Vector3.new(doorWidth, 0.6, 0.6), buildingCenter + Vector3.new(0, -height/2 + doorHeight, depth/2 - 0.3), Color3.fromRGB(30, 30, 32), Enum.Material.Metal, 0, true, vModel)

		-- 문짝 (슬라이딩 오픈된 유리문 2개)
		local gapWidth = 2.4
		local doorPartWidth = doorWidth/2 - gapWidth/2
		local doorL = createPart(name .. "_GlassDoorL", Vector3.new(doorPartWidth, doorHeight, 0.2), buildingCenter + Vector3.new(-gapWidth/2 - doorPartWidth/2, -height/2 + doorHeight/2, depth/2 - 0.4), Color3.fromRGB(200, 240, 255), Enum.Material.Glass, 0.4, true, vModel)
		local doorR = createPart(name .. "_GlassDoorR", Vector3.new(doorPartWidth, doorHeight, 0.2), buildingCenter + Vector3.new(gapWidth/2 + doorPartWidth/2, -height/2 + doorHeight/2, depth/2 - 0.4), Color3.fromRGB(200, 240, 255), Enum.Material.Glass, 0.4, true, vModel)

		-- 골드 문 손잡이
		createPart(name .. "_DoorHandleL", Vector3.new(0.1, 3, 0.2), buildingCenter + Vector3.new(-gapWidth/2 - 0.1, -height/2 + doorHeight/2, depth/2 - 0.2), Color3.fromRGB(255, 215, 0), Enum.Material.Metal, 0, true, vModel)
		createPart(name .. "_DoorHandleR", Vector3.new(0.1, 3, 0.2), buildingCenter + Vector3.new(gapWidth/2 + 0.1, -height/2 + doorHeight/2, depth/2 - 0.2), Color3.fromRGB(255, 215, 0), Enum.Material.Metal, 0, true, vModel)
	else
		-- 일반 공연장 정면 벽면
		createPart(name .. "_FrontL", Vector3.new((width - doorWidth)/2, height, wallThick), buildingCenter + Vector3.new(-width/4 - doorWidth/4, 0, depth/2 - wallThick/2), Color3.fromRGB(70, 70, 75), Enum.Material.Concrete, 0, true, vModel)
		createPart(name .. "_FrontR", Vector3.new((width - doorWidth)/2, height, wallThick), buildingCenter + Vector3.new(width/4 + doorWidth/4, 0, depth/2 - wallThick/2), Color3.fromRGB(70, 70, 75), Enum.Material.Concrete, 0, true, vModel)
		createPart(name .. "_FrontT", Vector3.new(doorWidth, height - doorHeight, wallThick), buildingCenter + Vector3.new(0, doorHeight/2, depth/2 - wallThick/2), Color3.fromRGB(70, 70, 75), Enum.Material.Concrete, 0, true, vModel)
	end
	
	-- [개선 2] 문 입구가 어디인지 한눈에 알 수 있도록 문 테두리에 밝은 네온 아치 조명 프레임 추가
	local doorNeonL = createPart(name .. "_DoorNeonL", Vector3.new(0.6, doorHeight, 1.2), buildingCenter + Vector3.new(-doorWidth/2, -height/2 + doorHeight/2, depth/2 + 0.1), neonColor, Enum.Material.Neon, 0, true, vModel)
	local doorNeonR = createPart(name .. "_DoorNeonR", Vector3.new(0.6, doorHeight, 1.2), buildingCenter + Vector3.new(doorWidth/2, -height/2 + doorHeight/2, depth/2 + 0.1), neonColor, Enum.Material.Neon, 0, true, vModel)
	local doorNeonT = createPart(name .. "_DoorNeonT", Vector3.new(doorWidth + 0.6, 0.6, 1.2), buildingCenter + Vector3.new(0, -height/2 + doorHeight, depth/2 + 0.1), neonColor, Enum.Material.Neon, 0, true, vModel)
	
	-- 상단 네온 표지판 테두리
	local signWidth = isShop and 10 or 16
	local signHeight = isShop and 2.5 or 4
	local signFrame = createPart(name .. "_SignFrame", Vector3.new(signWidth, signHeight, 1.5), buildingCenter + Vector3.new(0, height/2 + signHeight/2 - 0.5, depth/2 - 0.3), Color3.fromRGB(15, 12, 28), Enum.Material.SmoothPlastic, 0, true, vModel)
	local neonBorder = createPart(name .. "_NeonBorder", Vector3.new(signWidth + 1.2, signHeight + 0.8, 0.5), buildingCenter + Vector3.new(0, height/2 + signHeight/2 - 0.5, depth/2 - 0.8), neonColor, Enum.Material.Neon, 0, true, vModel)

	-- 표지판 텍스트 UI (도로를 걸어오면서 정면에서 볼 수 있도록 Face를 Back으로 설정)
	local signSg = Instance.new("SurfaceGui")
	signSg.Face = Enum.NormalId.Back -- Front에서 Back으로 수정 (바깥쪽에서 볼 수 있도록 함)
	signSg.CanvasSize = Vector2.new(800, 200) -- 가로형 해상도 설정
	signSg.Parent = signFrame
	
	local signLbl = Instance.new("TextLabel")
	signLbl.Size = UDim2.new(1, 0, 1, 0)
	signLbl.BackgroundTransparency = 1
	signLbl.Text = textSign
	signLbl.TextColor3 = neonColor
	signLbl.Font = Enum.Font.GothamBold
	signLbl.TextScaled = true -- 텍스트가 표지판에 꽉 차고 가장 크게 보이도록 자동 크기조절 적용
	signLbl.Parent = signSg

	------------------------------------------------
	-- 공연장 내부 무대 및 악기 세트 구현
	------------------------------------------------
	if not isShop then
		-- 1. 무대 단상 (WoodPlanks 재질, 짙은 갈색, 아바타 어깨 높이인 5스터드로 상향)
		local stage = createPart(name .. "_Stage", Vector3.new(34, 5, 10), position + Vector3.new(0, -7.5, -13), Color3.fromRGB(75, 50, 40), Enum.Material.WoodPlanks, 0, true, vModel)
		
		-- 2. 메인 스피커 (좌우 2개 배치, 스피커는 무대 옆 바닥에 그대로 세워둠)
		local speakerL = createPart(name .. "_SpeakerL", Vector3.new(3, 9, 3), position + Vector3.new(-15, -5.5, -10), Color3.fromRGB(20, 20, 20), Enum.Material.SmoothPlastic, 0, true, vModel)
		local speakerR = createPart(name .. "_SpeakerR", Vector3.new(3, 9, 3), position + Vector3.new(15, -5.5, -10), Color3.fromRGB(20, 20, 20), Enum.Material.SmoothPlastic, 0, true, vModel)
		
		local speakerGrillL = createPart(name .. "_SpeakerGrillL", Vector3.new(2.8, 8.6, 0.1), position + Vector3.new(-15, -5.5, -8.45), Color3.fromRGB(60, 60, 60), Enum.Material.Fabric, 0, true, vModel)
		local speakerGrillR = createPart(name .. "_SpeakerGrillR", Vector3.new(2.8, 8.6, 0.1), position + Vector3.new(15, -5.5, -8.45), Color3.fromRGB(60, 60, 60), Enum.Material.Fabric, 0, true, vModel)
	
		-- 3. 드럼 세트 (무대 위 배치로 Y축 3스터드씩 상향)
		-- 베이스 드럼 (눕혀진 실린더)
		local bassDrum = createPart(name .. "_BassDrum", Vector3.new(3, 4, 4), position + Vector3.new(0, -3, -15), Color3.fromRGB(15, 15, 15), Enum.Material.SmoothPlastic, 0, true, vModel)
		bassDrum.Shape = Enum.PartType.Cylinder
		bassDrum.Orientation = Vector3.new(0, 90, 0)
		
		local drumSkin = createPart(name .. "_DrumSkin", Vector3.new(0.1, 3.8, 3.8), position + Vector3.new(0, -3, -13.45), Color3.fromRGB(240, 240, 240), Enum.Material.SmoothPlastic, 0, true, vModel)
		drumSkin.Shape = Enum.PartType.Cylinder
		drumSkin.Orientation = Vector3.new(0, 90, 0)
		
		-- 스네어 드럼 (스탠드 + 헤드)
		local snareStand = createPart(name .. "_SnareStand", Vector3.new(0.2, 2.5, 0.2), position + Vector3.new(-3.5, -3.75, -13), Color3.fromRGB(60, 60, 60), Enum.Material.Metal, 0, true, vModel)
		local snare = createPart(name .. "_Snare", Vector3.new(1, 2.2, 2.2), position + Vector3.new(-3.5, -2.5, -13), Color3.fromRGB(180, 40, 50), Enum.Material.SmoothPlastic, 0, true, vModel)
		snare.Shape = Enum.PartType.Cylinder
		snare.Orientation = Vector3.new(0, 0, 90) -- 세로형 실린더
		
		-- 심벌즈 2개
		local cymbalStandL = createPart(name .. "_CymbalStandL", Vector3.new(0.15, 4.5, 0.15), position + Vector3.new(-4.5, -2.75, -15.5), Color3.fromRGB(60, 60, 60), Enum.Material.Metal, 0, true, vModel)
		local cymbalL = createPart(name .. "_CymbalL", Vector3.new(0.1, 3, 3), position + Vector3.new(-4.5, -0.5, -15.5), Color3.fromRGB(230, 190, 60), Enum.Material.SmoothPlastic, 0, true, vModel)
		cymbalL.Shape = Enum.PartType.Cylinder
		cymbalL.Orientation = Vector3.new(0, 0, 90)
		
		local cymbalStandR = createPart(name .. "_CymbalStandR", Vector3.new(0.15, 4.5, 0.15), position + Vector3.new(4.5, -2.75, -15.5), Color3.fromRGB(60, 60, 60), Enum.Material.Metal, 0, true, vModel)
		local cymbalR = createPart(name .. "_CymbalR", Vector3.new(0.1, 3, 3), position + Vector3.new(4.5, -0.5, -15.5), Color3.fromRGB(230, 190, 60), Enum.Material.SmoothPlastic, 0, true, vModel)
		cymbalR.Shape = Enum.PartType.Cylinder
		cymbalR.Orientation = Vector3.new(0, 0, 90)
	
		-- 4. 키보드 (무대 위 배치로 Y축 3스터드씩 상향)
		local keysStand = createPart(name .. "_KeysStand", Vector3.new(4, 2.4, 1), position + Vector3.new(-9, -3.8, -13), Color3.fromRGB(30, 30, 30), Enum.Material.Metal, 0, true, vModel)
		local keyboard = createPart(name .. "_Keyboard", Vector3.new(5, 0.3, 1.2), position + Vector3.new(-9, -2.45, -13), Color3.fromRGB(15, 15, 15), Enum.Material.SmoothPlastic, 0, true, vModel)
		local keysWhite = createPart(name .. "_KeysWhite", Vector3.new(4.8, 0.05, 0.6), position + Vector3.new(-9, -2.28, -12.7), Color3.fromRGB(245, 245, 245), Enum.Material.SmoothPlastic, 0, true, vModel)
	
		-- 5. 기타 앰프 & 베이스 앰프 (무대 위 배치로 Y축 3스터드씩 상향)
		-- 기타 앰프
		local gAmp = createPart(name .. "_GuitarAmp", Vector3.new(3, 3.5, 2.5), position + Vector3.new(8, -3.25, -15), Color3.fromRGB(20, 20, 20), Enum.Material.SmoothPlastic, 0, true, vModel)
		local gAmpGrill = createPart(name .. "_GuitarAmpGrill", Vector3.new(2.6, 2.6, 0.1), position + Vector3.new(8, -3.5, -13.7), Color3.fromRGB(80, 80, 80), Enum.Material.Fabric, 0, true, vModel)
		
		-- 베이스 앰프 (더 큰 캐비닛 + 헤드 세트)
		local bAmpCabinet = createPart(name .. "_BassAmpCab", Vector3.new(3.2, 4, 2.8), position + Vector3.new(12, -3, -15), Color3.fromRGB(25, 25, 25), Enum.Material.SmoothPlastic, 0, true, vModel)
		local bAmpGrill = createPart(name .. "_BassAmpGrill", Vector3.new(2.8, 3.2, 0.1), position + Vector3.new(12, -3.2, -13.55), Color3.fromRGB(50, 50, 50), Enum.Material.Fabric, 0, true, vModel)
		local bAmpHead = createPart(name .. "_BassAmpHead", Vector3.new(3, 1.2, 2.6), position + Vector3.new(12, -0.4, -15), Color3.fromRGB(15, 15, 15), Enum.Material.SmoothPlastic, 0, true, vModel)
	
		-- 6. 스탠드 위의 기타와 베이스 (무대 위 배치로 Y축 3스터드씩 상향)
		-- 일렉기타 (빨간색)
		local gStand = createPart(name .. "_GuitarStand", Vector3.new(1, 4, 1), position + Vector3.new(5.5, -3, -12), Color3.fromRGB(30, 30, 30), Enum.Material.Metal, 0, true, vModel)
		local gBody = createPart(name .. "_GuitarBody", Vector3.new(1.8, 2.5, 0.3), position + Vector3.new(5.5, -2.5, -12), Color3.fromRGB(200, 30, 30), Enum.Material.SmoothPlastic, 0, false, vModel)
		local gNeck = createPart(name .. "_GuitarNeck", Vector3.new(0.3, 3.5, 0.2), position + Vector3.new(5.5, -0.2, -12), Color3.fromRGB(150, 110, 80), Enum.Material.Wood, 0, false, vModel)
		
		-- 베이스기타 (파란색)
		local bStand = createPart(name .. "_BassStand", Vector3.new(1, 4, 1), position + Vector3.new(14.5, -3, -12), Color3.fromRGB(30, 30, 30), Enum.Material.Metal, 0, true, vModel)
		local bBody = createPart(name .. "_BassBody", Vector3.new(1.8, 2.5, 0.3), position + Vector3.new(14.5, -2.5, -12), Color3.fromRGB(30, 80, 200), Enum.Material.SmoothPlastic, 0, false, vModel)
		local bNeck = createPart(name .. "_BassNeck", Vector3.new(0.3, 3.5, 0.2), position + Vector3.new(14.5, -0.2, -12), Color3.fromRGB(150, 110, 80), Enum.Material.Wood, 0, false, vModel)
	
		-- 7. 무대 핀 조명 (천장에서 컬러 스폿라이트로 무대 투사)
		local function createStagePinLight(offset, lightColor, lightName)
			local fixture = createPart(lightName .. "_Fixture", Vector3.new(1.2, 1.5, 1.2), position + Vector3.new(offset, 9, -12), Color3.fromRGB(35, 35, 35), Enum.Material.Metal, 0, true, vModel)
			fixture.Shape = Enum.PartType.Cylinder
			fixture.Orientation = Vector3.new(0, 0, 90) -- 수직 실린더
			fixture.CastShadow = false
			
			local lens = createPart(lightName .. "_Lens", Vector3.new(0.1, 1.0, 1.0), position + Vector3.new(offset, 8.2, -12), lightColor, Enum.Material.Neon, 0, true, vModel)
			lens.Shape = Enum.PartType.Cylinder
			lens.Orientation = Vector3.new(0, 0, 90)
			lens.CastShadow = false
			
			local spotLight = Instance.new("SpotLight")
			spotLight.Face = Enum.NormalId.Bottom
			spotLight.Angle = 65 -- 핀 조명 조사각 상향 (45 -> 65)
			spotLight.Range = 35
			spotLight.Brightness = 15.0 -- 핀 조명 밝기 대폭 상향 (8.0 -> 15.0)
			spotLight.Color = lightColor
			spotLight.Shadows = true
			spotLight.Parent = lens
		end
	
		-- 3개의 컬러 핀조명 배치 (왼쪽 빨간색, 중앙 시그니처 네온색, 오른쪽 청록색)
		createStagePinLight(-8, Color3.fromRGB(255, 50, 50), name .. "_PinL")
		createStagePinLight(0, neonColor, name .. "_PinC")
		createStagePinLight(8, Color3.fromRGB(50, 255, 255), name .. "_PinR")
	
		-- 8. 공연장 내부 전체 조명 (천장 중앙에 전등을 추가하여 전체 가시성 개선)
		local intLightFixture = createPart(name .. "_InteriorLightFixture", Vector3.new(2, 0.2, 2), position + Vector3.new(0, 9.8, 0), Color3.fromRGB(255, 255, 255), Enum.Material.Neon, 0, true, vModel)
		intLightFixture.CastShadow = false
		
		local intLight = Instance.new("PointLight")
		intLight.Range = 35
		intLight.Brightness = 3.5 -- 내부 전체를 환히 밝히는 부드러운 점광원
		intLight.Color = Color3.fromRGB(245, 235, 220)
		intLight.Shadows = true
		intLight.Parent = intLightFixture
	
		-- 공연장 내부 원형 매치메이킹 발판 (4개 2x2 그리드 배치, 무대 구역 제외)
		local padTargetCount = tonumber(name:match("%d")) or 1
		local padOffsets = {
			Vector3.new(-8, -7.9, 0),
			Vector3.new(8, -7.9, 0),
			Vector3.new(-8, -7.9, 9),
			Vector3.new(8, -7.9, 9),
		}
		
		for p, offset in ipairs(padOffsets) do
			local padPos = position + offset
			
			-- [디자인 개선] 발판의 시각적 경계(Boundary)를 위해 쇠 테두리 정사각 베이스판 추가
			local padFrame = createPart(name .. "_PadFrame_" .. tostring(p), Vector3.new(8.2, 0.1, 8.2), padPos + Vector3.new(0, -0.05, 0), Color3.fromRGB(35, 35, 38), Enum.Material.Metal, 0, true, vModel)
			
			-- 원형 네온 발판 (베이스판 안쪽에 삽입되는 형태)
			local pad = createPart(name .. "_Pad_" .. tostring(p), Vector3.new(6.8, 0.2, 6.8), padPos, neonColor, Enum.Material.Neon, 0.3, false, vModel)
			
			-- 원형 실린더 형태 설정
			pad.Shape = Enum.PartType.Cylinder
			pad.Orientation = Vector3.new(90, 0, 0)
			
			-- 머리 위 매칭 정보 표시 BillboardGui 생성
			local bbGui = Instance.new("BillboardGui")
			bbGui.Name = "MatchmakingGui"
			bbGui.Size = UDim2.new(0, 120, 0, 50)
			bbGui.StudsOffset = Vector3.new(0, 4.5, 0)
			bbGui.Adornee = pad
			bbGui.AlwaysOnTop = false -- 벽을 뚫고 밖에서 보이는 현상 방지 (건물 내부에서만 보이도록 함)
			bbGui.Parent = pad
			
			local bbFrame = Instance.new("Frame")
			bbFrame.Size = UDim2.new(1, 0, 1, 0)
			bbFrame.BackgroundTransparency = 1
			bbFrame.Parent = bbGui
			
			local countLbl = Instance.new("TextLabel")
			countLbl.Name = "CountLabel"
			countLbl.Size = UDim2.new(1, 0, 0.6, 0)
			countLbl.BackgroundTransparency = 1
			countLbl.Text = "[ 0 / " .. tostring(padTargetCount) .. " ]"
			countLbl.TextColor3 = Color3.new(1, 1, 1)
			countLbl.Font = Enum.Font.GothamBold
			countLbl.TextSize = 16
			countLbl.Parent = bbFrame
			
			local descLbl = Instance.new("TextLabel")
			descLbl.Size = UDim2.new(1, 0, 0.4, 0)
			descLbl.Position = UDim2.new(0, 0, 0.5, 0)
			descLbl.BackgroundTransparency = 1
			descLbl.Text = "WAIT FOR MATCH"
			descLbl.TextColor3 = Color3.fromRGB(180, 180, 200)
			descLbl.Font = Enum.Font.Gotham
			descLbl.TextSize = 10
			descLbl.Parent = bbFrame
		end
	else
		local isAcademy = (name == "Academy")
		local padName = isAcademy and "AcademyPad" or "ShopPad"
		local frameName = isAcademy and "Academy_PadFrame" or "Shop_PadFrame"
		local textString = isAcademy and "STEP ON TO ACADEMY\n[ 아카데미 입장 ]" or "STEP ON TO SHOP\n[ 상점 입장 ]"
		local textColor = isAcademy and Color3.fromRGB(0, 240, 255) or Color3.fromRGB(255, 215, 0)
		
		-- 패드 생성
		local padFrame = createPart(frameName, Vector3.new(6.5, 0.1, 6.5), position + Vector3.new(0, -7.95, 0), Color3.fromRGB(35, 35, 38), Enum.Material.Metal, 0, true, vModel)
		local customPad = createPart(padName, Vector3.new(5.5, 0.2, 5.5), position + Vector3.new(0, -7.9, 0), neonColor, Enum.Material.Neon, 0.3, false, vModel)
		customPad.Shape = Enum.PartType.Cylinder
		customPad.Orientation = Vector3.new(90, 0, 0)
		
		-- 천장 중앙 전체 조명
		local intLightFixture = createPart(name .. "_InteriorLightFixture", Vector3.new(1.8, 0.2, 1.8), position + Vector3.new(0, height - 10.2, 0), Color3.fromRGB(255, 255, 255), Enum.Material.Neon, 0, true, vModel)
		intLightFixture.CastShadow = false
		local intLight = Instance.new("PointLight")
		intLight.Range = 25
		intLight.Brightness = 3.0
		intLight.Color = Color3.fromRGB(245, 235, 220)
		intLight.Shadows = true
		intLight.Parent = intLightFixture
		
		-- 머리 위 문구 BillboardGui 생성
		local bbGui = Instance.new("BillboardGui")
		bbGui.Name = isAcademy and "AcademySignGui" or "ShopSignGui"
		bbGui.Size = UDim2.new(0, 150, 0, 45)
		bbGui.StudsOffset = Vector3.new(0, 5.0, 0)
		bbGui.Adornee = customPad
		bbGui.AlwaysOnTop = false
		bbGui.Parent = customPad
		
		local bbFrame = Instance.new("Frame")
		bbFrame.Size = UDim2.new(1, 0, 1, 0)
		bbFrame.BackgroundTransparency = 1
		bbFrame.Parent = bbGui
		
		local textLbl = Instance.new("TextLabel")
		textLbl.Size = UDim2.new(1, 0, 1, 0)
		textLbl.BackgroundTransparency = 1
		textLbl.Text = textString
		textLbl.TextColor3 = textColor
		textLbl.Font = Enum.Font.GothamBold
		textLbl.TextSize = 13
		textLbl.Parent = bbFrame
	end
end

------------------------------------------------
-- 5. 가로등 (StreetLights) 배치로 감성적인 밤거리 연출
------------------------------------------------
local function createStreetLight(position)
	local lightModel = Instance.new("Model")
	lightModel.Name = "StreetLight"
	lightModel.Parent = lobbyModel
	
	-- 가로등 기둥
	local pole = createPart("Pole", Vector3.new(0.6, 16, 0.6), position + Vector3.new(0, 8, 0), Color3.fromRGB(45, 45, 50), Enum.Material.Metal, 0, true, lightModel)
	
	-- 가로등 팔 (가로등이 도로 안쪽을 향하도록 연출)
	local armDirection = 1
	if position.X > 0 then
		armDirection = -1
	end
	local arm = createPart("Arm", Vector3.new(3, 0.4, 0.4), position + Vector3.new(armDirection * 1.2, 16, 0), Color3.fromRGB(45, 45, 50), Enum.Material.Metal, 0, true, lightModel)
	
	-- 가로등 헤드 (Neon 램프)
	local head = createPart("Head", Vector3.new(1.2, 0.4, 1.2), position + Vector3.new(armDirection * 2.4, 15.8, 0), Color3.fromRGB(255, 235, 180), Enum.Material.Neon, 0, true, lightModel)
	head.CastShadow = false -- 가로등 머리가 자기 전등빛을 가려 바닥에 그림자를 그리는 현상 차단
	
	-- 실시간 광원 (따뜻한 주황빛의 SpotLight)
	local spotLight = Instance.new("SpotLight")
	spotLight.Face = Enum.NormalId.Bottom
	spotLight.Angle = 80
	spotLight.Range = 60 -- 조명 도달 범위 대폭 상향 (45 -> 60)
	spotLight.Brightness = 15.0 -- 조명 강도 대폭 증폭 (4.5 -> 15.0)
	spotLight.Color = Color3.fromRGB(255, 215, 140) -- 따뜻한 느낌의 가로등 불빛
	spotLight.Shadows = true
	spotLight.Parent = head
end

-- 도로 좌우측을 따라 총 10개의 가로등을 일정 간격으로 배치
local lightZPositions = {-90, -45, 0, 45, 90}
for _, z in ipairs(lightZPositions) do
	createStreetLight(Vector3.new(-22, 0, z))
	createStreetLight(Vector3.new(22, 0, z))
end

-- 단 하나의 4PLAYER 메인 공연장 및 상점, 아카데미 제작
buildVenue("4PLAYER", Vector3.new(0, 8, -45), Color3.fromRGB(180, 70, 255), "CO-OP STAGE")
buildVenue("Shop", Vector3.new(55, 8, -45), Color3.fromRGB(255, 200, 0), "RHYTHM SHOP")
buildVenue("Academy", Vector3.new(-55, 8, -45), Color3.fromRGB(0, 240, 255), "BAND ACADEMY")

print("[LobbyMapCreator] Lobby Map Generated successfully!")
