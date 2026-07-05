local SongData = {}

-- 로드 가능한 모든 곡 모듈 매핑 캐시 및 모듈명 목록
local Songs = {}
local songModules = {
	DontCry = "SongData_DontCry",
	FunUpbeat = "SongData_FunUpbeat",
	Random = "SongData_Random"
}

-- 지연 로딩(Lazy Loading) 헬퍼 함수
local function getSong(songId)
	if not Songs[songId] and songModules[songId] then
		local module = script.Parent:WaitForChild(songModules[songId], 5)
		if module then
			print("[SongData] START lazy loading song module: " .. tostring(songId))
			local startTime = os.clock()
			Songs[songId] = require(module)
			local elapsed = os.clock() - startTime
			print(string.format("[SongData] FINISHED loading song module '%s' in %.4f seconds.", songId, elapsed))
		else
			warn("[SongData] Failed to find song module:", songModules[songId])
		end
	end
	return Songs[songId]
end

-- 외부에서 SongData.Songs를 직접 인덱싱할 때도 지연 로드되도록 프록시 메타테이블 설정
SongData.Songs = setmetatable({}, {
	__index = function(t, k)
		return getSong(k)
	end
})

SongData.SelectedSong = "DontCry" -- 기본 곡 지정

-- 곡 변경 함수
function SongData:SetSelectedSong(songId)
	if getSong(songId) then
		SongData.SelectedSong = songId
		print("[SongData] Active song changed to:", songId)
	else
		warn("[SongData] Invalid songId passed:", tostring(songId))
	end
end

-- 활성 노트 획득 프록시 함수
function SongData:GetActiveNotes(instrument)
	local activeSong = getSong(SongData.SelectedSong)
	if activeSong and activeSong ~= SongData then
		return activeSong:GetActiveNotes(instrument)
	end
	return {}
end

-- 인덱스 조회를 현재 선택된 곡 객체로 포워딩하는 메타테이블 설정
setmetatable(SongData, {
	__index = function(t, k)
		local activeSong = getSong(SongData.SelectedSong)
		if activeSong then
			return activeSong[k]
		end
		return nil
	end,
	__newindex = function(t, k, v)
		local activeSong = getSong(SongData.SelectedSong)
		if activeSong then
			activeSong[k] = v
		else
			rawset(t, k, v)
		end
	end
})

return SongData
