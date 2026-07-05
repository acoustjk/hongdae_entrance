local SongData = {}

-----------------------------------
-- 기본 설정
-----------------------------------
SongData.Title = "Fun Upbeat Energetic Pop Rock"
SongData.BPM = 175.0
SongData.Offset = 0
SongData.ApproachTime = 1.5
SongData.SoundId = "rbxassetid://123431421494839"
SongData.Artist = "Unknown"
SongData.License = "Royalty Free"
SongData.Source = "Roblox Rhythm"
SongData.Copyright = "Fun Upbeat Energetic Pop Rock is licensed under Public Domain / Royalty Free."
SongData.PreviewStart = 20
SongData.PreviewDuration = 8


-----------------------------------
-- 악기별 난이도 등급 (1 ~ 5)
-----------------------------------
SongData.InstrumentRatings = {
	Drum = 3,
	Guitar = 3,
	Bass = 1,
	Keyboard = 1
}

-----------------------------------
-- 판정 구간
-----------------------------------
SongData.Judgement = {
	Perfect = 0.05,
	Great   = 0.10,
	Good    = 0.18,
	Miss    = 0.30
}

-----------------------------------
-- 프리카운트(카운트다운) 정보
-----------------------------------
SongData.CountdownNotes = {
	{ time = 1.3714, note = 125, number = 4 },
	{ time = 1.7143, note = 124, number = 3 },
	{ time = 2.0571, note = 122, number = 2 },
	{ time = 2.4, note = 120, number = 1 }
}

-----------------------------------
-- 난이도 데이터 (악기 파트별)
-----------------------------------
SongData.Difficulties = {
	Difficulty5 = {
		Drum = {
			Notes = {
				{
					time = 2.7429,
					beat = 8.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 3.0857,
					beat = 9.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 3.2571,
					beat = 9.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 3.6,
					beat = 10.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 3.7714,
					beat = 10.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 4.1143,
					beat = 12.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 4.4571,
					beat = 12.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 4.6286,
					beat = 13.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 4.9714,
					beat = 14.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 5.1429,
					beat = 15.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 5.3143,
					beat = 15.5,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 5.4857,
					beat = 16.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 5.8286,
					beat = 17.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 6.0,
					beat = 17.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 6.3429,
					beat = 18.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 6.5143,
					beat = 19.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 6.8571,
					beat = 19.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 7.2,
					beat = 21.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 7.3714,
					beat = 21.4999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 7.7143,
					beat = 22.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 7.8857,
					beat = 23.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 8.2286,
					beat = 24.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 8.5714,
					beat = 24.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 8.7429,
					beat = 25.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 9.0857,
					beat = 26.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 9.2571,
					beat = 26.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 9.6,
					beat = 28.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 9.9429,
					beat = 29.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 10.1143,
					beat = 29.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 10.4571,
					beat = 30.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 10.6286,
					beat = 31.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 10.9714,
					beat = 31.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 11.3143,
					beat = 33.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 11.4857,
					beat = 33.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 11.8286,
					beat = 34.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 12.0,
					beat = 35.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 12.3429,
					beat = 36.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 12.6857,
					beat = 37.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 12.8571,
					beat = 37.4999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 13.2,
					beat = 38.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 13.3714,
					beat = 38.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 13.7143,
					beat = 40.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 14.0571,
					beat = 40.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 14.2286,
					beat = 41.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 14.5714,
					beat = 42.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 14.7429,
					beat = 43.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 15.0857,
					beat = 44.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 15.4286,
					beat = 45.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 15.6,
					beat = 45.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 15.9429,
					beat = 46.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 16.1143,
					beat = 47.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 16.4571,
					beat = 47.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 16.8,
					beat = 49.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 16.9714,
					beat = 49.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 17.3143,
					beat = 50.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 17.4857,
					beat = 51.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 17.8286,
					beat = 52.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 18.1714,
					beat = 52.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 18.3428,
					beat = 53.4999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 18.6857,
					beat = 54.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 18.8571,
					beat = 54.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 19.2,
					beat = 56.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 19.5428,
					beat = 56.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 19.7143,
					beat = 57.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 20.0571,
					beat = 58.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 20.2286,
					beat = 59.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 20.5714,
					beat = 59.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 20.9143,
					beat = 61.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 21.0857,
					beat = 61.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 21.4286,
					beat = 62.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 21.6,
					beat = 63.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 21.9428,
					beat = 63.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 22.2857,
					beat = 65.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 22.4571,
					beat = 65.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 22.8,
					beat = 66.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 22.9714,
					beat = 66.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 23.3143,
					beat = 68.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 23.6571,
					beat = 68.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 23.8286,
					beat = 69.5001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 24.1714,
					beat = 70.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 24.3428,
					beat = 70.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 24.6857,
					beat = 72.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 25.0286,
					beat = 73.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 25.2,
					beat = 73.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 25.5428,
					beat = 74.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 25.7143,
					beat = 75.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 26.0571,
					beat = 75.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 26.4,
					beat = 77.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 26.5714,
					beat = 77.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 26.9143,
					beat = 78.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 27.0857,
					beat = 79.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 27.4286,
					beat = 80.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 27.7714,
					beat = 81.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 27.9428,
					beat = 81.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 28.2857,
					beat = 82.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 28.4571,
					beat = 82.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 28.8,
					beat = 84.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 28.8,
					beat = 84.0,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 28.9714,
					beat = 84.5,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 29.1428,
					beat = 84.9999,
					lane = 2,
					note = 50,
					velocity = 113
				},
				{
					time = 29.3143,
					beat = 85.5001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 29.3143,
					beat = 85.5001,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 29.4857,
					beat = 86.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 29.6571,
					beat = 86.4999,
					lane = 2,
					note = 50,
					velocity = 113
				},
				{
					time = 29.8286,
					beat = 87.0001,
					lane = 2,
					note = 50,
					velocity = 113
				},
				{
					time = 29.8286,
					beat = 87.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 30.0,
					beat = 87.5,
					lane = 2,
					note = 50,
					velocity = 113
				},
				{
					time = 30.0,
					beat = 87.5,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 30.1714,
					beat = 88.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 30.1714,
					beat = 88.0,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 30.5143,
					beat = 89.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 30.6857,
					beat = 89.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 31.0286,
					beat = 90.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 31.2,
					beat = 91.0,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 31.2,
					beat = 91.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 31.5428,
					beat = 91.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 31.5428,
					beat = 91.9999,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 31.8857,
					beat = 93.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 32.0571,
					beat = 93.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 32.4,
					beat = 94.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 32.5714,
					beat = 95.0,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 32.5714,
					beat = 95.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 32.9143,
					beat = 96.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 32.9143,
					beat = 96.0001,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 33.2571,
					beat = 96.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 33.4286,
					beat = 97.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 33.7714,
					beat = 98.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 33.9428,
					beat = 98.9999,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 33.9428,
					beat = 98.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 34.2857,
					beat = 100.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 34.2857,
					beat = 100.0,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 34.4571,
					beat = 100.4999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 34.6286,
					beat = 101.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 34.8,
					beat = 101.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 34.9714,
					beat = 102.0,
					lane = 2,
					note = 50,
					velocity = 107
				},
				{
					time = 35.1428,
					beat = 102.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 35.3143,
					beat = 103.0001,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 35.3143,
					beat = 103.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 35.6571,
					beat = 103.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 35.6571,
					beat = 103.9999,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 36.0,
					beat = 105.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 36.1714,
					beat = 105.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 36.5143,
					beat = 106.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 36.6857,
					beat = 107.0,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 36.6857,
					beat = 107.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 37.0286,
					beat = 108.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 37.0286,
					beat = 108.0001,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 37.3714,
					beat = 109.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 37.5428,
					beat = 109.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 37.8857,
					beat = 110.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 38.0571,
					beat = 110.9999,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 38.0571,
					beat = 110.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 38.4,
					beat = 112.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 38.4,
					beat = 112.0,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 38.7428,
					beat = 112.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 38.9143,
					beat = 113.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 39.2571,
					beat = 114.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 39.4286,
					beat = 115.0001,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 39.4286,
					beat = 115.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 39.7714,
					beat = 116.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 39.7714,
					beat = 116.0,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 39.9428,
					beat = 116.4999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 40.1143,
					beat = 117.0001,
					lane = 2,
					note = 50,
					velocity = 113
				},
				{
					time = 40.2857,
					beat = 117.5,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 40.2857,
					beat = 117.5,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 40.4571,
					beat = 117.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 40.6286,
					beat = 118.5001,
					lane = 2,
					note = 50,
					velocity = 113
				},
				{
					time = 40.8,
					beat = 119.0,
					lane = 2,
					note = 50,
					velocity = 113
				},
				{
					time = 40.8,
					beat = 119.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 40.9714,
					beat = 119.5,
					lane = 2,
					note = 50,
					velocity = 113
				},
				{
					time = 40.9714,
					beat = 119.5,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 41.1428,
					beat = 119.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 41.1428,
					beat = 119.9999,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 41.4857,
					beat = 121.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 41.6571,
					beat = 121.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 42.0,
					beat = 122.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 42.1714,
					beat = 123.0,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 42.1714,
					beat = 123.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 42.5143,
					beat = 124.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 42.5143,
					beat = 124.0001,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 42.8571,
					beat = 124.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 43.0286,
					beat = 125.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 43.3714,
					beat = 126.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 43.5428,
					beat = 126.9999,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 43.5428,
					beat = 126.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 43.8857,
					beat = 128.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 43.8857,
					beat = 128.0,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 44.2286,
					beat = 129.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 44.4,
					beat = 129.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 44.7428,
					beat = 130.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 44.9143,
					beat = 131.0001,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 44.9143,
					beat = 131.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 45.2571,
					beat = 131.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 45.2571,
					beat = 131.9999,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 45.4286,
					beat = 132.5001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 45.6,
					beat = 133.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 45.7714,
					beat = 133.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 45.9428,
					beat = 133.9999,
					lane = 2,
					note = 50,
					velocity = 107
				},
				{
					time = 46.1143,
					beat = 134.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 46.2857,
					beat = 135.0,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 46.2857,
					beat = 135.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 46.6286,
					beat = 136.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 46.6286,
					beat = 136.0001,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 46.9714,
					beat = 137.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 47.1428,
					beat = 137.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 47.4857,
					beat = 138.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 47.6571,
					beat = 138.9999,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 47.6571,
					beat = 138.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 48.0,
					beat = 140.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 48.0,
					beat = 140.0001,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 48.3428,
					beat = 140.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 48.5143,
					beat = 141.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 48.8571,
					beat = 142.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 49.0286,
					beat = 143.0001,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 49.0286,
					beat = 143.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 49.3714,
					beat = 144.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 49.3714,
					beat = 144.0,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 49.7143,
					beat = 145.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 49.8857,
					beat = 145.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 50.2286,
					beat = 146.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 50.4,
					beat = 147.0001,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 50.4,
					beat = 147.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 50.7428,
					beat = 147.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 50.7428,
					beat = 147.9999,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 50.9143,
					beat = 148.5001,
					lane = 2,
					note = 50,
					velocity = 122
				},
				{
					time = 51.0857,
					beat = 149.0,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 51.0857,
					beat = 149.0,
					lane = 4,
					note = 53,
					velocity = 113
				},
				{
					time = 51.2571,
					beat = 149.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 51.4286,
					beat = 150.0001,
					lane = 3,
					note = 52,
					velocity = 107
				},
				{
					time = 51.6,
					beat = 150.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 51.7714,
					beat = 151.0,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 51.7714,
					beat = 151.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 51.9428,
					beat = 151.4999,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 51.9428,
					beat = 151.4999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 52.1143,
					beat = 152.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 52.4571,
					beat = 152.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 52.6285,
					beat = 153.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 52.9714,
					beat = 154.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 53.1428,
					beat = 154.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 53.4857,
					beat = 156.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 53.8285,
					beat = 156.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 54.0,
					beat = 157.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 54.3428,
					beat = 158.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 54.5143,
					beat = 159.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 54.8571,
					beat = 159.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 55.2,
					beat = 161.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 55.3714,
					beat = 161.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 55.7143,
					beat = 162.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 55.8857,
					beat = 163.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 56.2285,
					beat = 163.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 56.5714,
					beat = 165.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 56.7428,
					beat = 165.4999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 57.0857,
					beat = 166.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 57.2571,
					beat = 166.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 57.6,
					beat = 168.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 57.9428,
					beat = 168.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 58.1143,
					beat = 169.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 58.4571,
					beat = 170.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 58.6285,
					beat = 170.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 58.9714,
					beat = 172.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 59.3143,
					beat = 173.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 59.4857,
					beat = 173.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 59.8285,
					beat = 174.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 60.0,
					beat = 175.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 60.3428,
					beat = 175.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 60.6857,
					beat = 177.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 60.8571,
					beat = 177.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 61.2,
					beat = 178.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 61.3714,
					beat = 179.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 62.4,
					beat = 182.0001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 62.5714,
					beat = 182.5,
					lane = 2,
					note = 50,
					velocity = 115
				},
				{
					time = 62.5714,
					beat = 182.5,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 62.7428,
					beat = 182.9999,
					lane = 2,
					note = 50,
					velocity = 115
				},
				{
					time = 62.7428,
					beat = 182.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 62.9143,
					beat = 183.5001,
					lane = 2,
					note = 50,
					velocity = 115
				},
				{
					time = 62.9143,
					beat = 183.5001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 63.0857,
					beat = 184.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 63.4285,
					beat = 184.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 63.6,
					beat = 185.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 63.9428,
					beat = 186.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 64.1143,
					beat = 187.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 64.4571,
					beat = 188.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 64.8,
					beat = 189.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 64.9714,
					beat = 189.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 65.3143,
					beat = 190.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 65.4857,
					beat = 191.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 65.8285,
					beat = 191.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 66.1714,
					beat = 193.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 66.3428,
					beat = 193.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 66.6857,
					beat = 194.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 66.8571,
					beat = 195.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 67.2,
					beat = 196.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 67.5428,
					beat = 196.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 67.7143,
					beat = 197.5001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 68.0571,
					beat = 198.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 68.2285,
					beat = 198.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 68.5714,
					beat = 200.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 68.9143,
					beat = 201.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 69.0857,
					beat = 201.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 69.4285,
					beat = 202.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 69.6,
					beat = 203.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 69.9428,
					beat = 203.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 70.2857,
					beat = 205.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 70.4571,
					beat = 205.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 70.8,
					beat = 206.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 70.9714,
					beat = 207.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 71.3143,
					beat = 208.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 71.6571,
					beat = 209.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 71.8285,
					beat = 209.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 72.1714,
					beat = 210.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 72.3428,
					beat = 210.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 72.6857,
					beat = 212.0,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 72.8571,
					beat = 212.5,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 73.0285,
					beat = 212.9999,
					lane = 2,
					note = 50,
					velocity = 113
				},
				{
					time = 73.2,
					beat = 213.5001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 73.3714,
					beat = 214.0,
					lane = 4,
					note = 53,
					velocity = 107
				},
				{
					time = 73.5428,
					beat = 214.4999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 73.7143,
					beat = 215.0001,
					lane = 2,
					note = 50,
					velocity = 115
				},
				{
					time = 73.7143,
					beat = 215.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 73.8857,
					beat = 215.5,
					lane = 2,
					note = 50,
					velocity = 115
				},
				{
					time = 73.8857,
					beat = 215.5,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 74.0571,
					beat = 216.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 74.0571,
					beat = 216.0,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 76.2857,
					beat = 222.5001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 76.4571,
					beat = 223.0,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 76.8,
					beat = 224.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 76.8,
					beat = 224.0001,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 77.1428,
					beat = 224.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 77.3143,
					beat = 225.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 77.6571,
					beat = 226.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 77.8285,
					beat = 226.9999,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 77.8285,
					beat = 226.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 78.1714,
					beat = 228.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 78.1714,
					beat = 228.0,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 78.5143,
					beat = 229.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 78.6857,
					beat = 229.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 79.0285,
					beat = 230.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 79.2,
					beat = 231.0001,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 79.2,
					beat = 231.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 79.5428,
					beat = 231.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 79.5428,
					beat = 231.9999,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 79.8857,
					beat = 233.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 80.0571,
					beat = 233.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 80.4,
					beat = 234.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 80.5714,
					beat = 235.0,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 80.5714,
					beat = 235.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 80.9143,
					beat = 236.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 80.9143,
					beat = 236.0001,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 81.0857,
					beat = 236.5001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 81.2571,
					beat = 237.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 81.4285,
					beat = 237.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 81.6,
					beat = 238.0001,
					lane = 2,
					note = 50,
					velocity = 107
				},
				{
					time = 81.7714,
					beat = 238.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 81.9428,
					beat = 238.9999,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 81.9428,
					beat = 238.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 82.2857,
					beat = 240.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 82.2857,
					beat = 240.0001,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 82.6285,
					beat = 240.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 82.8,
					beat = 241.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 83.1428,
					beat = 242.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 83.3143,
					beat = 243.0001,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 83.3143,
					beat = 243.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 83.6571,
					beat = 244.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 83.6571,
					beat = 244.0,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 84.0,
					beat = 245.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 84.1714,
					beat = 245.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 84.5143,
					beat = 246.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 84.6857,
					beat = 247.0001,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 84.6857,
					beat = 247.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 85.0285,
					beat = 247.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 85.0285,
					beat = 247.9999,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 85.3714,
					beat = 249.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 85.5428,
					beat = 249.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 85.8857,
					beat = 250.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 86.0571,
					beat = 251.0,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 86.0571,
					beat = 251.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 86.4,
					beat = 252.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 86.4,
					beat = 252.0001,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 86.5714,
					beat = 252.5,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 86.7428,
					beat = 252.9999,
					lane = 2,
					note = 50,
					velocity = 113
				},
				{
					time = 86.9142,
					beat = 253.4999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 86.9142,
					beat = 253.4999,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 87.0857,
					beat = 254.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 87.2571,
					beat = 254.5,
					lane = 2,
					note = 50,
					velocity = 113
				},
				{
					time = 87.4285,
					beat = 254.9999,
					lane = 2,
					note = 50,
					velocity = 113
				},
				{
					time = 87.4285,
					beat = 254.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 87.6,
					beat = 255.5001,
					lane = 2,
					note = 50,
					velocity = 113
				},
				{
					time = 87.6,
					beat = 255.5001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 87.7714,
					beat = 256.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 87.7714,
					beat = 256.0,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 88.1142,
					beat = 256.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 88.2857,
					beat = 257.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 88.6285,
					beat = 258.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 88.8,
					beat = 259.0001,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 88.8,
					beat = 259.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 89.1428,
					beat = 259.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 89.1428,
					beat = 259.9999,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 89.4857,
					beat = 261.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 89.6571,
					beat = 261.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 90.0,
					beat = 262.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 90.1714,
					beat = 263.0,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 90.1714,
					beat = 263.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 90.5142,
					beat = 263.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 90.5142,
					beat = 263.9999,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 90.8571,
					beat = 265.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 91.0285,
					beat = 265.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 91.3714,
					beat = 266.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 91.5428,
					beat = 266.9999,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 91.5428,
					beat = 266.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 91.8857,
					beat = 268.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 91.8857,
					beat = 268.0001,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 92.0571,
					beat = 268.5,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 92.2285,
					beat = 268.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 92.4,
					beat = 269.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 92.5714,
					beat = 270.0,
					lane = 2,
					note = 50,
					velocity = 107
				},
				{
					time = 92.7428,
					beat = 270.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 92.9142,
					beat = 270.9999,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 92.9142,
					beat = 270.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 93.2571,
					beat = 272.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 93.2571,
					beat = 272.0,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 93.6,
					beat = 273.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 93.7714,
					beat = 273.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 94.1142,
					beat = 274.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 94.2857,
					beat = 275.0001,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 94.2857,
					beat = 275.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 94.6285,
					beat = 275.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 94.6285,
					beat = 275.9999,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 94.9714,
					beat = 277.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 95.1428,
					beat = 277.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 95.4857,
					beat = 278.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 95.6571,
					beat = 279.0,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 95.6571,
					beat = 279.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 96.0,
					beat = 280.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 96.0,
					beat = 280.0001,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 96.3428,
					beat = 281.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 96.5142,
					beat = 281.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 96.8571,
					beat = 282.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 97.0285,
					beat = 282.9999,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 97.0285,
					beat = 282.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 97.3714,
					beat = 284.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 97.3714,
					beat = 284.0,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 97.5428,
					beat = 284.5,
					lane = 2,
					note = 50,
					velocity = 122
				},
				{
					time = 97.7142,
					beat = 284.9999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 97.7142,
					beat = 284.9999,
					lane = 4,
					note = 53,
					velocity = 113
				},
				{
					time = 97.8857,
					beat = 285.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 98.0571,
					beat = 286.0,
					lane = 3,
					note = 52,
					velocity = 107
				},
				{
					time = 98.2285,
					beat = 286.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 98.4,
					beat = 287.0001,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 98.4,
					beat = 287.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 98.5714,
					beat = 287.5,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 98.5714,
					beat = 287.5,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 98.7428,
					beat = 288.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 98.7428,
					beat = 288.0,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 99.0857,
					beat = 289.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 99.2571,
					beat = 289.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 99.6,
					beat = 290.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 99.7714,
					beat = 291.0,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 99.7714,
					beat = 291.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 100.1142,
					beat = 291.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 100.1142,
					beat = 291.9999,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 100.4571,
					beat = 293.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 100.6285,
					beat = 293.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 100.9714,
					beat = 294.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 101.1428,
					beat = 295.0,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 101.1428,
					beat = 295.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 101.4857,
					beat = 296.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 101.4857,
					beat = 296.0001,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 101.8285,
					beat = 296.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 102.0,
					beat = 297.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 102.3428,
					beat = 298.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 102.5142,
					beat = 298.9999,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 102.5142,
					beat = 298.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 102.8571,
					beat = 300.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 102.8571,
					beat = 300.0,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 103.0285,
					beat = 300.4999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 103.2,
					beat = 301.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 103.3714,
					beat = 301.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 103.5428,
					beat = 302.0,
					lane = 2,
					note = 50,
					velocity = 107
				},
				{
					time = 103.7142,
					beat = 302.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 103.8857,
					beat = 303.0001,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 103.8857,
					beat = 303.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 104.2285,
					beat = 303.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 104.2285,
					beat = 303.9999,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 104.5714,
					beat = 305.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 104.7428,
					beat = 305.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 105.0857,
					beat = 306.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 105.2571,
					beat = 307.0,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 105.2571,
					beat = 307.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 105.6,
					beat = 308.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 105.6,
					beat = 308.0001,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 105.9428,
					beat = 309.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 106.1142,
					beat = 309.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 106.4571,
					beat = 310.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 106.6285,
					beat = 310.9999,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 106.6285,
					beat = 310.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 106.9714,
					beat = 312.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 106.9714,
					beat = 312.0,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 107.3142,
					beat = 312.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 107.4857,
					beat = 313.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 107.8285,
					beat = 314.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 108.0,
					beat = 315.0001,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 108.0,
					beat = 315.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 108.3428,
					beat = 316.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 108.3428,
					beat = 316.0,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 108.5142,
					beat = 316.4999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 108.6857,
					beat = 317.0001,
					lane = 2,
					note = 50,
					velocity = 113
				},
				{
					time = 108.8571,
					beat = 317.5,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 108.8571,
					beat = 317.5,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 109.0285,
					beat = 317.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 109.2,
					beat = 318.5001,
					lane = 2,
					note = 50,
					velocity = 113
				},
				{
					time = 109.3714,
					beat = 319.0,
					lane = 2,
					note = 50,
					velocity = 113
				},
				{
					time = 109.3714,
					beat = 319.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 109.5428,
					beat = 319.5,
					lane = 2,
					note = 50,
					velocity = 113
				},
				{
					time = 109.5428,
					beat = 319.5,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 109.7142,
					beat = 319.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 109.7142,
					beat = 319.9999,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 110.0571,
					beat = 321.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 110.2285,
					beat = 321.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 110.5714,
					beat = 322.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 110.7428,
					beat = 323.0,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 110.7428,
					beat = 323.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 111.0857,
					beat = 324.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 111.0857,
					beat = 324.0001,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 111.4285,
					beat = 324.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 111.6,
					beat = 325.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 111.9428,
					beat = 326.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 112.1142,
					beat = 326.9999,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 112.1142,
					beat = 326.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 112.4571,
					beat = 328.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 112.4571,
					beat = 328.0,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 112.8,
					beat = 329.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 112.9714,
					beat = 329.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 113.3142,
					beat = 330.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 113.4857,
					beat = 331.0001,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 113.4857,
					beat = 331.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 113.8285,
					beat = 331.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 113.8285,
					beat = 331.9999,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 114.0,
					beat = 332.5001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 114.1714,
					beat = 333.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 114.3428,
					beat = 333.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 114.5142,
					beat = 333.9999,
					lane = 2,
					note = 50,
					velocity = 107
				},
				{
					time = 114.6857,
					beat = 334.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 114.8571,
					beat = 335.0,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 114.8571,
					beat = 335.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 115.2,
					beat = 336.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 115.2,
					beat = 336.0001,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 115.5428,
					beat = 337.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 115.7142,
					beat = 337.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 116.0571,
					beat = 338.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 116.2285,
					beat = 338.9999,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 116.2285,
					beat = 338.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 116.5714,
					beat = 340.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 116.5714,
					beat = 340.0001,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 116.9142,
					beat = 340.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 117.0857,
					beat = 341.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 117.4285,
					beat = 342.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 117.6,
					beat = 343.0001,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 117.6,
					beat = 343.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 117.9428,
					beat = 344.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 117.9428,
					beat = 344.0,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 118.2857,
					beat = 345.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 118.4571,
					beat = 345.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 118.8,
					beat = 346.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 118.9714,
					beat = 347.0001,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 118.9714,
					beat = 347.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 119.3142,
					beat = 347.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 119.3142,
					beat = 347.9999,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 119.4857,
					beat = 348.5001,
					lane = 2,
					note = 50,
					velocity = 122
				},
				{
					time = 119.6571,
					beat = 349.0,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 119.6571,
					beat = 349.0,
					lane = 4,
					note = 53,
					velocity = 113
				},
				{
					time = 119.8285,
					beat = 349.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 119.9999,
					beat = 349.9999,
					lane = 3,
					note = 52,
					velocity = 107
				},
				{
					time = 120.1714,
					beat = 350.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 120.3428,
					beat = 351.0,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 120.3428,
					beat = 351.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 120.5142,
					beat = 351.4999,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 120.5142,
					beat = 351.4999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 120.6857,
					beat = 352.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 120.6857,
					beat = 352.0001,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 121.0285,
					beat = 352.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 121.1999,
					beat = 353.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 121.5428,
					beat = 354.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 121.7142,
					beat = 354.9999,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 121.7142,
					beat = 354.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 122.0571,
					beat = 356.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 122.0571,
					beat = 356.0,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 122.3999,
					beat = 356.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 122.5714,
					beat = 357.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 122.9142,
					beat = 358.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 123.0857,
					beat = 359.0001,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 123.0857,
					beat = 359.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 123.4285,
					beat = 359.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 123.4285,
					beat = 359.9999,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 123.7714,
					beat = 361.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 123.9428,
					beat = 361.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 124.2857,
					beat = 362.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 124.4571,
					beat = 363.0,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 124.4571,
					beat = 363.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 124.7999,
					beat = 363.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 124.7999,
					beat = 363.9999,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 124.9714,
					beat = 364.5001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 125.1428,
					beat = 365.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 125.3142,
					beat = 365.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 125.4857,
					beat = 366.0001,
					lane = 2,
					note = 50,
					velocity = 107
				},
				{
					time = 125.6571,
					beat = 366.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 125.8285,
					beat = 366.9999,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 125.8285,
					beat = 366.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 126.1714,
					beat = 368.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 126.1714,
					beat = 368.0001,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 126.5142,
					beat = 368.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 126.6857,
					beat = 369.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 127.0285,
					beat = 370.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 127.1999,
					beat = 370.9999,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 127.1999,
					beat = 370.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 127.5428,
					beat = 372.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 127.5428,
					beat = 372.0,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 127.8857,
					beat = 373.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 128.0571,
					beat = 373.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 128.3999,
					beat = 374.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 128.5714,
					beat = 375.0001,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 128.5714,
					beat = 375.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 128.9142,
					beat = 375.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 129.2571,
					beat = 377.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 129.4285,
					beat = 377.4999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 129.5999,
					beat = 377.9999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 129.7714,
					beat = 378.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 129.9428,
					beat = 379.0,
					lane = 2,
					note = 50,
					velocity = 115
				},
				{
					time = 129.9428,
					beat = 379.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 130.1142,
					beat = 379.4999,
					lane = 2,
					note = 50,
					velocity = 115
				},
				{
					time = 130.1142,
					beat = 379.4999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 130.2857,
					beat = 380.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 130.6285,
					beat = 381.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 130.7999,
					beat = 381.4999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 130.9714,
					beat = 382.0001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 131.1428,
					beat = 382.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 131.3142,
					beat = 382.9999,
					lane = 2,
					note = 50,
					velocity = 115
				},
				{
					time = 131.3142,
					beat = 382.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 131.4857,
					beat = 383.5001,
					lane = 2,
					note = 50,
					velocity = 115
				},
				{
					time = 131.4857,
					beat = 383.5001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 131.6571,
					beat = 384.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 131.6571,
					beat = 384.0,
					lane = 4,
					note = 53,
					velocity = 113
				}
			}
		},
		Bass = {
			Notes = {
				{
					time = 8.2286,
					beat = 24.0001,
					lane = 1,
					note = 60,
					velocity = 109
				},
				{
					time = 8.4,
					beat = 24.5,
					lane = 1,
					note = 60,
					velocity = 87
				},
				{
					time = 8.5714,
					beat = 24.9999,
					lane = 1,
					note = 60,
					velocity = 105
				},
				{
					time = 8.7429,
					beat = 25.5001,
					lane = 1,
					note = 60,
					velocity = 89
				},
				{
					time = 9.6,
					beat = 28.0,
					lane = 3,
					note = 64,
					velocity = 109
				},
				{
					time = 9.7714,
					beat = 28.4999,
					lane = 3,
					note = 64,
					velocity = 87
				},
				{
					time = 9.9429,
					beat = 29.0001,
					lane = 3,
					note = 64,
					velocity = 105
				},
				{
					time = 10.1143,
					beat = 29.5001,
					lane = 3,
					note = 64,
					velocity = 89
				},
				{
					time = 10.9714,
					beat = 31.9999,
					lane = 2,
					note = 62,
					velocity = 109
				},
				{
					time = 11.1429,
					beat = 32.5001,
					lane = 2,
					note = 62,
					velocity = 87
				},
				{
					time = 11.3143,
					beat = 33.0001,
					lane = 2,
					note = 62,
					velocity = 105
				},
				{
					time = 11.4857,
					beat = 33.5,
					lane = 2,
					note = 62,
					velocity = 89
				},
				{
					time = 13.0286,
					beat = 38.0001,
					lane = 2,
					note = 62,
					velocity = 87
				},
				{
					time = 13.2,
					beat = 38.5,
					lane = 2,
					note = 62,
					velocity = 105
				},
				{
					time = 13.3714,
					beat = 38.9999,
					lane = 2,
					note = 62,
					velocity = 89
				},
				{
					time = 13.7143,
					beat = 40.0001,
					lane = 1,
					note = 60,
					velocity = 109
				},
				{
					time = 13.8857,
					beat = 40.5,
					lane = 1,
					note = 60,
					velocity = 87
				},
				{
					time = 14.0571,
					beat = 40.9999,
					lane = 1,
					note = 60,
					velocity = 105
				},
				{
					time = 14.2286,
					beat = 41.5001,
					lane = 1,
					note = 60,
					velocity = 89
				},
				{
					time = 15.0857,
					beat = 44.0,
					lane = 3,
					note = 64,
					velocity = 109
				},
				{
					time = 15.2571,
					beat = 44.4999,
					lane = 3,
					note = 64,
					velocity = 87
				},
				{
					time = 15.4286,
					beat = 45.0001,
					lane = 3,
					note = 64,
					velocity = 105
				},
				{
					time = 15.6,
					beat = 45.5,
					lane = 3,
					note = 64,
					velocity = 89
				},
				{
					time = 16.4571,
					beat = 47.9999,
					lane = 2,
					note = 62,
					velocity = 109
				},
				{
					time = 16.6286,
					beat = 48.5001,
					lane = 2,
					note = 62,
					velocity = 87
				},
				{
					time = 16.8,
					beat = 49.0,
					lane = 2,
					note = 62,
					velocity = 105
				},
				{
					time = 16.9714,
					beat = 49.4999,
					lane = 2,
					note = 62,
					velocity = 89
				},
				{
					time = 18.5143,
					beat = 54.0001,
					lane = 2,
					note = 62,
					velocity = 87
				},
				{
					time = 18.6857,
					beat = 54.5,
					lane = 2,
					note = 62,
					velocity = 105
				},
				{
					time = 18.8571,
					beat = 54.9999,
					lane = 2,
					note = 62,
					velocity = 89
				},
				{
					time = 19.2,
					beat = 56.0,
					lane = 3,
					note = 64,
					velocity = 87
				},
				{
					time = 19.7143,
					beat = 57.5001,
					lane = 3,
					note = 64,
					velocity = 105
				},
				{
					time = 20.5714,
					beat = 59.9999,
					lane = 1,
					note = 60,
					velocity = 87
				},
				{
					time = 20.7428,
					beat = 60.4999,
					lane = 1,
					note = 60,
					velocity = 105
				},
				{
					time = 20.9143,
					beat = 61.0001,
					lane = 1,
					note = 60,
					velocity = 87
				},
				{
					time = 21.0857,
					beat = 61.5,
					lane = 1,
					note = 60,
					velocity = 105
				},
				{
					time = 21.2571,
					beat = 61.9999,
					lane = 3,
					note = 64,
					velocity = 87
				},
				{
					time = 21.4286,
					beat = 62.5001,
					lane = 3,
					note = 64,
					velocity = 105
				},
				{
					time = 21.6,
					beat = 63.0,
					lane = 3,
					note = 64,
					velocity = 87
				},
				{
					time = 21.9428,
					beat = 63.9999,
					lane = 4,
					note = 65,
					velocity = 87
				},
				{
					time = 22.4571,
					beat = 65.4999,
					lane = 4,
					note = 65,
					velocity = 105
				},
				{
					time = 23.1428,
					beat = 67.4999,
					lane = 1,
					note = 60,
					velocity = 89
				},
				{
					time = 23.3143,
					beat = 68.0001,
					lane = 3,
					note = 64,
					velocity = 87
				},
				{
					time = 23.4857,
					beat = 68.5,
					lane = 3,
					note = 64,
					velocity = 105
				},
				{
					time = 23.6571,
					beat = 68.9999,
					lane = 3,
					note = 64,
					velocity = 87
				},
				{
					time = 23.8286,
					beat = 69.5001,
					lane = 3,
					note = 64,
					velocity = 105
				},
				{
					time = 24.0,
					beat = 70.0,
					lane = 2,
					note = 62,
					velocity = 87
				},
				{
					time = 24.1714,
					beat = 70.4999,
					lane = 2,
					note = 62,
					velocity = 105
				},
				{
					time = 24.3428,
					beat = 70.9999,
					lane = 2,
					note = 62,
					velocity = 87
				},
				{
					time = 24.6857,
					beat = 72.0,
					lane = 1,
					note = 60,
					velocity = 87
				},
				{
					time = 25.2,
					beat = 73.5,
					lane = 1,
					note = 60,
					velocity = 105
				},
				{
					time = 25.8857,
					beat = 75.5,
					lane = 2,
					note = 62,
					velocity = 89
				},
				{
					time = 26.0571,
					beat = 75.9999,
					lane = 3,
					note = 64,
					velocity = 87
				},
				{
					time = 26.2286,
					beat = 76.5001,
					lane = 3,
					note = 64,
					velocity = 105
				},
				{
					time = 26.4,
					beat = 77.0,
					lane = 3,
					note = 64,
					velocity = 87
				},
				{
					time = 26.5714,
					beat = 77.4999,
					lane = 3,
					note = 64,
					velocity = 105
				},
				{
					time = 26.7428,
					beat = 77.9999,
					lane = 4,
					note = 65,
					velocity = 87
				},
				{
					time = 26.9143,
					beat = 78.5001,
					lane = 4,
					note = 65,
					velocity = 105
				},
				{
					time = 27.0857,
					beat = 79.0,
					lane = 4,
					note = 65,
					velocity = 87
				},
				{
					time = 27.4286,
					beat = 80.0001,
					lane = 2,
					note = 62,
					velocity = 87
				},
				{
					time = 27.9428,
					beat = 81.4999,
					lane = 2,
					note = 62,
					velocity = 105
				},
				{
					time = 28.6286,
					beat = 83.5001,
					lane = 2,
					note = 62,
					velocity = 89
				},
				{
					time = 28.8,
					beat = 84.0,
					lane = 3,
					note = 64,
					velocity = 87
				},
				{
					time = 29.1428,
					beat = 84.9999,
					lane = 2,
					note = 62,
					velocity = 87
				},
				{
					time = 30.1714,
					beat = 88.0,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 30.5143,
					beat = 89.0001,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 30.6857,
					beat = 89.5,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 30.9428,
					beat = 90.2499,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 31.1143,
					beat = 90.7501,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 31.2857,
					beat = 91.25,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 31.5428,
					beat = 91.9999,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 31.8857,
					beat = 93.0,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 32.0571,
					beat = 93.4999,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 32.3143,
					beat = 94.2501,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 32.4857,
					beat = 94.75,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 32.6571,
					beat = 95.2499,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 32.9143,
					beat = 96.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 33.2571,
					beat = 96.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 33.4286,
					beat = 97.5001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 33.6857,
					beat = 98.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 33.8571,
					beat = 98.7499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 34.0286,
					beat = 99.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 34.2857,
					beat = 100.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 34.4571,
					beat = 100.4999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 34.6286,
					beat = 101.0001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 34.9714,
					beat = 102.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 35.3143,
					beat = 103.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 35.6571,
					beat = 103.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 36.0,
					beat = 105.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 36.1714,
					beat = 105.5,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 36.4286,
					beat = 106.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 36.6,
					beat = 106.75,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 36.7714,
					beat = 107.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 37.0286,
					beat = 108.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 37.3714,
					beat = 109.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 37.5428,
					beat = 109.4999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 37.8,
					beat = 110.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 37.9714,
					beat = 110.75,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 38.1428,
					beat = 111.2499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 38.4,
					beat = 112.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 38.7428,
					beat = 112.9999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 38.9143,
					beat = 113.5001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 39.1714,
					beat = 114.25,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 39.3428,
					beat = 114.7499,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 39.5143,
					beat = 115.2501,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 39.7714,
					beat = 116.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 39.9428,
					beat = 116.4999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 40.1143,
					beat = 117.0001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 40.4571,
					beat = 117.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 40.8,
					beat = 119.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 41.1428,
					beat = 119.9999,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 41.4857,
					beat = 121.0,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 41.6571,
					beat = 121.4999,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 41.9143,
					beat = 122.2501,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 42.0857,
					beat = 122.75,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 42.2571,
					beat = 123.2499,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 42.5143,
					beat = 124.0001,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 42.8571,
					beat = 124.9999,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 43.0286,
					beat = 125.5001,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 43.2857,
					beat = 126.25,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 43.4571,
					beat = 126.7499,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 43.6286,
					beat = 127.2501,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 43.8857,
					beat = 128.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 44.2286,
					beat = 129.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 44.4,
					beat = 129.5001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 44.6571,
					beat = 130.2499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 44.8286,
					beat = 130.7501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 45.0,
					beat = 131.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 45.2571,
					beat = 131.9999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 45.4286,
					beat = 132.5001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 45.6,
					beat = 133.0001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 45.9428,
					beat = 133.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 46.2857,
					beat = 135.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 46.6286,
					beat = 136.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 46.9714,
					beat = 137.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 47.1428,
					beat = 137.4999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 47.4,
					beat = 138.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 47.5714,
					beat = 138.75,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 47.7428,
					beat = 139.2499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 48.0,
					beat = 140.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 48.3428,
					beat = 140.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 48.5143,
					beat = 141.5001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 48.7714,
					beat = 142.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 48.9428,
					beat = 142.7499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 49.1143,
					beat = 143.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 49.3714,
					beat = 144.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 49.7143,
					beat = 145.0001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 49.8857,
					beat = 145.5,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 50.1428,
					beat = 146.2499,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 50.3143,
					beat = 146.7501,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 50.4857,
					beat = 147.25,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 50.7428,
					beat = 147.9999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 50.9143,
					beat = 148.5001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 51.0857,
					beat = 149.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 51.4286,
					beat = 150.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 51.7714,
					beat = 151.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 52.1143,
					beat = 152.0001,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 52.4571,
					beat = 152.9999,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 52.6285,
					beat = 153.4999,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 52.8857,
					beat = 154.25,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 53.0571,
					beat = 154.7499,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 53.2285,
					beat = 155.2499,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 53.4857,
					beat = 156.0,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 53.8285,
					beat = 156.9999,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 54.0,
					beat = 157.5001,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 54.2571,
					beat = 158.2499,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 54.4285,
					beat = 158.7499,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 54.6,
					beat = 159.2501,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 54.8571,
					beat = 159.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 55.2,
					beat = 161.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 55.3714,
					beat = 161.5,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 55.6285,
					beat = 162.2499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 55.8,
					beat = 162.7501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 55.9714,
					beat = 163.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 56.2285,
					beat = 163.9999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 56.4,
					beat = 164.5001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 56.5714,
					beat = 165.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 56.9143,
					beat = 166.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 57.2571,
					beat = 166.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 57.6,
					beat = 168.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 57.9428,
					beat = 168.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 58.1143,
					beat = 169.5001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 58.3714,
					beat = 170.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 58.5428,
					beat = 170.7499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 58.7143,
					beat = 171.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 58.9714,
					beat = 172.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 59.3143,
					beat = 173.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 59.4857,
					beat = 173.5,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 59.7428,
					beat = 174.2499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 59.9143,
					beat = 174.7501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 60.0857,
					beat = 175.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 60.3428,
					beat = 175.9999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 60.6857,
					beat = 177.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 60.8571,
					beat = 177.4999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 61.1143,
					beat = 178.2501,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 61.2857,
					beat = 178.75,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 61.4571,
					beat = 179.2499,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 61.7143,
					beat = 180.0001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 61.8857,
					beat = 180.5,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 62.0571,
					beat = 181.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 62.4,
					beat = 182.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 62.7428,
					beat = 182.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 63.0857,
					beat = 184.0,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 63.4285,
					beat = 184.9999,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 63.6,
					beat = 185.5001,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 63.8571,
					beat = 186.25,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 64.0285,
					beat = 186.7499,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 64.2,
					beat = 187.2501,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 64.4571,
					beat = 188.0,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 64.8,
					beat = 189.0001,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 64.9714,
					beat = 189.5,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 65.2285,
					beat = 190.2499,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 65.4,
					beat = 190.7501,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 65.5714,
					beat = 191.25,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 65.8285,
					beat = 191.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 66.1714,
					beat = 193.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 66.3428,
					beat = 193.4999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 66.6,
					beat = 194.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 66.7714,
					beat = 194.75,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 66.9428,
					beat = 195.2499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 67.2,
					beat = 196.0001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 67.3714,
					beat = 196.5,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 67.5428,
					beat = 196.9999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 67.8857,
					beat = 198.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 68.2285,
					beat = 198.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 68.5714,
					beat = 200.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 68.9143,
					beat = 201.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 69.0857,
					beat = 201.5,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 69.3428,
					beat = 202.2499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 69.5143,
					beat = 202.7501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 69.6857,
					beat = 203.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 69.9428,
					beat = 203.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 70.2857,
					beat = 205.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 70.4571,
					beat = 205.5,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 70.7143,
					beat = 206.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 70.8857,
					beat = 206.75,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 71.0571,
					beat = 207.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 71.3143,
					beat = 208.0001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 71.6571,
					beat = 209.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 71.8285,
					beat = 209.4999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 72.0857,
					beat = 210.25,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 72.2571,
					beat = 210.75,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 72.4285,
					beat = 211.2499,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 72.6857,
					beat = 212.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 72.8571,
					beat = 212.5,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 73.0285,
					beat = 212.9999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 73.3714,
					beat = 214.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 73.7143,
					beat = 215.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 76.8,
					beat = 224.0001,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 77.1428,
					beat = 224.9999,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 77.3143,
					beat = 225.5001,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 77.5714,
					beat = 226.25,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 77.7428,
					beat = 226.7499,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 77.9143,
					beat = 227.2501,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 78.1714,
					beat = 228.0,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 78.5143,
					beat = 229.0001,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 78.6857,
					beat = 229.5001,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 78.9428,
					beat = 230.2499,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 79.1143,
					beat = 230.7501,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 79.2857,
					beat = 231.2501,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 79.5428,
					beat = 231.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 79.8857,
					beat = 233.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 80.0571,
					beat = 233.5,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 80.3143,
					beat = 234.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 80.4857,
					beat = 234.7501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 80.6571,
					beat = 235.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 80.9143,
					beat = 236.0001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 81.0857,
					beat = 236.5001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 81.2571,
					beat = 237.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 81.6,
					beat = 238.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 81.9428,
					beat = 238.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 82.2857,
					beat = 240.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 82.6285,
					beat = 240.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 82.8,
					beat = 241.5001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 83.0571,
					beat = 242.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 83.2285,
					beat = 242.7499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 83.4,
					beat = 243.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 83.6571,
					beat = 244.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 84.0,
					beat = 245.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 84.1714,
					beat = 245.5,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 84.4285,
					beat = 246.2499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 84.6,
					beat = 246.7501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 84.7714,
					beat = 247.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 85.0285,
					beat = 247.9999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 85.3714,
					beat = 249.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 85.5428,
					beat = 249.4999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 85.8,
					beat = 250.2501,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 85.9714,
					beat = 250.75,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 86.1428,
					beat = 251.2499,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 86.4,
					beat = 252.0001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 86.5714,
					beat = 252.5,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 86.7428,
					beat = 252.9999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 87.0857,
					beat = 254.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 87.4285,
					beat = 254.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 87.7714,
					beat = 256.0,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 88.1142,
					beat = 256.9999,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 88.2857,
					beat = 257.5001,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 88.5428,
					beat = 258.2499,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 88.7142,
					beat = 258.7499,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 88.8857,
					beat = 259.2501,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 89.1428,
					beat = 259.9999,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 89.4857,
					beat = 261.0001,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 89.6571,
					beat = 261.5,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 89.9142,
					beat = 262.2499,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 90.0857,
					beat = 262.7501,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 90.2571,
					beat = 263.25,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 90.5142,
					beat = 263.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 90.8571,
					beat = 265.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 91.0285,
					beat = 265.4999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 91.2857,
					beat = 266.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 91.4571,
					beat = 266.75,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 91.6285,
					beat = 267.2499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 91.8857,
					beat = 268.0001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 92.0571,
					beat = 268.5,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 92.2285,
					beat = 268.9999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 92.5714,
					beat = 270.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 92.9142,
					beat = 270.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 93.2571,
					beat = 272.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 93.6,
					beat = 273.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 93.7714,
					beat = 273.5,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 94.0285,
					beat = 274.2499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 94.2,
					beat = 274.7501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 94.3714,
					beat = 275.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 94.6285,
					beat = 275.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 94.9714,
					beat = 277.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 95.1428,
					beat = 277.4999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 95.4,
					beat = 278.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 95.5714,
					beat = 278.75,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 95.7428,
					beat = 279.2499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 96.0,
					beat = 280.0001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 96.3428,
					beat = 281.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 96.5142,
					beat = 281.4999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 96.7714,
					beat = 282.25,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 96.9428,
					beat = 282.75,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 97.1142,
					beat = 283.2499,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 97.3714,
					beat = 284.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 97.5428,
					beat = 284.5,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 97.7142,
					beat = 284.9999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 98.0571,
					beat = 286.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 98.4,
					beat = 287.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 98.7428,
					beat = 288.0,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 99.0857,
					beat = 289.0001,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 99.2571,
					beat = 289.5,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 99.5142,
					beat = 290.2499,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 99.6857,
					beat = 290.7501,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 99.8571,
					beat = 291.25,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 100.1142,
					beat = 291.9999,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 100.4571,
					beat = 293.0,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 100.6285,
					beat = 293.4999,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 100.8857,
					beat = 294.2501,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 101.0571,
					beat = 294.75,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 101.2285,
					beat = 295.2499,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 101.4857,
					beat = 296.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 101.8285,
					beat = 296.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 102.0,
					beat = 297.5001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 102.2571,
					beat = 298.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 102.4285,
					beat = 298.7499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 102.6,
					beat = 299.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 102.8571,
					beat = 300.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 103.0285,
					beat = 300.4999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 103.2,
					beat = 301.0001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 103.5428,
					beat = 302.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 103.8857,
					beat = 303.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 104.2285,
					beat = 303.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 104.5714,
					beat = 305.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 104.7428,
					beat = 305.5,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 105.0,
					beat = 306.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 105.1714,
					beat = 306.75,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 105.3428,
					beat = 307.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 105.6,
					beat = 308.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 105.9428,
					beat = 309.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 106.1142,
					beat = 309.4999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 106.3714,
					beat = 310.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 106.5428,
					beat = 310.75,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 106.7142,
					beat = 311.2499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 106.9714,
					beat = 312.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 107.3142,
					beat = 312.9999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 107.4857,
					beat = 313.5001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 107.7428,
					beat = 314.25,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 107.9142,
					beat = 314.7499,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 108.0857,
					beat = 315.2501,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 108.3428,
					beat = 316.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 108.5142,
					beat = 316.4999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 108.6857,
					beat = 317.0001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 109.0285,
					beat = 317.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 109.3714,
					beat = 319.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 109.7142,
					beat = 319.9999,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 110.0571,
					beat = 321.0,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 110.2285,
					beat = 321.4999,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 110.4857,
					beat = 322.2501,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 110.6571,
					beat = 322.75,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 110.8285,
					beat = 323.2499,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 111.0857,
					beat = 324.0001,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 111.4285,
					beat = 324.9999,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 111.6,
					beat = 325.5001,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 111.8571,
					beat = 326.25,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 112.0285,
					beat = 326.7499,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 112.2,
					beat = 327.2501,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 112.4571,
					beat = 328.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 112.8,
					beat = 329.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 112.9714,
					beat = 329.5001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 113.2285,
					beat = 330.2499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 113.4,
					beat = 330.7501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 113.5714,
					beat = 331.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 113.8285,
					beat = 331.9999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 114.0,
					beat = 332.5001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 114.1714,
					beat = 333.0001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 114.5142,
					beat = 333.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 114.8571,
					beat = 335.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 115.2,
					beat = 336.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 115.5428,
					beat = 337.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 115.7142,
					beat = 337.4999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 115.9714,
					beat = 338.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 116.1428,
					beat = 338.75,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 116.3142,
					beat = 339.2499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 116.5714,
					beat = 340.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 116.9142,
					beat = 340.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 117.0857,
					beat = 341.5001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 117.3428,
					beat = 342.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 117.5142,
					beat = 342.7499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 117.6857,
					beat = 343.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 117.9428,
					beat = 344.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 118.2857,
					beat = 345.0001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 118.4571,
					beat = 345.5,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 118.7142,
					beat = 346.2499,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 118.8857,
					beat = 346.7501,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 119.0571,
					beat = 347.25,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 119.3142,
					beat = 347.9999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 119.4857,
					beat = 348.5001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 119.6571,
					beat = 349.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 119.9999,
					beat = 349.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 120.3428,
					beat = 351.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 120.6857,
					beat = 352.0001,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 121.0285,
					beat = 352.9999,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 121.1999,
					beat = 353.4999,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 121.4571,
					beat = 354.25,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 121.6285,
					beat = 354.7499,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 121.7999,
					beat = 355.2499,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 122.0571,
					beat = 356.0,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 122.3999,
					beat = 356.9999,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 122.5714,
					beat = 357.5001,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 122.8285,
					beat = 358.2499,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 122.9999,
					beat = 358.7499,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 123.1714,
					beat = 359.2501,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 123.4285,
					beat = 359.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 123.7714,
					beat = 361.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 123.9428,
					beat = 361.5,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 124.1999,
					beat = 362.2499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 124.3714,
					beat = 362.7501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 124.5428,
					beat = 363.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 124.7999,
					beat = 363.9999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 124.9714,
					beat = 364.5001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 125.1428,
					beat = 365.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 125.4857,
					beat = 366.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 125.8285,
					beat = 366.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 126.1714,
					beat = 368.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 126.5142,
					beat = 368.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 126.6857,
					beat = 369.5001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 126.9428,
					beat = 370.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 127.1142,
					beat = 370.7499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 127.2857,
					beat = 371.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 127.5428,
					beat = 372.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 127.8857,
					beat = 373.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 128.0571,
					beat = 373.5,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 128.3142,
					beat = 374.2499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 128.4857,
					beat = 374.7501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 128.6571,
					beat = 375.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 128.9142,
					beat = 375.9999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 129.2571,
					beat = 377.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 129.4285,
					beat = 377.4999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 129.6857,
					beat = 378.2501,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 129.8571,
					beat = 378.75,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 130.0285,
					beat = 379.2499,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 130.2857,
					beat = 380.0001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 130.4571,
					beat = 380.5,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 130.6285,
					beat = 381.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 130.9714,
					beat = 382.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 131.3142,
					beat = 382.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 131.6571,
					beat = 384.0,
					lane = 2,
					note = 62,
					velocity = 107
				}
			}
		},
		Guitar = {
			Notes = {
				{
					time = 8.2286,
					beat = 24.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 8.2286,
					beat = 24.0001,
					lane = 2,
					note = 74,
					velocity = 83
				},
				{
					time = 8.4,
					beat = 24.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 8.4,
					beat = 24.5,
					lane = 2,
					note = 74,
					velocity = 83
				},
				{
					time = 8.5714,
					beat = 24.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 8.5714,
					beat = 24.9999,
					lane = 2,
					note = 74,
					velocity = 83
				},
				{
					time = 8.7429,
					beat = 25.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 8.7429,
					beat = 25.5001,
					lane = 2,
					note = 74,
					velocity = 83
				},
				{
					time = 9.6,
					beat = 28.0,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 9.6,
					beat = 28.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 9.7714,
					beat = 28.4999,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 9.7714,
					beat = 28.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 9.9429,
					beat = 29.0001,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 9.9429,
					beat = 29.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 10.1143,
					beat = 29.5001,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 10.1143,
					beat = 29.5001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 10.9714,
					beat = 31.9999,
					lane = 2,
					note = 74,
					velocity = 107
				},
				{
					time = 10.9714,
					beat = 31.9999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 11.1429,
					beat = 32.5001,
					lane = 2,
					note = 74,
					velocity = 107
				},
				{
					time = 11.1429,
					beat = 32.5001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 11.3143,
					beat = 33.0001,
					lane = 2,
					note = 74,
					velocity = 107
				},
				{
					time = 11.3143,
					beat = 33.0001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 11.4857,
					beat = 33.5,
					lane = 2,
					note = 74,
					velocity = 107
				},
				{
					time = 11.4857,
					beat = 33.5,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 13.0286,
					beat = 38.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 13.0286,
					beat = 38.0001,
					lane = 2,
					note = 74,
					velocity = 83
				},
				{
					time = 13.2,
					beat = 38.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 13.2,
					beat = 38.5,
					lane = 2,
					note = 74,
					velocity = 83
				},
				{
					time = 13.3714,
					beat = 38.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 13.3714,
					beat = 38.9999,
					lane = 2,
					note = 74,
					velocity = 83
				},
				{
					time = 13.7143,
					beat = 40.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 13.7143,
					beat = 40.0001,
					lane = 2,
					note = 74,
					velocity = 83
				},
				{
					time = 13.8857,
					beat = 40.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 13.8857,
					beat = 40.5,
					lane = 2,
					note = 74,
					velocity = 83
				},
				{
					time = 14.0571,
					beat = 40.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 14.0571,
					beat = 40.9999,
					lane = 2,
					note = 74,
					velocity = 83
				},
				{
					time = 14.2286,
					beat = 41.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 14.2286,
					beat = 41.5001,
					lane = 2,
					note = 74,
					velocity = 83
				},
				{
					time = 15.0857,
					beat = 44.0,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 15.0857,
					beat = 44.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 15.2571,
					beat = 44.4999,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 15.2571,
					beat = 44.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 15.4286,
					beat = 45.0001,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 15.4286,
					beat = 45.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 15.6,
					beat = 45.5,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 15.6,
					beat = 45.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 16.4571,
					beat = 47.9999,
					lane = 2,
					note = 74,
					velocity = 107
				},
				{
					time = 16.4571,
					beat = 47.9999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 16.6286,
					beat = 48.5001,
					lane = 2,
					note = 74,
					velocity = 107
				},
				{
					time = 16.6286,
					beat = 48.5001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 16.8,
					beat = 49.0,
					lane = 2,
					note = 74,
					velocity = 107
				},
				{
					time = 16.8,
					beat = 49.0,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 16.9714,
					beat = 49.4999,
					lane = 2,
					note = 74,
					velocity = 107
				},
				{
					time = 16.9714,
					beat = 49.4999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 18.5143,
					beat = 54.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 18.5143,
					beat = 54.0001,
					lane = 2,
					note = 74,
					velocity = 83
				},
				{
					time = 18.6857,
					beat = 54.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 18.6857,
					beat = 54.5,
					lane = 2,
					note = 74,
					velocity = 83
				},
				{
					time = 18.8571,
					beat = 54.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 18.8571,
					beat = 54.9999,
					lane = 2,
					note = 74,
					velocity = 83
				},
				{
					time = 19.2,
					beat = 56.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 19.2,
					beat = 56.0,
					lane = 2,
					note = 74,
					velocity = 83
				},
				{
					time = 19.3714,
					beat = 56.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 19.3714,
					beat = 56.4999,
					lane = 2,
					note = 74,
					velocity = 83
				},
				{
					time = 19.5428,
					beat = 56.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 19.5428,
					beat = 56.9999,
					lane = 2,
					note = 74,
					velocity = 83
				},
				{
					time = 19.7143,
					beat = 57.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 19.7143,
					beat = 57.5001,
					lane = 2,
					note = 74,
					velocity = 83
				},
				{
					time = 20.5714,
					beat = 59.9999,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 20.5714,
					beat = 59.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 20.7428,
					beat = 60.4999,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 20.7428,
					beat = 60.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 20.9143,
					beat = 61.0001,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 20.9143,
					beat = 61.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 21.0857,
					beat = 61.5,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 21.0857,
					beat = 61.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 21.9428,
					beat = 63.9999,
					lane = 2,
					note = 74,
					velocity = 107
				},
				{
					time = 21.9428,
					beat = 63.9999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 22.1143,
					beat = 64.5001,
					lane = 2,
					note = 74,
					velocity = 107
				},
				{
					time = 22.1143,
					beat = 64.5001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 22.2857,
					beat = 65.0,
					lane = 2,
					note = 74,
					velocity = 107
				},
				{
					time = 22.2857,
					beat = 65.0,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 22.4571,
					beat = 65.4999,
					lane = 2,
					note = 74,
					velocity = 107
				},
				{
					time = 22.4571,
					beat = 65.4999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 24.0,
					beat = 70.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 24.0,
					beat = 70.0,
					lane = 2,
					note = 74,
					velocity = 83
				},
				{
					time = 24.1714,
					beat = 70.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 24.1714,
					beat = 70.4999,
					lane = 2,
					note = 74,
					velocity = 83
				},
				{
					time = 24.3428,
					beat = 70.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 24.3428,
					beat = 70.9999,
					lane = 2,
					note = 74,
					velocity = 83
				},
				{
					time = 24.6857,
					beat = 72.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 24.6857,
					beat = 72.0,
					lane = 2,
					note = 74,
					velocity = 83
				},
				{
					time = 24.8571,
					beat = 72.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 24.8571,
					beat = 72.4999,
					lane = 2,
					note = 74,
					velocity = 83
				},
				{
					time = 25.0286,
					beat = 73.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 25.0286,
					beat = 73.0001,
					lane = 2,
					note = 74,
					velocity = 83
				},
				{
					time = 25.2,
					beat = 73.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 25.2,
					beat = 73.5,
					lane = 2,
					note = 74,
					velocity = 83
				},
				{
					time = 26.0571,
					beat = 75.9999,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 26.0571,
					beat = 75.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 26.2286,
					beat = 76.5001,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 26.2286,
					beat = 76.5001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 26.4,
					beat = 77.0,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 26.4,
					beat = 77.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 26.5714,
					beat = 77.4999,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 26.5714,
					beat = 77.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 27.4286,
					beat = 80.0001,
					lane = 2,
					note = 74,
					velocity = 107
				},
				{
					time = 27.4286,
					beat = 80.0001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 27.6,
					beat = 80.5,
					lane = 2,
					note = 74,
					velocity = 107
				},
				{
					time = 27.6,
					beat = 80.5,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 27.7714,
					beat = 81.0,
					lane = 2,
					note = 74,
					velocity = 107
				},
				{
					time = 27.7714,
					beat = 81.0,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 27.9428,
					beat = 81.4999,
					lane = 2,
					note = 74,
					velocity = 107
				},
				{
					time = 27.9428,
					beat = 81.4999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 30.1714,
					beat = 88.0,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 30.1714,
					beat = 88.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 30.5143,
					beat = 89.0001,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 30.5143,
					beat = 89.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 30.6857,
					beat = 89.5,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 30.6857,
					beat = 89.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 30.9428,
					beat = 90.2499,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 30.9428,
					beat = 90.2499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 31.1143,
					beat = 90.7501,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 31.1143,
					beat = 90.7501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 31.2857,
					beat = 91.25,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 31.2857,
					beat = 91.25,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 31.5428,
					beat = 91.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 31.5428,
					beat = 91.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 31.8857,
					beat = 93.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 31.8857,
					beat = 93.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 32.0571,
					beat = 93.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 32.0571,
					beat = 93.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 32.3143,
					beat = 94.2501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 32.3143,
					beat = 94.2501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 32.4857,
					beat = 94.75,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 32.4857,
					beat = 94.75,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 32.6571,
					beat = 95.2499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 32.6571,
					beat = 95.2499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 32.9143,
					beat = 96.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 32.9143,
					beat = 96.0001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 33.2571,
					beat = 96.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 33.2571,
					beat = 96.9999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 33.4286,
					beat = 97.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 33.4286,
					beat = 97.5001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 33.6857,
					beat = 98.25,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 33.6857,
					beat = 98.25,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 33.8571,
					beat = 98.7499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 33.8571,
					beat = 98.7499,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 34.0286,
					beat = 99.2501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 34.0286,
					beat = 99.2501,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 34.2857,
					beat = 100.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 34.2857,
					beat = 100.0,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 34.4571,
					beat = 100.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 34.4571,
					beat = 100.4999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 34.6286,
					beat = 101.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 34.6286,
					beat = 101.0001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 34.9714,
					beat = 102.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 34.9714,
					beat = 102.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 35.3143,
					beat = 103.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 35.3143,
					beat = 103.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 35.6571,
					beat = 103.9999,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 35.6571,
					beat = 103.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 36.0,
					beat = 105.0,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 36.0,
					beat = 105.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 36.1714,
					beat = 105.5,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 36.1714,
					beat = 105.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 36.4286,
					beat = 106.2501,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 36.4286,
					beat = 106.2501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 36.6,
					beat = 106.75,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 36.6,
					beat = 106.75,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 36.7714,
					beat = 107.25,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 36.7714,
					beat = 107.25,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 37.0286,
					beat = 108.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 37.0286,
					beat = 108.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 37.3714,
					beat = 109.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 37.3714,
					beat = 109.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 37.5428,
					beat = 109.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 37.5428,
					beat = 109.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 37.8,
					beat = 110.25,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 37.8,
					beat = 110.25,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 37.9714,
					beat = 110.75,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 37.9714,
					beat = 110.75,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 38.1428,
					beat = 111.2499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 38.1428,
					beat = 111.2499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 38.4,
					beat = 112.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 38.4,
					beat = 112.0,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 38.7428,
					beat = 112.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 38.7428,
					beat = 112.9999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 38.9143,
					beat = 113.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 38.9143,
					beat = 113.5001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 39.1714,
					beat = 114.25,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 39.1714,
					beat = 114.25,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 39.3428,
					beat = 114.7499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 39.3428,
					beat = 114.7499,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 39.5143,
					beat = 115.2501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 39.5143,
					beat = 115.2501,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 39.7714,
					beat = 116.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 39.7714,
					beat = 116.0,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 39.9428,
					beat = 116.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 39.9428,
					beat = 116.4999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 40.1143,
					beat = 117.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 40.1143,
					beat = 117.0001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 40.4571,
					beat = 117.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 40.4571,
					beat = 117.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 40.8,
					beat = 119.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 40.8,
					beat = 119.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 41.1428,
					beat = 119.9999,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 41.1428,
					beat = 119.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 41.4857,
					beat = 121.0,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 41.4857,
					beat = 121.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 41.6571,
					beat = 121.4999,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 41.6571,
					beat = 121.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 41.9143,
					beat = 122.2501,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 41.9143,
					beat = 122.2501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 42.0857,
					beat = 122.75,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 42.0857,
					beat = 122.75,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 42.2571,
					beat = 123.2499,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 42.2571,
					beat = 123.2499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 42.5143,
					beat = 124.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 42.5143,
					beat = 124.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 42.8571,
					beat = 124.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 42.8571,
					beat = 124.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 43.0286,
					beat = 125.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 43.0286,
					beat = 125.5001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 43.2857,
					beat = 126.25,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 43.2857,
					beat = 126.25,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 43.4571,
					beat = 126.7499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 43.4571,
					beat = 126.7499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 43.6286,
					beat = 127.2501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 43.6286,
					beat = 127.2501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 43.8857,
					beat = 128.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 43.8857,
					beat = 128.0,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 44.2286,
					beat = 129.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 44.2286,
					beat = 129.0001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 44.4,
					beat = 129.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 44.4,
					beat = 129.5001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 44.6571,
					beat = 130.2499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 44.6571,
					beat = 130.2499,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 44.8286,
					beat = 130.7501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 44.8286,
					beat = 130.7501,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 45.0,
					beat = 131.2501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 45.0,
					beat = 131.2501,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 45.2571,
					beat = 131.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 45.2571,
					beat = 131.9999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 45.4286,
					beat = 132.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 45.4286,
					beat = 132.5001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 45.6,
					beat = 133.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 45.6,
					beat = 133.0001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 45.9428,
					beat = 133.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 45.9428,
					beat = 133.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 46.2857,
					beat = 135.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 46.2857,
					beat = 135.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 46.6286,
					beat = 136.0001,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 46.6286,
					beat = 136.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 46.9714,
					beat = 137.0,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 46.9714,
					beat = 137.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 47.1428,
					beat = 137.4999,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 47.1428,
					beat = 137.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 47.4,
					beat = 138.2501,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 47.4,
					beat = 138.2501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 47.5714,
					beat = 138.75,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 47.5714,
					beat = 138.75,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 47.7428,
					beat = 139.2499,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 47.7428,
					beat = 139.2499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 48.0,
					beat = 140.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 48.0,
					beat = 140.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 48.3428,
					beat = 140.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 48.3428,
					beat = 140.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 48.5143,
					beat = 141.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 48.5143,
					beat = 141.5001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 48.7714,
					beat = 142.25,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 48.7714,
					beat = 142.25,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 48.9428,
					beat = 142.7499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 48.9428,
					beat = 142.7499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 49.1143,
					beat = 143.2501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 49.1143,
					beat = 143.2501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 49.3714,
					beat = 144.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 49.3714,
					beat = 144.0,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 49.7143,
					beat = 145.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 49.7143,
					beat = 145.0001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 49.8857,
					beat = 145.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 49.8857,
					beat = 145.5,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 50.1428,
					beat = 146.2499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 50.1428,
					beat = 146.2499,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 50.3143,
					beat = 146.7501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 50.3143,
					beat = 146.7501,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 50.4857,
					beat = 147.25,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 50.4857,
					beat = 147.25,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 50.7428,
					beat = 147.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 50.7428,
					beat = 147.9999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 50.9143,
					beat = 148.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 50.9143,
					beat = 148.5001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 51.0857,
					beat = 149.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 51.0857,
					beat = 149.0,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 51.4286,
					beat = 150.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 51.4286,
					beat = 150.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 51.7714,
					beat = 151.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 51.7714,
					beat = 151.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 52.1143,
					beat = 152.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 52.1143,
					beat = 152.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 52.6285,
					beat = 153.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 52.6285,
					beat = 153.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 53.3143,
					beat = 155.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 53.3143,
					beat = 155.5001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 53.4857,
					beat = 156.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 53.4857,
					beat = 156.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 53.6571,
					beat = 156.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 53.6571,
					beat = 156.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 54.0,
					beat = 157.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 54.0,
					beat = 157.5001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 54.1714,
					beat = 158.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 54.1714,
					beat = 158.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 54.3428,
					beat = 158.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 54.3428,
					beat = 158.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 54.5143,
					beat = 159.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 54.5143,
					beat = 159.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 54.8571,
					beat = 159.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 54.8571,
					beat = 159.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 55.3714,
					beat = 161.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 55.3714,
					beat = 161.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 56.0571,
					beat = 163.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 56.0571,
					beat = 163.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 56.4,
					beat = 164.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 56.4,
					beat = 164.5001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 56.9143,
					beat = 166.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 56.9143,
					beat = 166.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 57.0857,
					beat = 166.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 57.0857,
					beat = 166.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 57.2571,
					beat = 166.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 57.2571,
					beat = 166.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 57.6,
					beat = 168.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 57.6,
					beat = 168.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 58.1143,
					beat = 169.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 58.1143,
					beat = 169.5001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 58.8,
					beat = 171.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 58.8,
					beat = 171.5001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 58.9714,
					beat = 172.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 58.9714,
					beat = 172.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 59.1428,
					beat = 172.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 59.1428,
					beat = 172.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 59.4857,
					beat = 173.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 59.4857,
					beat = 173.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 59.6571,
					beat = 173.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 59.6571,
					beat = 173.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 59.8285,
					beat = 174.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 59.8285,
					beat = 174.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 60.0,
					beat = 175.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 60.0,
					beat = 175.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 60.3428,
					beat = 175.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 60.3428,
					beat = 175.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 60.8571,
					beat = 177.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 60.8571,
					beat = 177.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 61.5428,
					beat = 179.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 61.5428,
					beat = 179.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 61.8857,
					beat = 180.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 61.8857,
					beat = 180.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 62.4,
					beat = 182.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 62.4,
					beat = 182.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 62.5714,
					beat = 182.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 62.5714,
					beat = 182.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 62.7428,
					beat = 182.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 62.7428,
					beat = 182.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 63.0857,
					beat = 184.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 63.0857,
					beat = 184.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 63.6,
					beat = 185.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 63.6,
					beat = 185.5001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 64.2857,
					beat = 187.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 64.2857,
					beat = 187.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 64.4571,
					beat = 188.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 64.4571,
					beat = 188.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 64.6285,
					beat = 188.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 64.6285,
					beat = 188.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 64.9714,
					beat = 189.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 64.9714,
					beat = 189.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 65.1428,
					beat = 189.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 65.1428,
					beat = 189.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 65.3143,
					beat = 190.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 65.3143,
					beat = 190.5001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 65.4857,
					beat = 191.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 65.4857,
					beat = 191.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 65.8285,
					beat = 191.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 65.8285,
					beat = 191.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 66.3428,
					beat = 193.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 66.3428,
					beat = 193.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 67.0285,
					beat = 195.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 67.0285,
					beat = 195.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 67.3714,
					beat = 196.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 67.3714,
					beat = 196.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 67.8857,
					beat = 198.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 67.8857,
					beat = 198.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 68.0571,
					beat = 198.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 68.0571,
					beat = 198.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 68.2285,
					beat = 198.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 68.2285,
					beat = 198.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 68.5714,
					beat = 200.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 68.5714,
					beat = 200.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 69.0857,
					beat = 201.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 69.0857,
					beat = 201.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 69.7714,
					beat = 203.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 69.7714,
					beat = 203.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 69.9428,
					beat = 203.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 69.9428,
					beat = 203.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 70.1143,
					beat = 204.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 70.1143,
					beat = 204.5001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 70.4571,
					beat = 205.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 70.4571,
					beat = 205.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 70.6285,
					beat = 205.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 70.6285,
					beat = 205.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 70.8,
					beat = 206.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 70.8,
					beat = 206.5001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 70.9714,
					beat = 207.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 70.9714,
					beat = 207.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 71.3143,
					beat = 208.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 71.3143,
					beat = 208.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 71.8285,
					beat = 209.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 71.8285,
					beat = 209.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 72.5143,
					beat = 211.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 72.5143,
					beat = 211.5001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 72.8571,
					beat = 212.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 72.8571,
					beat = 212.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 73.3714,
					beat = 214.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 73.3714,
					beat = 214.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 73.5428,
					beat = 214.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 73.5428,
					beat = 214.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 73.7143,
					beat = 215.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 73.7143,
					beat = 215.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 76.8,
					beat = 224.0001,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 76.8,
					beat = 224.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 77.1428,
					beat = 224.9999,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 77.1428,
					beat = 224.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 77.3143,
					beat = 225.5001,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 77.3143,
					beat = 225.5001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 77.5714,
					beat = 226.25,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 77.5714,
					beat = 226.25,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 77.7428,
					beat = 226.7499,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 77.7428,
					beat = 226.7499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 77.9143,
					beat = 227.2501,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 77.9143,
					beat = 227.2501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 78.1714,
					beat = 228.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 78.1714,
					beat = 228.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 78.5143,
					beat = 229.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 78.5143,
					beat = 229.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 78.6857,
					beat = 229.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 78.6857,
					beat = 229.5001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 78.9428,
					beat = 230.2499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 78.9428,
					beat = 230.2499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 79.1143,
					beat = 230.7501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 79.1143,
					beat = 230.7501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 79.2857,
					beat = 231.2501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 79.2857,
					beat = 231.2501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 79.5428,
					beat = 231.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 79.5428,
					beat = 231.9999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 79.8857,
					beat = 233.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 79.8857,
					beat = 233.0001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 80.0571,
					beat = 233.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 80.0571,
					beat = 233.5,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 80.3143,
					beat = 234.2501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 80.3143,
					beat = 234.2501,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 80.4857,
					beat = 234.7501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 80.4857,
					beat = 234.7501,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 80.6571,
					beat = 235.25,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 80.6571,
					beat = 235.25,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 80.9143,
					beat = 236.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 80.9143,
					beat = 236.0001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 81.0857,
					beat = 236.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 81.0857,
					beat = 236.5001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 81.2571,
					beat = 237.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 81.2571,
					beat = 237.0,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 81.6,
					beat = 238.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 81.6,
					beat = 238.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 81.9428,
					beat = 238.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 81.9428,
					beat = 238.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 82.2857,
					beat = 240.0001,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 82.2857,
					beat = 240.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 82.6285,
					beat = 240.9999,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 82.6285,
					beat = 240.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 82.8,
					beat = 241.5001,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 82.8,
					beat = 241.5001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 83.0571,
					beat = 242.25,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 83.0571,
					beat = 242.25,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 83.2285,
					beat = 242.7499,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 83.2285,
					beat = 242.7499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 83.4,
					beat = 243.2501,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 83.4,
					beat = 243.2501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 83.6571,
					beat = 244.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 83.6571,
					beat = 244.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 84.0,
					beat = 245.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 84.0,
					beat = 245.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 84.1714,
					beat = 245.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 84.1714,
					beat = 245.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 84.4285,
					beat = 246.2499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 84.4285,
					beat = 246.2499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 84.6,
					beat = 246.7501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 84.6,
					beat = 246.7501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 84.7714,
					beat = 247.25,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 84.7714,
					beat = 247.25,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 85.0285,
					beat = 247.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 85.0285,
					beat = 247.9999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 85.3714,
					beat = 249.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 85.3714,
					beat = 249.0,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 85.5428,
					beat = 249.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 85.5428,
					beat = 249.4999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 85.8,
					beat = 250.2501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 85.8,
					beat = 250.2501,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 85.9714,
					beat = 250.75,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 85.9714,
					beat = 250.75,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 86.1428,
					beat = 251.2499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 86.1428,
					beat = 251.2499,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 86.4,
					beat = 252.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 86.4,
					beat = 252.0001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 86.5714,
					beat = 252.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 86.5714,
					beat = 252.5,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 86.7428,
					beat = 252.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 86.7428,
					beat = 252.9999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 87.0857,
					beat = 254.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 87.0857,
					beat = 254.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 87.4285,
					beat = 254.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 87.4285,
					beat = 254.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 87.7714,
					beat = 256.0,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 87.7714,
					beat = 256.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 88.1142,
					beat = 256.9999,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 88.1142,
					beat = 256.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 88.2857,
					beat = 257.5001,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 88.2857,
					beat = 257.5001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 88.5428,
					beat = 258.2499,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 88.5428,
					beat = 258.2499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 88.7142,
					beat = 258.7499,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 88.7142,
					beat = 258.7499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 88.8857,
					beat = 259.2501,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 88.8857,
					beat = 259.2501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 89.1428,
					beat = 259.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 89.1428,
					beat = 259.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 89.4857,
					beat = 261.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 89.4857,
					beat = 261.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 89.6571,
					beat = 261.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 89.6571,
					beat = 261.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 89.9142,
					beat = 262.2499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 89.9142,
					beat = 262.2499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 90.0857,
					beat = 262.7501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 90.0857,
					beat = 262.7501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 90.2571,
					beat = 263.25,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 90.2571,
					beat = 263.25,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 90.5142,
					beat = 263.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 90.5142,
					beat = 263.9999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 90.8571,
					beat = 265.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 90.8571,
					beat = 265.0,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 91.0285,
					beat = 265.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 91.0285,
					beat = 265.4999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 91.2857,
					beat = 266.2501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 91.2857,
					beat = 266.2501,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 91.4571,
					beat = 266.75,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 91.4571,
					beat = 266.75,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 91.6285,
					beat = 267.2499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 91.6285,
					beat = 267.2499,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 91.8857,
					beat = 268.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 91.8857,
					beat = 268.0001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 92.0571,
					beat = 268.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 92.0571,
					beat = 268.5,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 92.2285,
					beat = 268.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 92.2285,
					beat = 268.9999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 92.5714,
					beat = 270.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 92.5714,
					beat = 270.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 92.9142,
					beat = 270.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 92.9142,
					beat = 270.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 93.2571,
					beat = 272.0,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 93.2571,
					beat = 272.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 93.6,
					beat = 273.0001,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 93.6,
					beat = 273.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 93.7714,
					beat = 273.5,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 93.7714,
					beat = 273.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 94.0285,
					beat = 274.2499,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 94.0285,
					beat = 274.2499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 94.2,
					beat = 274.7501,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 94.2,
					beat = 274.7501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 94.3714,
					beat = 275.25,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 94.3714,
					beat = 275.25,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 94.6285,
					beat = 275.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 94.6285,
					beat = 275.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 94.9714,
					beat = 277.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 94.9714,
					beat = 277.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 95.1428,
					beat = 277.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 95.1428,
					beat = 277.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 95.4,
					beat = 278.2501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 95.4,
					beat = 278.2501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 95.5714,
					beat = 278.75,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 95.5714,
					beat = 278.75,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 95.7428,
					beat = 279.2499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 95.7428,
					beat = 279.2499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 96.0,
					beat = 280.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 96.0,
					beat = 280.0001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 96.3428,
					beat = 281.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 96.3428,
					beat = 281.0,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 96.5142,
					beat = 281.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 96.5142,
					beat = 281.4999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 96.7714,
					beat = 282.25,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 96.7714,
					beat = 282.25,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 96.9428,
					beat = 282.75,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 96.9428,
					beat = 282.75,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 97.1142,
					beat = 283.2499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 97.1142,
					beat = 283.2499,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 97.3714,
					beat = 284.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 97.3714,
					beat = 284.0,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 97.5428,
					beat = 284.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 97.5428,
					beat = 284.5,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 97.7142,
					beat = 284.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 97.7142,
					beat = 284.9999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 98.0571,
					beat = 286.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 98.0571,
					beat = 286.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 98.4,
					beat = 287.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 98.4,
					beat = 287.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 98.7428,
					beat = 288.0,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 98.7428,
					beat = 288.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 99.0857,
					beat = 289.0001,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 99.0857,
					beat = 289.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 99.2571,
					beat = 289.5,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 99.2571,
					beat = 289.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 99.5142,
					beat = 290.2499,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 99.5142,
					beat = 290.2499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 99.6857,
					beat = 290.7501,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 99.6857,
					beat = 290.7501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 99.8571,
					beat = 291.25,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 99.8571,
					beat = 291.25,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 100.1142,
					beat = 291.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 100.1142,
					beat = 291.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 100.4571,
					beat = 293.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 100.4571,
					beat = 293.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 100.6285,
					beat = 293.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 100.6285,
					beat = 293.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 100.8857,
					beat = 294.2501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 100.8857,
					beat = 294.2501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 101.0571,
					beat = 294.75,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 101.0571,
					beat = 294.75,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 101.2285,
					beat = 295.2499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 101.2285,
					beat = 295.2499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 101.4857,
					beat = 296.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 101.4857,
					beat = 296.0001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 101.8285,
					beat = 296.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 101.8285,
					beat = 296.9999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 102.0,
					beat = 297.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 102.0,
					beat = 297.5001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 102.2571,
					beat = 298.25,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 102.2571,
					beat = 298.25,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 102.4285,
					beat = 298.7499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 102.4285,
					beat = 298.7499,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 102.6,
					beat = 299.2501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 102.6,
					beat = 299.2501,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 102.8571,
					beat = 300.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 102.8571,
					beat = 300.0,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 103.0285,
					beat = 300.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 103.0285,
					beat = 300.4999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 103.2,
					beat = 301.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 103.2,
					beat = 301.0001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 103.5428,
					beat = 302.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 103.5428,
					beat = 302.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 103.8857,
					beat = 303.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 103.8857,
					beat = 303.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 104.2285,
					beat = 303.9999,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 104.2285,
					beat = 303.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 104.5714,
					beat = 305.0,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 104.5714,
					beat = 305.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 104.7428,
					beat = 305.5,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 104.7428,
					beat = 305.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 105.0,
					beat = 306.2501,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 105.0,
					beat = 306.2501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 105.1714,
					beat = 306.75,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 105.1714,
					beat = 306.75,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 105.3428,
					beat = 307.25,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 105.3428,
					beat = 307.25,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 105.6,
					beat = 308.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 105.6,
					beat = 308.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 105.9428,
					beat = 309.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 105.9428,
					beat = 309.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 106.1142,
					beat = 309.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 106.1142,
					beat = 309.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 106.3714,
					beat = 310.25,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 106.3714,
					beat = 310.25,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 106.5428,
					beat = 310.75,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 106.5428,
					beat = 310.75,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 106.7142,
					beat = 311.2499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 106.7142,
					beat = 311.2499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 106.9714,
					beat = 312.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 106.9714,
					beat = 312.0,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 107.3142,
					beat = 312.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 107.3142,
					beat = 312.9999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 107.4857,
					beat = 313.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 107.4857,
					beat = 313.5001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 107.7428,
					beat = 314.25,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 107.7428,
					beat = 314.25,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 107.9142,
					beat = 314.7499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 107.9142,
					beat = 314.7499,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 108.0857,
					beat = 315.2501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 108.0857,
					beat = 315.2501,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 108.3428,
					beat = 316.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 108.3428,
					beat = 316.0,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 108.5142,
					beat = 316.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 108.5142,
					beat = 316.4999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 108.6857,
					beat = 317.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 108.6857,
					beat = 317.0001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 109.0285,
					beat = 317.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 109.0285,
					beat = 317.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 109.3714,
					beat = 319.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 109.3714,
					beat = 319.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 109.7142,
					beat = 319.9999,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 109.7142,
					beat = 319.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 110.0571,
					beat = 321.0,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 110.0571,
					beat = 321.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 110.2285,
					beat = 321.4999,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 110.2285,
					beat = 321.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 110.4857,
					beat = 322.2501,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 110.4857,
					beat = 322.2501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 110.6571,
					beat = 322.75,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 110.6571,
					beat = 322.75,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 110.8285,
					beat = 323.2499,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 110.8285,
					beat = 323.2499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 111.0857,
					beat = 324.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 111.0857,
					beat = 324.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 111.4285,
					beat = 324.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 111.4285,
					beat = 324.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 111.6,
					beat = 325.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 111.6,
					beat = 325.5001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 111.8571,
					beat = 326.25,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 111.8571,
					beat = 326.25,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 112.0285,
					beat = 326.7499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 112.0285,
					beat = 326.7499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 112.2,
					beat = 327.2501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 112.2,
					beat = 327.2501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 112.4571,
					beat = 328.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 112.4571,
					beat = 328.0,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 112.8,
					beat = 329.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 112.8,
					beat = 329.0001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 112.9714,
					beat = 329.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 112.9714,
					beat = 329.5001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 113.2285,
					beat = 330.2499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 113.2285,
					beat = 330.2499,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 113.4,
					beat = 330.7501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 113.4,
					beat = 330.7501,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 113.5714,
					beat = 331.2501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 113.5714,
					beat = 331.2501,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 113.8285,
					beat = 331.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 113.8285,
					beat = 331.9999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 114.0,
					beat = 332.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 114.0,
					beat = 332.5001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 114.1714,
					beat = 333.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 114.1714,
					beat = 333.0001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 114.5142,
					beat = 333.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 114.5142,
					beat = 333.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 114.8571,
					beat = 335.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 114.8571,
					beat = 335.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 115.2,
					beat = 336.0001,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 115.2,
					beat = 336.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 115.5428,
					beat = 337.0,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 115.5428,
					beat = 337.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 115.7142,
					beat = 337.4999,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 115.7142,
					beat = 337.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 115.9714,
					beat = 338.2501,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 115.9714,
					beat = 338.2501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 116.1428,
					beat = 338.75,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 116.1428,
					beat = 338.75,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 116.3142,
					beat = 339.2499,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 116.3142,
					beat = 339.2499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 116.5714,
					beat = 340.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 116.5714,
					beat = 340.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 116.9142,
					beat = 340.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 116.9142,
					beat = 340.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 117.0857,
					beat = 341.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 117.0857,
					beat = 341.5001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 117.3428,
					beat = 342.25,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 117.3428,
					beat = 342.25,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 117.5142,
					beat = 342.7499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 117.5142,
					beat = 342.7499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 117.6857,
					beat = 343.2501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 117.6857,
					beat = 343.2501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 117.9428,
					beat = 344.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 117.9428,
					beat = 344.0,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 118.2857,
					beat = 345.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 118.2857,
					beat = 345.0001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 118.4571,
					beat = 345.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 118.4571,
					beat = 345.5,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 118.7142,
					beat = 346.2499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 118.7142,
					beat = 346.2499,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 118.8857,
					beat = 346.7501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 118.8857,
					beat = 346.7501,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 119.0571,
					beat = 347.25,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 119.0571,
					beat = 347.25,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 119.3142,
					beat = 347.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 119.3142,
					beat = 347.9999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 119.4857,
					beat = 348.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 119.4857,
					beat = 348.5001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 119.6571,
					beat = 349.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 119.6571,
					beat = 349.0,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 119.9999,
					beat = 349.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 119.9999,
					beat = 349.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 120.3428,
					beat = 351.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 120.3428,
					beat = 351.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 120.6857,
					beat = 352.0001,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 120.6857,
					beat = 352.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 121.0285,
					beat = 352.9999,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 121.0285,
					beat = 352.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 121.1999,
					beat = 353.4999,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 121.1999,
					beat = 353.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 121.4571,
					beat = 354.25,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 121.4571,
					beat = 354.25,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 121.6285,
					beat = 354.7499,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 121.6285,
					beat = 354.7499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 121.7999,
					beat = 355.2499,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 121.7999,
					beat = 355.2499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 122.0571,
					beat = 356.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 122.0571,
					beat = 356.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 122.3999,
					beat = 356.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 122.3999,
					beat = 356.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 122.5714,
					beat = 357.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 122.5714,
					beat = 357.5001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 122.8285,
					beat = 358.2499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 122.8285,
					beat = 358.2499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 122.9999,
					beat = 358.7499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 122.9999,
					beat = 358.7499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 123.1714,
					beat = 359.2501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 123.1714,
					beat = 359.2501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 123.4285,
					beat = 359.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 123.4285,
					beat = 359.9999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 123.7714,
					beat = 361.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 123.7714,
					beat = 361.0001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 123.9428,
					beat = 361.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 123.9428,
					beat = 361.5,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 124.1999,
					beat = 362.2499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 124.1999,
					beat = 362.2499,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 124.3714,
					beat = 362.7501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 124.3714,
					beat = 362.7501,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 124.5428,
					beat = 363.25,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 124.5428,
					beat = 363.25,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 124.7999,
					beat = 363.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 124.7999,
					beat = 363.9999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 124.9714,
					beat = 364.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 124.9714,
					beat = 364.5001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 125.1428,
					beat = 365.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 125.1428,
					beat = 365.0,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 125.4857,
					beat = 366.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 125.4857,
					beat = 366.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 125.8285,
					beat = 366.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 125.8285,
					beat = 366.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 126.1714,
					beat = 368.0001,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 126.1714,
					beat = 368.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 126.5142,
					beat = 368.9999,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 126.5142,
					beat = 368.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 126.6857,
					beat = 369.5001,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 126.6857,
					beat = 369.5001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 126.9428,
					beat = 370.25,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 126.9428,
					beat = 370.25,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 127.1142,
					beat = 370.7499,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 127.1142,
					beat = 370.7499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 127.2857,
					beat = 371.2501,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 127.2857,
					beat = 371.2501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 127.5428,
					beat = 372.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 127.5428,
					beat = 372.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 127.8857,
					beat = 373.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 127.8857,
					beat = 373.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 128.0571,
					beat = 373.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 128.0571,
					beat = 373.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 128.3142,
					beat = 374.2499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 128.3142,
					beat = 374.2499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 128.4857,
					beat = 374.7501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 128.4857,
					beat = 374.7501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 128.6571,
					beat = 375.25,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 128.6571,
					beat = 375.25,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 128.9142,
					beat = 375.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 128.9142,
					beat = 375.9999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 129.2571,
					beat = 377.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 129.2571,
					beat = 377.0,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 129.4285,
					beat = 377.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 129.4285,
					beat = 377.4999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 129.6857,
					beat = 378.2501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 129.6857,
					beat = 378.2501,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 129.8571,
					beat = 378.75,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 129.8571,
					beat = 378.75,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 130.0285,
					beat = 379.2499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 130.0285,
					beat = 379.2499,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 130.2857,
					beat = 380.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 130.2857,
					beat = 380.0001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 130.4571,
					beat = 380.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 130.4571,
					beat = 380.5,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 130.6285,
					beat = 381.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 130.6285,
					beat = 381.0,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 130.9714,
					beat = 382.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 130.9714,
					beat = 382.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 131.3142,
					beat = 382.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 131.3142,
					beat = 382.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 131.6571,
					beat = 384.0,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 131.6571,
					beat = 384.0,
					lane = 4,
					note = 77,
					velocity = 83
				}
			}
		},
		Keyboard = {
			Notes = {
				{
					time = 2.7429,
					beat = 8.0001,
					lane = 4,
					note = 89,
					velocity = 117
				},
				{
					time = 4.1143,
					beat = 12.0,
					lane = 2,
					note = 86,
					velocity = 117
				},
				{
					time = 5.4857,
					beat = 16.0,
					lane = 3,
					note = 88,
					velocity = 117
				},
				{
					time = 8.2286,
					beat = 24.0001,
					lane = 2,
					note = 86,
					velocity = 117
				},
				{
					time = 9.6,
					beat = 28.0,
					lane = 1,
					note = 84,
					velocity = 117
				},
				{
					time = 10.9714,
					beat = 31.9999,
					lane = 4,
					note = 89,
					velocity = 117
				},
				{
					time = 13.7143,
					beat = 40.0001,
					lane = 2,
					note = 86,
					velocity = 117
				},
				{
					time = 15.0857,
					beat = 44.0,
					lane = 1,
					note = 84,
					velocity = 117
				},
				{
					time = 16.4571,
					beat = 47.9999,
					lane = 4,
					note = 89,
					velocity = 117
				},
				{
					time = 19.2,
					beat = 56.0,
					lane = 3,
					note = 88,
					velocity = 87
				},
				{
					time = 19.7143,
					beat = 57.5001,
					lane = 3,
					note = 88,
					velocity = 105
				},
				{
					time = 20.5714,
					beat = 59.9999,
					lane = 1,
					note = 84,
					velocity = 87
				},
				{
					time = 20.7428,
					beat = 60.4999,
					lane = 1,
					note = 84,
					velocity = 105
				},
				{
					time = 20.9143,
					beat = 61.0001,
					lane = 1,
					note = 84,
					velocity = 87
				},
				{
					time = 21.0857,
					beat = 61.5,
					lane = 1,
					note = 84,
					velocity = 105
				},
				{
					time = 21.2571,
					beat = 61.9999,
					lane = 3,
					note = 88,
					velocity = 87
				},
				{
					time = 21.4286,
					beat = 62.5001,
					lane = 3,
					note = 88,
					velocity = 105
				},
				{
					time = 21.6,
					beat = 63.0,
					lane = 3,
					note = 88,
					velocity = 87
				},
				{
					time = 21.9428,
					beat = 63.9999,
					lane = 4,
					note = 89,
					velocity = 87
				},
				{
					time = 22.4571,
					beat = 65.4999,
					lane = 4,
					note = 89,
					velocity = 105
				},
				{
					time = 23.1428,
					beat = 67.4999,
					lane = 1,
					note = 84,
					velocity = 89
				},
				{
					time = 23.3143,
					beat = 68.0001,
					lane = 3,
					note = 88,
					velocity = 87
				},
				{
					time = 23.4857,
					beat = 68.5,
					lane = 3,
					note = 88,
					velocity = 105
				},
				{
					time = 23.6571,
					beat = 68.9999,
					lane = 3,
					note = 88,
					velocity = 87
				},
				{
					time = 23.8286,
					beat = 69.5001,
					lane = 3,
					note = 88,
					velocity = 105
				},
				{
					time = 24.0,
					beat = 70.0,
					lane = 2,
					note = 86,
					velocity = 87
				},
				{
					time = 24.1714,
					beat = 70.4999,
					lane = 2,
					note = 86,
					velocity = 105
				},
				{
					time = 24.3428,
					beat = 70.9999,
					lane = 2,
					note = 86,
					velocity = 87
				},
				{
					time = 24.6857,
					beat = 72.0,
					lane = 1,
					note = 84,
					velocity = 87
				},
				{
					time = 25.2,
					beat = 73.5,
					lane = 1,
					note = 84,
					velocity = 105
				},
				{
					time = 25.8857,
					beat = 75.5,
					lane = 2,
					note = 86,
					velocity = 89
				},
				{
					time = 26.0571,
					beat = 75.9999,
					lane = 3,
					note = 88,
					velocity = 87
				},
				{
					time = 26.2286,
					beat = 76.5001,
					lane = 3,
					note = 88,
					velocity = 105
				},
				{
					time = 26.4,
					beat = 77.0,
					lane = 3,
					note = 88,
					velocity = 87
				},
				{
					time = 26.5714,
					beat = 77.4999,
					lane = 3,
					note = 88,
					velocity = 105
				},
				{
					time = 26.7428,
					beat = 77.9999,
					lane = 4,
					note = 89,
					velocity = 87
				},
				{
					time = 26.9143,
					beat = 78.5001,
					lane = 4,
					note = 89,
					velocity = 105
				},
				{
					time = 27.0857,
					beat = 79.0,
					lane = 4,
					note = 89,
					velocity = 87
				},
				{
					time = 27.4286,
					beat = 80.0001,
					lane = 2,
					note = 86,
					velocity = 87
				},
				{
					time = 27.9428,
					beat = 81.4999,
					lane = 2,
					note = 86,
					velocity = 105
				},
				{
					time = 28.6286,
					beat = 83.5001,
					lane = 2,
					note = 86,
					velocity = 89
				},
				{
					time = 28.8,
					beat = 84.0,
					lane = 3,
					note = 88,
					velocity = 87
				},
				{
					time = 29.1428,
					beat = 84.9999,
					lane = 2,
					note = 86,
					velocity = 87
				},
				{
					time = 30.1714,
					beat = 88.0,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 30.5143,
					beat = 89.0001,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 30.6857,
					beat = 89.5,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 30.9428,
					beat = 90.2499,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 31.1143,
					beat = 90.7501,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 31.2857,
					beat = 91.25,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 31.5428,
					beat = 91.9999,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 31.8857,
					beat = 93.0,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 32.0571,
					beat = 93.4999,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 32.3143,
					beat = 94.2501,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 32.4857,
					beat = 94.75,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 32.6571,
					beat = 95.2499,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 32.9143,
					beat = 96.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 33.2571,
					beat = 96.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 33.4286,
					beat = 97.5001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 33.6857,
					beat = 98.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 33.8571,
					beat = 98.7499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 34.0286,
					beat = 99.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 34.2857,
					beat = 100.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 34.4571,
					beat = 100.4999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 34.6286,
					beat = 101.0001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 34.9714,
					beat = 102.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 35.3143,
					beat = 103.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 35.6571,
					beat = 103.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 36.0,
					beat = 105.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 36.1714,
					beat = 105.5,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 36.4286,
					beat = 106.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 36.6,
					beat = 106.75,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 36.7714,
					beat = 107.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 37.0286,
					beat = 108.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 37.3714,
					beat = 109.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 37.5428,
					beat = 109.4999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 37.8,
					beat = 110.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 37.9714,
					beat = 110.75,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 38.1428,
					beat = 111.2499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 38.4,
					beat = 112.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 38.7428,
					beat = 112.9999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 38.9143,
					beat = 113.5001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 39.1714,
					beat = 114.25,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 39.3428,
					beat = 114.7499,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 39.5143,
					beat = 115.2501,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 39.7714,
					beat = 116.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 39.9428,
					beat = 116.4999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 40.1143,
					beat = 117.0001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 40.4571,
					beat = 117.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 40.8,
					beat = 119.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 41.1428,
					beat = 119.9999,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 41.4857,
					beat = 121.0,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 41.6571,
					beat = 121.4999,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 41.9143,
					beat = 122.2501,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 42.0857,
					beat = 122.75,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 42.2571,
					beat = 123.2499,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 42.5143,
					beat = 124.0001,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 42.8571,
					beat = 124.9999,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 43.0286,
					beat = 125.5001,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 43.2857,
					beat = 126.25,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 43.4571,
					beat = 126.7499,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 43.6286,
					beat = 127.2501,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 43.8857,
					beat = 128.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 44.2286,
					beat = 129.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 44.4,
					beat = 129.5001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 44.6571,
					beat = 130.2499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 44.8286,
					beat = 130.7501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 45.0,
					beat = 131.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 45.2571,
					beat = 131.9999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 45.4286,
					beat = 132.5001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 45.6,
					beat = 133.0001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 45.9428,
					beat = 133.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 46.2857,
					beat = 135.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 46.6286,
					beat = 136.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 46.9714,
					beat = 137.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 47.1428,
					beat = 137.4999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 47.4,
					beat = 138.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 47.5714,
					beat = 138.75,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 47.7428,
					beat = 139.2499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 48.0,
					beat = 140.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 48.3428,
					beat = 140.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 48.5143,
					beat = 141.5001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 48.7714,
					beat = 142.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 48.9428,
					beat = 142.7499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 49.1143,
					beat = 143.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 49.3714,
					beat = 144.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 49.7143,
					beat = 145.0001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 49.8857,
					beat = 145.5,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 50.1428,
					beat = 146.2499,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 50.3143,
					beat = 146.7501,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 50.4857,
					beat = 147.25,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 50.7428,
					beat = 147.9999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 50.9143,
					beat = 148.5001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 51.0857,
					beat = 149.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 51.4286,
					beat = 150.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 51.7714,
					beat = 151.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 52.1143,
					beat = 152.0001,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 52.4571,
					beat = 152.9999,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 52.6285,
					beat = 153.4999,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 52.8857,
					beat = 154.25,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 53.0571,
					beat = 154.7499,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 53.2285,
					beat = 155.2499,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 53.4857,
					beat = 156.0,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 53.8285,
					beat = 156.9999,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 54.0,
					beat = 157.5001,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 54.2571,
					beat = 158.2499,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 54.4285,
					beat = 158.7499,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 54.6,
					beat = 159.2501,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 54.8571,
					beat = 159.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 55.2,
					beat = 161.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 55.3714,
					beat = 161.5,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 55.6285,
					beat = 162.2499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 55.8,
					beat = 162.7501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 55.9714,
					beat = 163.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 56.2285,
					beat = 163.9999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 56.4,
					beat = 164.5001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 56.5714,
					beat = 165.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 56.9143,
					beat = 166.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 57.2571,
					beat = 166.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 57.6,
					beat = 168.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 57.9428,
					beat = 168.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 58.1143,
					beat = 169.5001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 58.3714,
					beat = 170.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 58.5428,
					beat = 170.7499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 58.7143,
					beat = 171.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 58.9714,
					beat = 172.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 59.3143,
					beat = 173.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 59.4857,
					beat = 173.5,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 59.7428,
					beat = 174.2499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 59.9143,
					beat = 174.7501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 60.0857,
					beat = 175.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 60.3428,
					beat = 175.9999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 60.6857,
					beat = 177.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 60.8571,
					beat = 177.4999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 61.1143,
					beat = 178.2501,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 61.2857,
					beat = 178.75,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 61.4571,
					beat = 179.2499,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 61.7143,
					beat = 180.0001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 61.8857,
					beat = 180.5,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 62.0571,
					beat = 181.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 62.4,
					beat = 182.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 62.7428,
					beat = 182.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 63.0857,
					beat = 184.0,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 63.4285,
					beat = 184.9999,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 63.6,
					beat = 185.5001,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 63.8571,
					beat = 186.25,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 64.0285,
					beat = 186.7499,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 64.2,
					beat = 187.2501,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 64.4571,
					beat = 188.0,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 64.8,
					beat = 189.0001,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 64.9714,
					beat = 189.5,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 65.2285,
					beat = 190.2499,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 65.4,
					beat = 190.7501,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 65.5714,
					beat = 191.25,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 65.8285,
					beat = 191.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 66.1714,
					beat = 193.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 66.3428,
					beat = 193.4999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 66.6,
					beat = 194.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 66.7714,
					beat = 194.75,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 66.9428,
					beat = 195.2499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 67.2,
					beat = 196.0001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 67.3714,
					beat = 196.5,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 67.5428,
					beat = 196.9999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 67.8857,
					beat = 198.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 68.2285,
					beat = 198.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 68.5714,
					beat = 200.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 68.9143,
					beat = 201.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 69.0857,
					beat = 201.5,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 69.3428,
					beat = 202.2499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 69.5143,
					beat = 202.7501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 69.6857,
					beat = 203.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 69.9428,
					beat = 203.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 70.2857,
					beat = 205.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 70.4571,
					beat = 205.5,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 70.7143,
					beat = 206.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 70.8857,
					beat = 206.75,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 71.0571,
					beat = 207.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 71.3143,
					beat = 208.0001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 71.6571,
					beat = 209.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 71.8285,
					beat = 209.4999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 72.0857,
					beat = 210.25,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 72.2571,
					beat = 210.75,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 72.4285,
					beat = 211.2499,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 72.6857,
					beat = 212.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 72.8571,
					beat = 212.5,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 73.0285,
					beat = 212.9999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 73.3714,
					beat = 214.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 73.7143,
					beat = 215.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 76.8,
					beat = 224.0001,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 77.1428,
					beat = 224.9999,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 77.3143,
					beat = 225.5001,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 77.5714,
					beat = 226.25,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 77.7428,
					beat = 226.7499,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 77.9143,
					beat = 227.2501,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 78.1714,
					beat = 228.0,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 78.5143,
					beat = 229.0001,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 78.6857,
					beat = 229.5001,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 78.9428,
					beat = 230.2499,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 79.1143,
					beat = 230.7501,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 79.2857,
					beat = 231.2501,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 79.5428,
					beat = 231.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 79.8857,
					beat = 233.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 80.0571,
					beat = 233.5,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 80.3143,
					beat = 234.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 80.4857,
					beat = 234.7501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 80.6571,
					beat = 235.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 80.9143,
					beat = 236.0001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 81.0857,
					beat = 236.5001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 81.2571,
					beat = 237.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 81.6,
					beat = 238.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 81.9428,
					beat = 238.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 82.2857,
					beat = 240.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 82.6285,
					beat = 240.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 82.8,
					beat = 241.5001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 83.0571,
					beat = 242.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 83.2285,
					beat = 242.7499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 83.4,
					beat = 243.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 83.6571,
					beat = 244.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 84.0,
					beat = 245.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 84.1714,
					beat = 245.5,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 84.4285,
					beat = 246.2499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 84.6,
					beat = 246.7501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 84.7714,
					beat = 247.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 85.0285,
					beat = 247.9999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 85.3714,
					beat = 249.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 85.5428,
					beat = 249.4999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 85.8,
					beat = 250.2501,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 85.9714,
					beat = 250.75,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 86.1428,
					beat = 251.2499,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 86.4,
					beat = 252.0001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 86.5714,
					beat = 252.5,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 86.7428,
					beat = 252.9999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 87.0857,
					beat = 254.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 87.4285,
					beat = 254.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 87.7714,
					beat = 256.0,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 88.1142,
					beat = 256.9999,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 88.2857,
					beat = 257.5001,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 88.5428,
					beat = 258.2499,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 88.7142,
					beat = 258.7499,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 88.8857,
					beat = 259.2501,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 89.1428,
					beat = 259.9999,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 89.4857,
					beat = 261.0001,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 89.6571,
					beat = 261.5,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 89.9142,
					beat = 262.2499,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 90.0857,
					beat = 262.7501,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 90.2571,
					beat = 263.25,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 90.5142,
					beat = 263.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 90.8571,
					beat = 265.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 91.0285,
					beat = 265.4999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 91.2857,
					beat = 266.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 91.4571,
					beat = 266.75,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 91.6285,
					beat = 267.2499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 91.8857,
					beat = 268.0001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 92.0571,
					beat = 268.5,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 92.2285,
					beat = 268.9999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 92.5714,
					beat = 270.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 92.9142,
					beat = 270.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 93.2571,
					beat = 272.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 93.6,
					beat = 273.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 93.7714,
					beat = 273.5,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 94.0285,
					beat = 274.2499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 94.2,
					beat = 274.7501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 94.3714,
					beat = 275.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 94.6285,
					beat = 275.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 94.9714,
					beat = 277.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 95.1428,
					beat = 277.4999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 95.4,
					beat = 278.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 95.5714,
					beat = 278.75,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 95.7428,
					beat = 279.2499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 96.0,
					beat = 280.0001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 96.3428,
					beat = 281.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 96.5142,
					beat = 281.4999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 96.7714,
					beat = 282.25,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 96.9428,
					beat = 282.75,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 97.1142,
					beat = 283.2499,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 97.3714,
					beat = 284.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 97.5428,
					beat = 284.5,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 97.7142,
					beat = 284.9999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 98.0571,
					beat = 286.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 98.4,
					beat = 287.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 98.7428,
					beat = 288.0,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 99.0857,
					beat = 289.0001,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 99.2571,
					beat = 289.5,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 99.5142,
					beat = 290.2499,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 99.6857,
					beat = 290.7501,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 99.8571,
					beat = 291.25,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 100.1142,
					beat = 291.9999,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 100.4571,
					beat = 293.0,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 100.6285,
					beat = 293.4999,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 100.8857,
					beat = 294.2501,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 101.0571,
					beat = 294.75,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 101.2285,
					beat = 295.2499,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 101.4857,
					beat = 296.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 101.8285,
					beat = 296.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 102.0,
					beat = 297.5001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 102.2571,
					beat = 298.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 102.4285,
					beat = 298.7499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 102.6,
					beat = 299.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 102.8571,
					beat = 300.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 103.0285,
					beat = 300.4999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 103.2,
					beat = 301.0001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 103.5428,
					beat = 302.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 103.8857,
					beat = 303.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 104.2285,
					beat = 303.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 104.5714,
					beat = 305.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 104.7428,
					beat = 305.5,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 105.0,
					beat = 306.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 105.1714,
					beat = 306.75,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 105.3428,
					beat = 307.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 105.6,
					beat = 308.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 105.9428,
					beat = 309.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 106.1142,
					beat = 309.4999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 106.3714,
					beat = 310.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 106.5428,
					beat = 310.75,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 106.7142,
					beat = 311.2499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 106.9714,
					beat = 312.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 107.3142,
					beat = 312.9999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 107.4857,
					beat = 313.5001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 107.7428,
					beat = 314.25,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 107.9142,
					beat = 314.7499,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 108.0857,
					beat = 315.2501,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 108.3428,
					beat = 316.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 108.5142,
					beat = 316.4999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 108.6857,
					beat = 317.0001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 109.0285,
					beat = 317.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 109.3714,
					beat = 319.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 109.7142,
					beat = 319.9999,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 110.0571,
					beat = 321.0,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 110.2285,
					beat = 321.4999,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 110.4857,
					beat = 322.2501,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 110.6571,
					beat = 322.75,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 110.8285,
					beat = 323.2499,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 111.0857,
					beat = 324.0001,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 111.4285,
					beat = 324.9999,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 111.6,
					beat = 325.5001,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 111.8571,
					beat = 326.25,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 112.0285,
					beat = 326.7499,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 112.2,
					beat = 327.2501,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 112.4571,
					beat = 328.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 112.8,
					beat = 329.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 112.9714,
					beat = 329.5001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 113.2285,
					beat = 330.2499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 113.4,
					beat = 330.7501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 113.5714,
					beat = 331.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 113.8285,
					beat = 331.9999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 114.0,
					beat = 332.5001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 114.1714,
					beat = 333.0001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 114.5142,
					beat = 333.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 114.8571,
					beat = 335.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 115.2,
					beat = 336.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 115.5428,
					beat = 337.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 115.7142,
					beat = 337.4999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 115.9714,
					beat = 338.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 116.1428,
					beat = 338.75,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 116.3142,
					beat = 339.2499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 116.5714,
					beat = 340.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 116.9142,
					beat = 340.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 117.0857,
					beat = 341.5001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 117.3428,
					beat = 342.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 117.5142,
					beat = 342.7499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 117.6857,
					beat = 343.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 117.9428,
					beat = 344.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 118.2857,
					beat = 345.0001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 118.4571,
					beat = 345.5,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 118.7142,
					beat = 346.2499,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 118.8857,
					beat = 346.7501,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 119.0571,
					beat = 347.25,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 119.3142,
					beat = 347.9999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 119.4857,
					beat = 348.5001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 119.6571,
					beat = 349.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 119.9999,
					beat = 349.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 120.3428,
					beat = 351.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 120.6857,
					beat = 352.0001,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 121.0285,
					beat = 352.9999,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 121.1999,
					beat = 353.4999,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 121.4571,
					beat = 354.25,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 121.6285,
					beat = 354.7499,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 121.7999,
					beat = 355.2499,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 122.0571,
					beat = 356.0,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 122.3999,
					beat = 356.9999,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 122.5714,
					beat = 357.5001,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 122.8285,
					beat = 358.2499,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 122.9999,
					beat = 358.7499,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 123.1714,
					beat = 359.2501,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 123.4285,
					beat = 359.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 123.7714,
					beat = 361.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 123.9428,
					beat = 361.5,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 124.1999,
					beat = 362.2499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 124.3714,
					beat = 362.7501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 124.5428,
					beat = 363.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 124.7999,
					beat = 363.9999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 124.9714,
					beat = 364.5001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 125.1428,
					beat = 365.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 125.4857,
					beat = 366.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 125.8285,
					beat = 366.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 126.1714,
					beat = 368.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 126.5142,
					beat = 368.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 126.6857,
					beat = 369.5001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 126.9428,
					beat = 370.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 127.1142,
					beat = 370.7499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 127.2857,
					beat = 371.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 127.5428,
					beat = 372.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 127.8857,
					beat = 373.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 128.0571,
					beat = 373.5,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 128.3142,
					beat = 374.2499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 128.4857,
					beat = 374.7501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 128.6571,
					beat = 375.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 128.9142,
					beat = 375.9999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 129.2571,
					beat = 377.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 129.4285,
					beat = 377.4999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 129.6857,
					beat = 378.2501,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 129.8571,
					beat = 378.75,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 130.0285,
					beat = 379.2499,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 130.2857,
					beat = 380.0001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 130.4571,
					beat = 380.5,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 130.6285,
					beat = 381.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 130.9714,
					beat = 382.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 131.3142,
					beat = 382.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 131.6571,
					beat = 384.0,
					lane = 2,
					note = 86,
					velocity = 107
				}
			}
		}
	},
	Difficulty4 = {
		Drum = {
			Notes = {
				{
					time = 2.7429,
					beat = 8.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 3.0857,
					beat = 9.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 3.2571,
					beat = 9.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 3.6,
					beat = 10.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 3.7714,
					beat = 10.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 4.1143,
					beat = 12.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 4.4571,
					beat = 12.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 4.6286,
					beat = 13.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 4.9714,
					beat = 14.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 5.1429,
					beat = 15.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 5.3143,
					beat = 15.5,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 5.4857,
					beat = 16.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 5.8286,
					beat = 17.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 6.0,
					beat = 17.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 6.3429,
					beat = 18.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 6.5143,
					beat = 19.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 6.8571,
					beat = 19.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 7.2,
					beat = 21.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 7.3714,
					beat = 21.4999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 7.7143,
					beat = 22.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 7.8857,
					beat = 23.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 8.2286,
					beat = 24.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 8.5714,
					beat = 24.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 8.7429,
					beat = 25.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 9.0857,
					beat = 26.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 9.2571,
					beat = 26.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 9.6,
					beat = 28.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 9.9429,
					beat = 29.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 10.1143,
					beat = 29.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 10.4571,
					beat = 30.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 10.6286,
					beat = 31.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 10.9714,
					beat = 31.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 11.3143,
					beat = 33.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 11.4857,
					beat = 33.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 11.8286,
					beat = 34.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 12.0,
					beat = 35.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 12.3429,
					beat = 36.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 12.6857,
					beat = 37.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 12.8571,
					beat = 37.4999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 13.2,
					beat = 38.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 13.3714,
					beat = 38.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 13.7143,
					beat = 40.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 14.0571,
					beat = 40.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 14.2286,
					beat = 41.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 14.5714,
					beat = 42.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 14.7429,
					beat = 43.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 15.0857,
					beat = 44.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 15.4286,
					beat = 45.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 15.6,
					beat = 45.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 15.9429,
					beat = 46.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 16.1143,
					beat = 47.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 16.4571,
					beat = 47.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 16.8,
					beat = 49.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 16.9714,
					beat = 49.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 17.3143,
					beat = 50.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 17.4857,
					beat = 51.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 17.8286,
					beat = 52.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 18.1714,
					beat = 52.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 18.3428,
					beat = 53.4999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 18.6857,
					beat = 54.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 18.8571,
					beat = 54.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 19.2,
					beat = 56.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 19.5428,
					beat = 56.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 19.7143,
					beat = 57.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 20.0571,
					beat = 58.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 20.2286,
					beat = 59.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 20.5714,
					beat = 59.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 20.9143,
					beat = 61.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 21.0857,
					beat = 61.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 21.4286,
					beat = 62.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 21.6,
					beat = 63.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 21.9428,
					beat = 63.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 22.2857,
					beat = 65.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 22.4571,
					beat = 65.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 22.8,
					beat = 66.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 22.9714,
					beat = 66.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 23.3143,
					beat = 68.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 23.6571,
					beat = 68.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 23.8286,
					beat = 69.5001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 24.1714,
					beat = 70.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 24.3428,
					beat = 70.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 24.6857,
					beat = 72.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 25.0286,
					beat = 73.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 25.2,
					beat = 73.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 25.5428,
					beat = 74.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 25.7143,
					beat = 75.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 26.0571,
					beat = 75.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 26.4,
					beat = 77.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 26.5714,
					beat = 77.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 26.9143,
					beat = 78.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 27.0857,
					beat = 79.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 27.4286,
					beat = 80.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 27.7714,
					beat = 81.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 27.9428,
					beat = 81.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 28.2857,
					beat = 82.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 28.4571,
					beat = 82.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 28.8,
					beat = 84.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 28.8,
					beat = 84.0,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 28.9714,
					beat = 84.5,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 29.1428,
					beat = 84.9999,
					lane = 2,
					note = 50,
					velocity = 113
				},
				{
					time = 29.3143,
					beat = 85.5001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 29.3143,
					beat = 85.5001,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 29.4857,
					beat = 86.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 29.6571,
					beat = 86.4999,
					lane = 2,
					note = 50,
					velocity = 113
				},
				{
					time = 29.8286,
					beat = 87.0001,
					lane = 2,
					note = 50,
					velocity = 113
				},
				{
					time = 29.8286,
					beat = 87.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 30.0,
					beat = 87.5,
					lane = 2,
					note = 50,
					velocity = 113
				},
				{
					time = 30.0,
					beat = 87.5,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 30.1714,
					beat = 88.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 30.1714,
					beat = 88.0,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 30.5143,
					beat = 89.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 30.6857,
					beat = 89.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 31.0286,
					beat = 90.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 31.2,
					beat = 91.0,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 31.2,
					beat = 91.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 31.5428,
					beat = 91.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 31.5428,
					beat = 91.9999,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 31.8857,
					beat = 93.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 32.0571,
					beat = 93.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 32.4,
					beat = 94.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 32.5714,
					beat = 95.0,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 32.5714,
					beat = 95.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 32.9143,
					beat = 96.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 32.9143,
					beat = 96.0001,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 33.2571,
					beat = 96.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 33.4286,
					beat = 97.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 33.7714,
					beat = 98.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 33.9428,
					beat = 98.9999,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 33.9428,
					beat = 98.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 34.2857,
					beat = 100.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 34.2857,
					beat = 100.0,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 34.4571,
					beat = 100.4999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 34.6286,
					beat = 101.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 34.8,
					beat = 101.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 34.9714,
					beat = 102.0,
					lane = 2,
					note = 50,
					velocity = 107
				},
				{
					time = 35.1428,
					beat = 102.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 35.3143,
					beat = 103.0001,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 35.3143,
					beat = 103.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 35.6571,
					beat = 103.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 35.6571,
					beat = 103.9999,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 36.0,
					beat = 105.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 36.1714,
					beat = 105.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 36.5143,
					beat = 106.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 36.6857,
					beat = 107.0,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 36.6857,
					beat = 107.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 37.0286,
					beat = 108.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 37.0286,
					beat = 108.0001,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 37.3714,
					beat = 109.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 37.5428,
					beat = 109.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 37.8857,
					beat = 110.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 38.0571,
					beat = 110.9999,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 38.0571,
					beat = 110.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 38.4,
					beat = 112.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 38.4,
					beat = 112.0,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 38.7428,
					beat = 112.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 38.9143,
					beat = 113.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 39.2571,
					beat = 114.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 39.4286,
					beat = 115.0001,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 39.4286,
					beat = 115.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 39.7714,
					beat = 116.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 39.7714,
					beat = 116.0,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 39.9428,
					beat = 116.4999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 40.1143,
					beat = 117.0001,
					lane = 2,
					note = 50,
					velocity = 113
				},
				{
					time = 40.2857,
					beat = 117.5,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 40.2857,
					beat = 117.5,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 40.4571,
					beat = 117.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 40.6286,
					beat = 118.5001,
					lane = 2,
					note = 50,
					velocity = 113
				},
				{
					time = 40.8,
					beat = 119.0,
					lane = 2,
					note = 50,
					velocity = 113
				},
				{
					time = 40.8,
					beat = 119.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 40.9714,
					beat = 119.5,
					lane = 2,
					note = 50,
					velocity = 113
				},
				{
					time = 40.9714,
					beat = 119.5,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 41.1428,
					beat = 119.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 41.1428,
					beat = 119.9999,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 41.4857,
					beat = 121.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 41.6571,
					beat = 121.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 42.0,
					beat = 122.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 42.1714,
					beat = 123.0,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 42.1714,
					beat = 123.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 42.5143,
					beat = 124.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 42.5143,
					beat = 124.0001,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 42.8571,
					beat = 124.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 43.0286,
					beat = 125.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 43.3714,
					beat = 126.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 43.5428,
					beat = 126.9999,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 43.5428,
					beat = 126.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 43.8857,
					beat = 128.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 43.8857,
					beat = 128.0,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 44.2286,
					beat = 129.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 44.4,
					beat = 129.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 44.7428,
					beat = 130.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 44.9143,
					beat = 131.0001,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 44.9143,
					beat = 131.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 45.2571,
					beat = 131.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 45.2571,
					beat = 131.9999,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 45.4286,
					beat = 132.5001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 45.6,
					beat = 133.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 45.7714,
					beat = 133.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 45.9428,
					beat = 133.9999,
					lane = 2,
					note = 50,
					velocity = 107
				},
				{
					time = 46.1143,
					beat = 134.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 46.2857,
					beat = 135.0,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 46.2857,
					beat = 135.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 46.6286,
					beat = 136.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 46.6286,
					beat = 136.0001,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 46.9714,
					beat = 137.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 47.1428,
					beat = 137.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 47.4857,
					beat = 138.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 47.6571,
					beat = 138.9999,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 47.6571,
					beat = 138.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 48.0,
					beat = 140.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 48.0,
					beat = 140.0001,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 48.3428,
					beat = 140.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 48.5143,
					beat = 141.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 48.8571,
					beat = 142.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 49.0286,
					beat = 143.0001,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 49.0286,
					beat = 143.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 49.3714,
					beat = 144.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 49.3714,
					beat = 144.0,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 49.7143,
					beat = 145.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 49.8857,
					beat = 145.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 50.2286,
					beat = 146.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 50.4,
					beat = 147.0001,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 50.4,
					beat = 147.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 50.7428,
					beat = 147.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 50.7428,
					beat = 147.9999,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 50.9143,
					beat = 148.5001,
					lane = 2,
					note = 50,
					velocity = 122
				},
				{
					time = 51.0857,
					beat = 149.0,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 51.0857,
					beat = 149.0,
					lane = 4,
					note = 53,
					velocity = 113
				},
				{
					time = 51.2571,
					beat = 149.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 51.4286,
					beat = 150.0001,
					lane = 3,
					note = 52,
					velocity = 107
				},
				{
					time = 51.6,
					beat = 150.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 51.7714,
					beat = 151.0,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 51.7714,
					beat = 151.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 51.9428,
					beat = 151.4999,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 51.9428,
					beat = 151.4999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 52.1143,
					beat = 152.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 52.4571,
					beat = 152.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 52.6285,
					beat = 153.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 52.9714,
					beat = 154.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 53.1428,
					beat = 154.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 53.4857,
					beat = 156.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 53.8285,
					beat = 156.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 54.0,
					beat = 157.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 54.3428,
					beat = 158.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 54.5143,
					beat = 159.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 54.8571,
					beat = 159.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 55.2,
					beat = 161.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 55.3714,
					beat = 161.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 55.7143,
					beat = 162.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 55.8857,
					beat = 163.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 56.2285,
					beat = 163.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 56.5714,
					beat = 165.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 56.7428,
					beat = 165.4999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 57.0857,
					beat = 166.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 57.2571,
					beat = 166.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 57.6,
					beat = 168.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 57.9428,
					beat = 168.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 58.1143,
					beat = 169.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 58.4571,
					beat = 170.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 58.6285,
					beat = 170.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 58.9714,
					beat = 172.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 59.3143,
					beat = 173.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 59.4857,
					beat = 173.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 59.8285,
					beat = 174.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 60.0,
					beat = 175.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 60.3428,
					beat = 175.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 60.6857,
					beat = 177.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 60.8571,
					beat = 177.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 61.2,
					beat = 178.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 61.3714,
					beat = 179.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 62.4,
					beat = 182.0001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 62.5714,
					beat = 182.5,
					lane = 2,
					note = 50,
					velocity = 115
				},
				{
					time = 62.5714,
					beat = 182.5,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 62.7428,
					beat = 182.9999,
					lane = 2,
					note = 50,
					velocity = 115
				},
				{
					time = 62.7428,
					beat = 182.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 62.9143,
					beat = 183.5001,
					lane = 2,
					note = 50,
					velocity = 115
				},
				{
					time = 62.9143,
					beat = 183.5001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 63.0857,
					beat = 184.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 63.4285,
					beat = 184.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 63.6,
					beat = 185.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 63.9428,
					beat = 186.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 64.1143,
					beat = 187.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 64.4571,
					beat = 188.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 64.8,
					beat = 189.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 64.9714,
					beat = 189.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 65.3143,
					beat = 190.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 65.4857,
					beat = 191.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 65.8285,
					beat = 191.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 66.1714,
					beat = 193.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 66.3428,
					beat = 193.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 66.6857,
					beat = 194.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 66.8571,
					beat = 195.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 67.2,
					beat = 196.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 67.5428,
					beat = 196.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 67.7143,
					beat = 197.5001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 68.0571,
					beat = 198.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 68.2285,
					beat = 198.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 68.5714,
					beat = 200.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 68.9143,
					beat = 201.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 69.0857,
					beat = 201.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 69.4285,
					beat = 202.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 69.6,
					beat = 203.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 69.9428,
					beat = 203.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 70.2857,
					beat = 205.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 70.4571,
					beat = 205.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 70.8,
					beat = 206.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 70.9714,
					beat = 207.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 71.3143,
					beat = 208.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 71.6571,
					beat = 209.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 71.8285,
					beat = 209.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 72.1714,
					beat = 210.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 72.3428,
					beat = 210.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 72.6857,
					beat = 212.0,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 72.8571,
					beat = 212.5,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 73.0285,
					beat = 212.9999,
					lane = 2,
					note = 50,
					velocity = 113
				},
				{
					time = 73.2,
					beat = 213.5001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 73.3714,
					beat = 214.0,
					lane = 4,
					note = 53,
					velocity = 107
				},
				{
					time = 73.5428,
					beat = 214.4999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 73.7143,
					beat = 215.0001,
					lane = 2,
					note = 50,
					velocity = 115
				},
				{
					time = 73.7143,
					beat = 215.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 73.8857,
					beat = 215.5,
					lane = 2,
					note = 50,
					velocity = 115
				},
				{
					time = 73.8857,
					beat = 215.5,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 74.0571,
					beat = 216.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 74.0571,
					beat = 216.0,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 76.2857,
					beat = 222.5001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 76.4571,
					beat = 223.0,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 76.8,
					beat = 224.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 76.8,
					beat = 224.0001,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 77.1428,
					beat = 224.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 77.3143,
					beat = 225.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 77.6571,
					beat = 226.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 77.8285,
					beat = 226.9999,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 77.8285,
					beat = 226.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 78.1714,
					beat = 228.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 78.1714,
					beat = 228.0,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 78.5143,
					beat = 229.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 78.6857,
					beat = 229.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 79.0285,
					beat = 230.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 79.2,
					beat = 231.0001,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 79.2,
					beat = 231.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 79.5428,
					beat = 231.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 79.5428,
					beat = 231.9999,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 79.8857,
					beat = 233.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 80.0571,
					beat = 233.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 80.4,
					beat = 234.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 80.5714,
					beat = 235.0,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 80.5714,
					beat = 235.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 80.9143,
					beat = 236.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 80.9143,
					beat = 236.0001,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 81.0857,
					beat = 236.5001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 81.2571,
					beat = 237.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 81.4285,
					beat = 237.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 81.6,
					beat = 238.0001,
					lane = 2,
					note = 50,
					velocity = 107
				},
				{
					time = 81.7714,
					beat = 238.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 81.9428,
					beat = 238.9999,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 81.9428,
					beat = 238.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 82.2857,
					beat = 240.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 82.2857,
					beat = 240.0001,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 82.6285,
					beat = 240.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 82.8,
					beat = 241.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 83.1428,
					beat = 242.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 83.3143,
					beat = 243.0001,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 83.3143,
					beat = 243.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 83.6571,
					beat = 244.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 83.6571,
					beat = 244.0,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 84.0,
					beat = 245.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 84.1714,
					beat = 245.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 84.5143,
					beat = 246.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 84.6857,
					beat = 247.0001,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 84.6857,
					beat = 247.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 85.0285,
					beat = 247.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 85.0285,
					beat = 247.9999,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 85.3714,
					beat = 249.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 85.5428,
					beat = 249.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 85.8857,
					beat = 250.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 86.0571,
					beat = 251.0,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 86.0571,
					beat = 251.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 86.4,
					beat = 252.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 86.4,
					beat = 252.0001,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 86.5714,
					beat = 252.5,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 86.7428,
					beat = 252.9999,
					lane = 2,
					note = 50,
					velocity = 113
				},
				{
					time = 86.9142,
					beat = 253.4999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 86.9142,
					beat = 253.4999,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 87.0857,
					beat = 254.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 87.2571,
					beat = 254.5,
					lane = 2,
					note = 50,
					velocity = 113
				},
				{
					time = 87.4285,
					beat = 254.9999,
					lane = 2,
					note = 50,
					velocity = 113
				},
				{
					time = 87.4285,
					beat = 254.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 87.6,
					beat = 255.5001,
					lane = 2,
					note = 50,
					velocity = 113
				},
				{
					time = 87.6,
					beat = 255.5001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 87.7714,
					beat = 256.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 87.7714,
					beat = 256.0,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 88.1142,
					beat = 256.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 88.2857,
					beat = 257.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 88.6285,
					beat = 258.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 88.8,
					beat = 259.0001,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 88.8,
					beat = 259.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 89.1428,
					beat = 259.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 89.1428,
					beat = 259.9999,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 89.4857,
					beat = 261.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 89.6571,
					beat = 261.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 90.0,
					beat = 262.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 90.1714,
					beat = 263.0,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 90.1714,
					beat = 263.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 90.5142,
					beat = 263.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 90.5142,
					beat = 263.9999,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 90.8571,
					beat = 265.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 91.0285,
					beat = 265.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 91.3714,
					beat = 266.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 91.5428,
					beat = 266.9999,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 91.5428,
					beat = 266.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 91.8857,
					beat = 268.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 91.8857,
					beat = 268.0001,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 92.0571,
					beat = 268.5,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 92.2285,
					beat = 268.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 92.4,
					beat = 269.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 92.5714,
					beat = 270.0,
					lane = 2,
					note = 50,
					velocity = 107
				},
				{
					time = 92.7428,
					beat = 270.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 92.9142,
					beat = 270.9999,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 92.9142,
					beat = 270.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 93.2571,
					beat = 272.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 93.2571,
					beat = 272.0,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 93.6,
					beat = 273.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 93.7714,
					beat = 273.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 94.1142,
					beat = 274.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 94.2857,
					beat = 275.0001,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 94.2857,
					beat = 275.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 94.6285,
					beat = 275.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 94.6285,
					beat = 275.9999,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 94.9714,
					beat = 277.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 95.1428,
					beat = 277.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 95.4857,
					beat = 278.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 95.6571,
					beat = 279.0,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 95.6571,
					beat = 279.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 96.0,
					beat = 280.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 96.0,
					beat = 280.0001,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 96.3428,
					beat = 281.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 96.5142,
					beat = 281.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 96.8571,
					beat = 282.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 97.0285,
					beat = 282.9999,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 97.0285,
					beat = 282.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 97.3714,
					beat = 284.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 97.3714,
					beat = 284.0,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 97.5428,
					beat = 284.5,
					lane = 2,
					note = 50,
					velocity = 122
				},
				{
					time = 97.7142,
					beat = 284.9999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 97.7142,
					beat = 284.9999,
					lane = 4,
					note = 53,
					velocity = 113
				},
				{
					time = 97.8857,
					beat = 285.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 98.0571,
					beat = 286.0,
					lane = 3,
					note = 52,
					velocity = 107
				},
				{
					time = 98.2285,
					beat = 286.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 98.4,
					beat = 287.0001,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 98.4,
					beat = 287.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 98.5714,
					beat = 287.5,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 98.5714,
					beat = 287.5,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 98.7428,
					beat = 288.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 98.7428,
					beat = 288.0,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 99.0857,
					beat = 289.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 99.2571,
					beat = 289.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 99.6,
					beat = 290.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 99.7714,
					beat = 291.0,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 99.7714,
					beat = 291.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 100.1142,
					beat = 291.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 100.1142,
					beat = 291.9999,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 100.4571,
					beat = 293.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 100.6285,
					beat = 293.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 100.9714,
					beat = 294.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 101.1428,
					beat = 295.0,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 101.1428,
					beat = 295.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 101.4857,
					beat = 296.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 101.4857,
					beat = 296.0001,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 101.8285,
					beat = 296.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 102.0,
					beat = 297.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 102.3428,
					beat = 298.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 102.5142,
					beat = 298.9999,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 102.5142,
					beat = 298.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 102.8571,
					beat = 300.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 102.8571,
					beat = 300.0,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 103.0285,
					beat = 300.4999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 103.2,
					beat = 301.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 103.3714,
					beat = 301.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 103.5428,
					beat = 302.0,
					lane = 2,
					note = 50,
					velocity = 107
				},
				{
					time = 103.7142,
					beat = 302.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 103.8857,
					beat = 303.0001,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 103.8857,
					beat = 303.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 104.2285,
					beat = 303.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 104.2285,
					beat = 303.9999,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 104.5714,
					beat = 305.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 104.7428,
					beat = 305.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 105.0857,
					beat = 306.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 105.2571,
					beat = 307.0,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 105.2571,
					beat = 307.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 105.6,
					beat = 308.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 105.6,
					beat = 308.0001,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 105.9428,
					beat = 309.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 106.1142,
					beat = 309.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 106.4571,
					beat = 310.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 106.6285,
					beat = 310.9999,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 106.6285,
					beat = 310.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 106.9714,
					beat = 312.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 106.9714,
					beat = 312.0,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 107.3142,
					beat = 312.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 107.4857,
					beat = 313.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 107.8285,
					beat = 314.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 108.0,
					beat = 315.0001,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 108.0,
					beat = 315.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 108.3428,
					beat = 316.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 108.3428,
					beat = 316.0,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 108.5142,
					beat = 316.4999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 108.6857,
					beat = 317.0001,
					lane = 2,
					note = 50,
					velocity = 113
				},
				{
					time = 108.8571,
					beat = 317.5,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 108.8571,
					beat = 317.5,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 109.0285,
					beat = 317.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 109.2,
					beat = 318.5001,
					lane = 2,
					note = 50,
					velocity = 113
				},
				{
					time = 109.3714,
					beat = 319.0,
					lane = 2,
					note = 50,
					velocity = 113
				},
				{
					time = 109.3714,
					beat = 319.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 109.5428,
					beat = 319.5,
					lane = 2,
					note = 50,
					velocity = 113
				},
				{
					time = 109.5428,
					beat = 319.5,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 109.7142,
					beat = 319.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 109.7142,
					beat = 319.9999,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 110.0571,
					beat = 321.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 110.2285,
					beat = 321.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 110.5714,
					beat = 322.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 110.7428,
					beat = 323.0,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 110.7428,
					beat = 323.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 111.0857,
					beat = 324.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 111.0857,
					beat = 324.0001,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 111.4285,
					beat = 324.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 111.6,
					beat = 325.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 111.9428,
					beat = 326.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 112.1142,
					beat = 326.9999,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 112.1142,
					beat = 326.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 112.4571,
					beat = 328.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 112.4571,
					beat = 328.0,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 112.8,
					beat = 329.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 112.9714,
					beat = 329.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 113.3142,
					beat = 330.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 113.4857,
					beat = 331.0001,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 113.4857,
					beat = 331.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 113.8285,
					beat = 331.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 113.8285,
					beat = 331.9999,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 114.0,
					beat = 332.5001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 114.1714,
					beat = 333.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 114.3428,
					beat = 333.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 114.5142,
					beat = 333.9999,
					lane = 2,
					note = 50,
					velocity = 107
				},
				{
					time = 114.6857,
					beat = 334.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 114.8571,
					beat = 335.0,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 114.8571,
					beat = 335.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 115.2,
					beat = 336.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 115.2,
					beat = 336.0001,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 115.5428,
					beat = 337.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 115.7142,
					beat = 337.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 116.0571,
					beat = 338.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 116.2285,
					beat = 338.9999,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 116.2285,
					beat = 338.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 116.5714,
					beat = 340.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 116.5714,
					beat = 340.0001,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 116.9142,
					beat = 340.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 117.0857,
					beat = 341.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 117.4285,
					beat = 342.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 117.6,
					beat = 343.0001,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 117.6,
					beat = 343.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 117.9428,
					beat = 344.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 117.9428,
					beat = 344.0,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 118.2857,
					beat = 345.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 118.4571,
					beat = 345.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 118.8,
					beat = 346.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 118.9714,
					beat = 347.0001,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 118.9714,
					beat = 347.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 119.3142,
					beat = 347.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 119.3142,
					beat = 347.9999,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 119.4857,
					beat = 348.5001,
					lane = 2,
					note = 50,
					velocity = 122
				},
				{
					time = 119.6571,
					beat = 349.0,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 119.6571,
					beat = 349.0,
					lane = 4,
					note = 53,
					velocity = 113
				},
				{
					time = 119.8285,
					beat = 349.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 119.9999,
					beat = 349.9999,
					lane = 3,
					note = 52,
					velocity = 107
				},
				{
					time = 120.1714,
					beat = 350.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 120.3428,
					beat = 351.0,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 120.3428,
					beat = 351.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 120.5142,
					beat = 351.4999,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 120.5142,
					beat = 351.4999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 120.6857,
					beat = 352.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 120.6857,
					beat = 352.0001,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 121.0285,
					beat = 352.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 121.1999,
					beat = 353.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 121.5428,
					beat = 354.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 121.7142,
					beat = 354.9999,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 121.7142,
					beat = 354.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 122.0571,
					beat = 356.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 122.0571,
					beat = 356.0,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 122.3999,
					beat = 356.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 122.5714,
					beat = 357.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 122.9142,
					beat = 358.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 123.0857,
					beat = 359.0001,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 123.0857,
					beat = 359.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 123.4285,
					beat = 359.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 123.4285,
					beat = 359.9999,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 123.7714,
					beat = 361.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 123.9428,
					beat = 361.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 124.2857,
					beat = 362.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 124.4571,
					beat = 363.0,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 124.4571,
					beat = 363.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 124.7999,
					beat = 363.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 124.7999,
					beat = 363.9999,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 124.9714,
					beat = 364.5001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 125.1428,
					beat = 365.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 125.3142,
					beat = 365.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 125.4857,
					beat = 366.0001,
					lane = 2,
					note = 50,
					velocity = 107
				},
				{
					time = 125.6571,
					beat = 366.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 125.8285,
					beat = 366.9999,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 125.8285,
					beat = 366.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 126.1714,
					beat = 368.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 126.1714,
					beat = 368.0001,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 126.5142,
					beat = 368.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 126.6857,
					beat = 369.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 127.0285,
					beat = 370.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 127.1999,
					beat = 370.9999,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 127.1999,
					beat = 370.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 127.5428,
					beat = 372.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 127.5428,
					beat = 372.0,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 127.8857,
					beat = 373.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 128.0571,
					beat = 373.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 128.3999,
					beat = 374.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 128.5714,
					beat = 375.0001,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 128.5714,
					beat = 375.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 128.9142,
					beat = 375.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 129.2571,
					beat = 377.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 129.4285,
					beat = 377.4999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 129.5999,
					beat = 377.9999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 129.7714,
					beat = 378.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 129.9428,
					beat = 379.0,
					lane = 2,
					note = 50,
					velocity = 115
				},
				{
					time = 129.9428,
					beat = 379.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 130.1142,
					beat = 379.4999,
					lane = 2,
					note = 50,
					velocity = 115
				},
				{
					time = 130.1142,
					beat = 379.4999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 130.2857,
					beat = 380.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 130.6285,
					beat = 381.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 130.7999,
					beat = 381.4999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 130.9714,
					beat = 382.0001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 131.1428,
					beat = 382.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 131.3142,
					beat = 382.9999,
					lane = 2,
					note = 50,
					velocity = 115
				},
				{
					time = 131.3142,
					beat = 382.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 131.4857,
					beat = 383.5001,
					lane = 2,
					note = 50,
					velocity = 115
				},
				{
					time = 131.4857,
					beat = 383.5001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 131.6571,
					beat = 384.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 131.6571,
					beat = 384.0,
					lane = 4,
					note = 53,
					velocity = 113
				}
			}
		},
		Bass = {
			Notes = {
				{
					time = 8.2286,
					beat = 24.0001,
					lane = 1,
					note = 60,
					velocity = 109
				},
				{
					time = 8.4,
					beat = 24.5,
					lane = 1,
					note = 60,
					velocity = 87
				},
				{
					time = 8.5714,
					beat = 24.9999,
					lane = 1,
					note = 60,
					velocity = 105
				},
				{
					time = 8.7429,
					beat = 25.5001,
					lane = 1,
					note = 60,
					velocity = 89
				},
				{
					time = 9.6,
					beat = 28.0,
					lane = 3,
					note = 64,
					velocity = 109
				},
				{
					time = 9.7714,
					beat = 28.4999,
					lane = 3,
					note = 64,
					velocity = 87
				},
				{
					time = 9.9429,
					beat = 29.0001,
					lane = 3,
					note = 64,
					velocity = 105
				},
				{
					time = 10.1143,
					beat = 29.5001,
					lane = 3,
					note = 64,
					velocity = 89
				},
				{
					time = 10.9714,
					beat = 31.9999,
					lane = 2,
					note = 62,
					velocity = 109
				},
				{
					time = 11.1429,
					beat = 32.5001,
					lane = 2,
					note = 62,
					velocity = 87
				},
				{
					time = 11.3143,
					beat = 33.0001,
					lane = 2,
					note = 62,
					velocity = 105
				},
				{
					time = 11.4857,
					beat = 33.5,
					lane = 2,
					note = 62,
					velocity = 89
				},
				{
					time = 13.0286,
					beat = 38.0001,
					lane = 2,
					note = 62,
					velocity = 87
				},
				{
					time = 13.2,
					beat = 38.5,
					lane = 2,
					note = 62,
					velocity = 105
				},
				{
					time = 13.3714,
					beat = 38.9999,
					lane = 2,
					note = 62,
					velocity = 89
				},
				{
					time = 13.7143,
					beat = 40.0001,
					lane = 1,
					note = 60,
					velocity = 109
				},
				{
					time = 13.8857,
					beat = 40.5,
					lane = 1,
					note = 60,
					velocity = 87
				},
				{
					time = 14.0571,
					beat = 40.9999,
					lane = 1,
					note = 60,
					velocity = 105
				},
				{
					time = 14.2286,
					beat = 41.5001,
					lane = 1,
					note = 60,
					velocity = 89
				},
				{
					time = 15.0857,
					beat = 44.0,
					lane = 3,
					note = 64,
					velocity = 109
				},
				{
					time = 15.2571,
					beat = 44.4999,
					lane = 3,
					note = 64,
					velocity = 87
				},
				{
					time = 15.4286,
					beat = 45.0001,
					lane = 3,
					note = 64,
					velocity = 105
				},
				{
					time = 15.6,
					beat = 45.5,
					lane = 3,
					note = 64,
					velocity = 89
				},
				{
					time = 16.4571,
					beat = 47.9999,
					lane = 2,
					note = 62,
					velocity = 109
				},
				{
					time = 16.6286,
					beat = 48.5001,
					lane = 2,
					note = 62,
					velocity = 87
				},
				{
					time = 16.8,
					beat = 49.0,
					lane = 2,
					note = 62,
					velocity = 105
				},
				{
					time = 16.9714,
					beat = 49.4999,
					lane = 2,
					note = 62,
					velocity = 89
				},
				{
					time = 18.5143,
					beat = 54.0001,
					lane = 2,
					note = 62,
					velocity = 87
				},
				{
					time = 18.6857,
					beat = 54.5,
					lane = 2,
					note = 62,
					velocity = 105
				},
				{
					time = 18.8571,
					beat = 54.9999,
					lane = 2,
					note = 62,
					velocity = 89
				},
				{
					time = 19.2,
					beat = 56.0,
					lane = 3,
					note = 64,
					velocity = 87
				},
				{
					time = 19.7143,
					beat = 57.5001,
					lane = 3,
					note = 64,
					velocity = 105
				},
				{
					time = 20.5714,
					beat = 59.9999,
					lane = 1,
					note = 60,
					velocity = 87
				},
				{
					time = 20.7428,
					beat = 60.4999,
					lane = 1,
					note = 60,
					velocity = 105
				},
				{
					time = 20.9143,
					beat = 61.0001,
					lane = 1,
					note = 60,
					velocity = 87
				},
				{
					time = 21.0857,
					beat = 61.5,
					lane = 1,
					note = 60,
					velocity = 105
				},
				{
					time = 21.2571,
					beat = 61.9999,
					lane = 3,
					note = 64,
					velocity = 87
				},
				{
					time = 21.4286,
					beat = 62.5001,
					lane = 3,
					note = 64,
					velocity = 105
				},
				{
					time = 21.6,
					beat = 63.0,
					lane = 3,
					note = 64,
					velocity = 87
				},
				{
					time = 21.9428,
					beat = 63.9999,
					lane = 4,
					note = 65,
					velocity = 87
				},
				{
					time = 22.4571,
					beat = 65.4999,
					lane = 4,
					note = 65,
					velocity = 105
				},
				{
					time = 23.1428,
					beat = 67.4999,
					lane = 1,
					note = 60,
					velocity = 89
				},
				{
					time = 23.3143,
					beat = 68.0001,
					lane = 3,
					note = 64,
					velocity = 87
				},
				{
					time = 23.4857,
					beat = 68.5,
					lane = 3,
					note = 64,
					velocity = 105
				},
				{
					time = 23.6571,
					beat = 68.9999,
					lane = 3,
					note = 64,
					velocity = 87
				},
				{
					time = 23.8286,
					beat = 69.5001,
					lane = 3,
					note = 64,
					velocity = 105
				},
				{
					time = 24.0,
					beat = 70.0,
					lane = 2,
					note = 62,
					velocity = 87
				},
				{
					time = 24.1714,
					beat = 70.4999,
					lane = 2,
					note = 62,
					velocity = 105
				},
				{
					time = 24.3428,
					beat = 70.9999,
					lane = 2,
					note = 62,
					velocity = 87
				},
				{
					time = 24.6857,
					beat = 72.0,
					lane = 1,
					note = 60,
					velocity = 87
				},
				{
					time = 25.2,
					beat = 73.5,
					lane = 1,
					note = 60,
					velocity = 105
				},
				{
					time = 25.8857,
					beat = 75.5,
					lane = 2,
					note = 62,
					velocity = 89
				},
				{
					time = 26.0571,
					beat = 75.9999,
					lane = 3,
					note = 64,
					velocity = 87
				},
				{
					time = 26.2286,
					beat = 76.5001,
					lane = 3,
					note = 64,
					velocity = 105
				},
				{
					time = 26.4,
					beat = 77.0,
					lane = 3,
					note = 64,
					velocity = 87
				},
				{
					time = 26.5714,
					beat = 77.4999,
					lane = 3,
					note = 64,
					velocity = 105
				},
				{
					time = 26.7428,
					beat = 77.9999,
					lane = 4,
					note = 65,
					velocity = 87
				},
				{
					time = 26.9143,
					beat = 78.5001,
					lane = 4,
					note = 65,
					velocity = 105
				},
				{
					time = 27.0857,
					beat = 79.0,
					lane = 4,
					note = 65,
					velocity = 87
				},
				{
					time = 27.4286,
					beat = 80.0001,
					lane = 2,
					note = 62,
					velocity = 87
				},
				{
					time = 27.9428,
					beat = 81.4999,
					lane = 2,
					note = 62,
					velocity = 105
				},
				{
					time = 28.6286,
					beat = 83.5001,
					lane = 2,
					note = 62,
					velocity = 89
				},
				{
					time = 28.8,
					beat = 84.0,
					lane = 3,
					note = 64,
					velocity = 87
				},
				{
					time = 29.1428,
					beat = 84.9999,
					lane = 2,
					note = 62,
					velocity = 87
				},
				{
					time = 30.1714,
					beat = 88.0,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 30.5143,
					beat = 89.0001,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 30.6857,
					beat = 89.5,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 30.9428,
					beat = 90.2499,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 31.1143,
					beat = 90.7501,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 31.2857,
					beat = 91.25,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 31.5428,
					beat = 91.9999,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 31.8857,
					beat = 93.0,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 32.0571,
					beat = 93.4999,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 32.3143,
					beat = 94.2501,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 32.4857,
					beat = 94.75,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 32.6571,
					beat = 95.2499,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 32.9143,
					beat = 96.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 33.2571,
					beat = 96.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 33.4286,
					beat = 97.5001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 33.6857,
					beat = 98.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 33.8571,
					beat = 98.7499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 34.0286,
					beat = 99.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 34.2857,
					beat = 100.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 34.4571,
					beat = 100.4999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 34.6286,
					beat = 101.0001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 34.9714,
					beat = 102.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 35.3143,
					beat = 103.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 35.6571,
					beat = 103.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 36.0,
					beat = 105.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 36.1714,
					beat = 105.5,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 36.4286,
					beat = 106.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 36.6,
					beat = 106.75,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 36.7714,
					beat = 107.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 37.0286,
					beat = 108.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 37.3714,
					beat = 109.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 37.5428,
					beat = 109.4999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 37.8,
					beat = 110.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 37.9714,
					beat = 110.75,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 38.1428,
					beat = 111.2499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 38.4,
					beat = 112.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 38.7428,
					beat = 112.9999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 38.9143,
					beat = 113.5001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 39.1714,
					beat = 114.25,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 39.3428,
					beat = 114.7499,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 39.5143,
					beat = 115.2501,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 39.7714,
					beat = 116.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 39.9428,
					beat = 116.4999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 40.1143,
					beat = 117.0001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 40.4571,
					beat = 117.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 40.8,
					beat = 119.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 41.1428,
					beat = 119.9999,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 41.4857,
					beat = 121.0,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 41.6571,
					beat = 121.4999,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 41.9143,
					beat = 122.2501,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 42.0857,
					beat = 122.75,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 42.2571,
					beat = 123.2499,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 42.5143,
					beat = 124.0001,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 42.8571,
					beat = 124.9999,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 43.0286,
					beat = 125.5001,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 43.2857,
					beat = 126.25,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 43.4571,
					beat = 126.7499,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 43.6286,
					beat = 127.2501,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 43.8857,
					beat = 128.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 44.2286,
					beat = 129.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 44.4,
					beat = 129.5001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 44.6571,
					beat = 130.2499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 44.8286,
					beat = 130.7501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 45.0,
					beat = 131.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 45.2571,
					beat = 131.9999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 45.4286,
					beat = 132.5001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 45.6,
					beat = 133.0001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 45.9428,
					beat = 133.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 46.2857,
					beat = 135.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 46.6286,
					beat = 136.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 46.9714,
					beat = 137.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 47.1428,
					beat = 137.4999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 47.4,
					beat = 138.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 47.5714,
					beat = 138.75,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 47.7428,
					beat = 139.2499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 48.0,
					beat = 140.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 48.3428,
					beat = 140.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 48.5143,
					beat = 141.5001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 48.7714,
					beat = 142.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 48.9428,
					beat = 142.7499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 49.1143,
					beat = 143.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 49.3714,
					beat = 144.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 49.7143,
					beat = 145.0001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 49.8857,
					beat = 145.5,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 50.1428,
					beat = 146.2499,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 50.3143,
					beat = 146.7501,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 50.4857,
					beat = 147.25,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 50.7428,
					beat = 147.9999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 50.9143,
					beat = 148.5001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 51.0857,
					beat = 149.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 51.4286,
					beat = 150.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 51.7714,
					beat = 151.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 52.1143,
					beat = 152.0001,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 52.4571,
					beat = 152.9999,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 52.6285,
					beat = 153.4999,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 52.8857,
					beat = 154.25,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 53.0571,
					beat = 154.7499,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 53.2285,
					beat = 155.2499,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 53.4857,
					beat = 156.0,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 53.8285,
					beat = 156.9999,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 54.0,
					beat = 157.5001,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 54.2571,
					beat = 158.2499,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 54.4285,
					beat = 158.7499,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 54.6,
					beat = 159.2501,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 54.8571,
					beat = 159.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 55.2,
					beat = 161.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 55.3714,
					beat = 161.5,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 55.6285,
					beat = 162.2499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 55.8,
					beat = 162.7501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 55.9714,
					beat = 163.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 56.2285,
					beat = 163.9999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 56.4,
					beat = 164.5001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 56.5714,
					beat = 165.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 56.9143,
					beat = 166.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 57.2571,
					beat = 166.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 57.6,
					beat = 168.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 57.9428,
					beat = 168.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 58.1143,
					beat = 169.5001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 58.3714,
					beat = 170.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 58.5428,
					beat = 170.7499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 58.7143,
					beat = 171.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 58.9714,
					beat = 172.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 59.3143,
					beat = 173.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 59.4857,
					beat = 173.5,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 59.7428,
					beat = 174.2499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 59.9143,
					beat = 174.7501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 60.0857,
					beat = 175.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 60.3428,
					beat = 175.9999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 60.6857,
					beat = 177.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 60.8571,
					beat = 177.4999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 61.1143,
					beat = 178.2501,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 61.2857,
					beat = 178.75,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 61.4571,
					beat = 179.2499,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 61.7143,
					beat = 180.0001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 61.8857,
					beat = 180.5,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 62.0571,
					beat = 181.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 62.4,
					beat = 182.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 62.7428,
					beat = 182.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 63.0857,
					beat = 184.0,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 63.4285,
					beat = 184.9999,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 63.6,
					beat = 185.5001,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 63.8571,
					beat = 186.25,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 64.0285,
					beat = 186.7499,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 64.2,
					beat = 187.2501,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 64.4571,
					beat = 188.0,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 64.8,
					beat = 189.0001,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 64.9714,
					beat = 189.5,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 65.2285,
					beat = 190.2499,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 65.4,
					beat = 190.7501,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 65.5714,
					beat = 191.25,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 65.8285,
					beat = 191.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 66.1714,
					beat = 193.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 66.3428,
					beat = 193.4999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 66.6,
					beat = 194.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 66.7714,
					beat = 194.75,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 66.9428,
					beat = 195.2499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 67.2,
					beat = 196.0001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 67.3714,
					beat = 196.5,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 67.5428,
					beat = 196.9999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 67.8857,
					beat = 198.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 68.2285,
					beat = 198.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 68.5714,
					beat = 200.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 68.9143,
					beat = 201.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 69.0857,
					beat = 201.5,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 69.3428,
					beat = 202.2499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 69.5143,
					beat = 202.7501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 69.6857,
					beat = 203.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 69.9428,
					beat = 203.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 70.2857,
					beat = 205.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 70.4571,
					beat = 205.5,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 70.7143,
					beat = 206.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 70.8857,
					beat = 206.75,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 71.0571,
					beat = 207.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 71.3143,
					beat = 208.0001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 71.6571,
					beat = 209.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 71.8285,
					beat = 209.4999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 72.0857,
					beat = 210.25,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 72.2571,
					beat = 210.75,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 72.4285,
					beat = 211.2499,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 72.6857,
					beat = 212.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 72.8571,
					beat = 212.5,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 73.0285,
					beat = 212.9999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 73.3714,
					beat = 214.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 73.7143,
					beat = 215.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 76.8,
					beat = 224.0001,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 77.1428,
					beat = 224.9999,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 77.3143,
					beat = 225.5001,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 77.5714,
					beat = 226.25,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 77.7428,
					beat = 226.7499,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 77.9143,
					beat = 227.2501,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 78.1714,
					beat = 228.0,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 78.5143,
					beat = 229.0001,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 78.6857,
					beat = 229.5001,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 78.9428,
					beat = 230.2499,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 79.1143,
					beat = 230.7501,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 79.2857,
					beat = 231.2501,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 79.5428,
					beat = 231.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 79.8857,
					beat = 233.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 80.0571,
					beat = 233.5,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 80.3143,
					beat = 234.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 80.4857,
					beat = 234.7501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 80.6571,
					beat = 235.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 80.9143,
					beat = 236.0001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 81.0857,
					beat = 236.5001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 81.2571,
					beat = 237.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 81.6,
					beat = 238.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 81.9428,
					beat = 238.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 82.2857,
					beat = 240.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 82.6285,
					beat = 240.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 82.8,
					beat = 241.5001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 83.0571,
					beat = 242.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 83.2285,
					beat = 242.7499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 83.4,
					beat = 243.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 83.6571,
					beat = 244.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 84.0,
					beat = 245.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 84.1714,
					beat = 245.5,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 84.4285,
					beat = 246.2499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 84.6,
					beat = 246.7501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 84.7714,
					beat = 247.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 85.0285,
					beat = 247.9999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 85.3714,
					beat = 249.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 85.5428,
					beat = 249.4999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 85.8,
					beat = 250.2501,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 85.9714,
					beat = 250.75,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 86.1428,
					beat = 251.2499,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 86.4,
					beat = 252.0001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 86.5714,
					beat = 252.5,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 86.7428,
					beat = 252.9999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 87.0857,
					beat = 254.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 87.4285,
					beat = 254.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 87.7714,
					beat = 256.0,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 88.1142,
					beat = 256.9999,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 88.2857,
					beat = 257.5001,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 88.5428,
					beat = 258.2499,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 88.7142,
					beat = 258.7499,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 88.8857,
					beat = 259.2501,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 89.1428,
					beat = 259.9999,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 89.4857,
					beat = 261.0001,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 89.6571,
					beat = 261.5,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 89.9142,
					beat = 262.2499,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 90.0857,
					beat = 262.7501,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 90.2571,
					beat = 263.25,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 90.5142,
					beat = 263.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 90.8571,
					beat = 265.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 91.0285,
					beat = 265.4999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 91.2857,
					beat = 266.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 91.4571,
					beat = 266.75,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 91.6285,
					beat = 267.2499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 91.8857,
					beat = 268.0001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 92.0571,
					beat = 268.5,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 92.2285,
					beat = 268.9999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 92.5714,
					beat = 270.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 92.9142,
					beat = 270.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 93.2571,
					beat = 272.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 93.6,
					beat = 273.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 93.7714,
					beat = 273.5,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 94.0285,
					beat = 274.2499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 94.2,
					beat = 274.7501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 94.3714,
					beat = 275.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 94.6285,
					beat = 275.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 94.9714,
					beat = 277.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 95.1428,
					beat = 277.4999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 95.4,
					beat = 278.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 95.5714,
					beat = 278.75,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 95.7428,
					beat = 279.2499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 96.0,
					beat = 280.0001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 96.3428,
					beat = 281.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 96.5142,
					beat = 281.4999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 96.7714,
					beat = 282.25,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 96.9428,
					beat = 282.75,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 97.1142,
					beat = 283.2499,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 97.3714,
					beat = 284.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 97.5428,
					beat = 284.5,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 97.7142,
					beat = 284.9999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 98.0571,
					beat = 286.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 98.4,
					beat = 287.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 98.7428,
					beat = 288.0,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 99.0857,
					beat = 289.0001,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 99.2571,
					beat = 289.5,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 99.5142,
					beat = 290.2499,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 99.6857,
					beat = 290.7501,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 99.8571,
					beat = 291.25,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 100.1142,
					beat = 291.9999,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 100.4571,
					beat = 293.0,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 100.6285,
					beat = 293.4999,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 100.8857,
					beat = 294.2501,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 101.0571,
					beat = 294.75,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 101.2285,
					beat = 295.2499,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 101.4857,
					beat = 296.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 101.8285,
					beat = 296.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 102.0,
					beat = 297.5001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 102.2571,
					beat = 298.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 102.4285,
					beat = 298.7499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 102.6,
					beat = 299.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 102.8571,
					beat = 300.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 103.0285,
					beat = 300.4999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 103.2,
					beat = 301.0001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 103.5428,
					beat = 302.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 103.8857,
					beat = 303.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 104.2285,
					beat = 303.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 104.5714,
					beat = 305.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 104.7428,
					beat = 305.5,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 105.0,
					beat = 306.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 105.1714,
					beat = 306.75,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 105.3428,
					beat = 307.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 105.6,
					beat = 308.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 105.9428,
					beat = 309.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 106.1142,
					beat = 309.4999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 106.3714,
					beat = 310.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 106.5428,
					beat = 310.75,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 106.7142,
					beat = 311.2499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 106.9714,
					beat = 312.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 107.3142,
					beat = 312.9999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 107.4857,
					beat = 313.5001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 107.7428,
					beat = 314.25,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 107.9142,
					beat = 314.7499,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 108.0857,
					beat = 315.2501,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 108.3428,
					beat = 316.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 108.5142,
					beat = 316.4999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 108.6857,
					beat = 317.0001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 109.0285,
					beat = 317.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 109.3714,
					beat = 319.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 109.7142,
					beat = 319.9999,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 110.0571,
					beat = 321.0,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 110.2285,
					beat = 321.4999,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 110.4857,
					beat = 322.2501,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 110.6571,
					beat = 322.75,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 110.8285,
					beat = 323.2499,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 111.0857,
					beat = 324.0001,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 111.4285,
					beat = 324.9999,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 111.6,
					beat = 325.5001,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 111.8571,
					beat = 326.25,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 112.0285,
					beat = 326.7499,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 112.2,
					beat = 327.2501,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 112.4571,
					beat = 328.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 112.8,
					beat = 329.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 112.9714,
					beat = 329.5001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 113.2285,
					beat = 330.2499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 113.4,
					beat = 330.7501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 113.5714,
					beat = 331.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 113.8285,
					beat = 331.9999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 114.0,
					beat = 332.5001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 114.1714,
					beat = 333.0001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 114.5142,
					beat = 333.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 114.8571,
					beat = 335.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 115.2,
					beat = 336.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 115.5428,
					beat = 337.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 115.7142,
					beat = 337.4999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 115.9714,
					beat = 338.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 116.1428,
					beat = 338.75,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 116.3142,
					beat = 339.2499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 116.5714,
					beat = 340.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 116.9142,
					beat = 340.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 117.0857,
					beat = 341.5001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 117.3428,
					beat = 342.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 117.5142,
					beat = 342.7499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 117.6857,
					beat = 343.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 117.9428,
					beat = 344.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 118.2857,
					beat = 345.0001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 118.4571,
					beat = 345.5,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 118.7142,
					beat = 346.2499,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 118.8857,
					beat = 346.7501,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 119.0571,
					beat = 347.25,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 119.3142,
					beat = 347.9999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 119.4857,
					beat = 348.5001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 119.6571,
					beat = 349.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 119.9999,
					beat = 349.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 120.3428,
					beat = 351.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 120.6857,
					beat = 352.0001,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 121.0285,
					beat = 352.9999,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 121.1999,
					beat = 353.4999,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 121.4571,
					beat = 354.25,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 121.6285,
					beat = 354.7499,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 121.7999,
					beat = 355.2499,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 122.0571,
					beat = 356.0,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 122.3999,
					beat = 356.9999,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 122.5714,
					beat = 357.5001,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 122.8285,
					beat = 358.2499,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 122.9999,
					beat = 358.7499,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 123.1714,
					beat = 359.2501,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 123.4285,
					beat = 359.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 123.7714,
					beat = 361.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 123.9428,
					beat = 361.5,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 124.1999,
					beat = 362.2499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 124.3714,
					beat = 362.7501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 124.5428,
					beat = 363.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 124.7999,
					beat = 363.9999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 124.9714,
					beat = 364.5001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 125.1428,
					beat = 365.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 125.4857,
					beat = 366.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 125.8285,
					beat = 366.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 126.1714,
					beat = 368.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 126.5142,
					beat = 368.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 126.6857,
					beat = 369.5001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 126.9428,
					beat = 370.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 127.1142,
					beat = 370.7499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 127.2857,
					beat = 371.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 127.5428,
					beat = 372.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 127.8857,
					beat = 373.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 128.0571,
					beat = 373.5,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 128.3142,
					beat = 374.2499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 128.4857,
					beat = 374.7501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 128.6571,
					beat = 375.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 128.9142,
					beat = 375.9999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 129.2571,
					beat = 377.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 129.4285,
					beat = 377.4999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 129.6857,
					beat = 378.2501,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 129.8571,
					beat = 378.75,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 130.0285,
					beat = 379.2499,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 130.2857,
					beat = 380.0001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 130.4571,
					beat = 380.5,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 130.6285,
					beat = 381.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 130.9714,
					beat = 382.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 131.3142,
					beat = 382.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 131.6571,
					beat = 384.0,
					lane = 2,
					note = 62,
					velocity = 107
				}
			}
		},
		Guitar = {
			Notes = {
				{
					time = 8.2286,
					beat = 24.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 8.2286,
					beat = 24.0001,
					lane = 2,
					note = 74,
					velocity = 83
				},
				{
					time = 8.4,
					beat = 24.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 8.4,
					beat = 24.5,
					lane = 2,
					note = 74,
					velocity = 83
				},
				{
					time = 8.5714,
					beat = 24.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 8.5714,
					beat = 24.9999,
					lane = 2,
					note = 74,
					velocity = 83
				},
				{
					time = 8.7429,
					beat = 25.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 8.7429,
					beat = 25.5001,
					lane = 2,
					note = 74,
					velocity = 83
				},
				{
					time = 9.6,
					beat = 28.0,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 9.6,
					beat = 28.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 9.7714,
					beat = 28.4999,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 9.7714,
					beat = 28.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 9.9429,
					beat = 29.0001,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 9.9429,
					beat = 29.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 10.1143,
					beat = 29.5001,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 10.1143,
					beat = 29.5001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 10.9714,
					beat = 31.9999,
					lane = 2,
					note = 74,
					velocity = 107
				},
				{
					time = 10.9714,
					beat = 31.9999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 11.1429,
					beat = 32.5001,
					lane = 2,
					note = 74,
					velocity = 107
				},
				{
					time = 11.1429,
					beat = 32.5001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 11.3143,
					beat = 33.0001,
					lane = 2,
					note = 74,
					velocity = 107
				},
				{
					time = 11.3143,
					beat = 33.0001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 11.4857,
					beat = 33.5,
					lane = 2,
					note = 74,
					velocity = 107
				},
				{
					time = 11.4857,
					beat = 33.5,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 13.0286,
					beat = 38.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 13.0286,
					beat = 38.0001,
					lane = 2,
					note = 74,
					velocity = 83
				},
				{
					time = 13.2,
					beat = 38.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 13.2,
					beat = 38.5,
					lane = 2,
					note = 74,
					velocity = 83
				},
				{
					time = 13.3714,
					beat = 38.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 13.3714,
					beat = 38.9999,
					lane = 2,
					note = 74,
					velocity = 83
				},
				{
					time = 13.7143,
					beat = 40.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 13.7143,
					beat = 40.0001,
					lane = 2,
					note = 74,
					velocity = 83
				},
				{
					time = 13.8857,
					beat = 40.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 13.8857,
					beat = 40.5,
					lane = 2,
					note = 74,
					velocity = 83
				},
				{
					time = 14.0571,
					beat = 40.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 14.0571,
					beat = 40.9999,
					lane = 2,
					note = 74,
					velocity = 83
				},
				{
					time = 14.2286,
					beat = 41.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 14.2286,
					beat = 41.5001,
					lane = 2,
					note = 74,
					velocity = 83
				},
				{
					time = 15.0857,
					beat = 44.0,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 15.0857,
					beat = 44.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 15.2571,
					beat = 44.4999,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 15.2571,
					beat = 44.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 15.4286,
					beat = 45.0001,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 15.4286,
					beat = 45.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 15.6,
					beat = 45.5,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 15.6,
					beat = 45.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 16.4571,
					beat = 47.9999,
					lane = 2,
					note = 74,
					velocity = 107
				},
				{
					time = 16.4571,
					beat = 47.9999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 16.6286,
					beat = 48.5001,
					lane = 2,
					note = 74,
					velocity = 107
				},
				{
					time = 16.6286,
					beat = 48.5001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 16.8,
					beat = 49.0,
					lane = 2,
					note = 74,
					velocity = 107
				},
				{
					time = 16.8,
					beat = 49.0,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 16.9714,
					beat = 49.4999,
					lane = 2,
					note = 74,
					velocity = 107
				},
				{
					time = 16.9714,
					beat = 49.4999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 18.5143,
					beat = 54.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 18.5143,
					beat = 54.0001,
					lane = 2,
					note = 74,
					velocity = 83
				},
				{
					time = 18.6857,
					beat = 54.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 18.6857,
					beat = 54.5,
					lane = 2,
					note = 74,
					velocity = 83
				},
				{
					time = 18.8571,
					beat = 54.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 18.8571,
					beat = 54.9999,
					lane = 2,
					note = 74,
					velocity = 83
				},
				{
					time = 19.2,
					beat = 56.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 19.2,
					beat = 56.0,
					lane = 2,
					note = 74,
					velocity = 83
				},
				{
					time = 19.3714,
					beat = 56.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 19.3714,
					beat = 56.4999,
					lane = 2,
					note = 74,
					velocity = 83
				},
				{
					time = 19.5428,
					beat = 56.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 19.5428,
					beat = 56.9999,
					lane = 2,
					note = 74,
					velocity = 83
				},
				{
					time = 19.7143,
					beat = 57.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 19.7143,
					beat = 57.5001,
					lane = 2,
					note = 74,
					velocity = 83
				},
				{
					time = 20.5714,
					beat = 59.9999,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 20.5714,
					beat = 59.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 20.7428,
					beat = 60.4999,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 20.7428,
					beat = 60.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 20.9143,
					beat = 61.0001,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 20.9143,
					beat = 61.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 21.0857,
					beat = 61.5,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 21.0857,
					beat = 61.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 21.9428,
					beat = 63.9999,
					lane = 2,
					note = 74,
					velocity = 107
				},
				{
					time = 21.9428,
					beat = 63.9999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 22.1143,
					beat = 64.5001,
					lane = 2,
					note = 74,
					velocity = 107
				},
				{
					time = 22.1143,
					beat = 64.5001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 22.2857,
					beat = 65.0,
					lane = 2,
					note = 74,
					velocity = 107
				},
				{
					time = 22.2857,
					beat = 65.0,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 22.4571,
					beat = 65.4999,
					lane = 2,
					note = 74,
					velocity = 107
				},
				{
					time = 22.4571,
					beat = 65.4999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 24.0,
					beat = 70.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 24.0,
					beat = 70.0,
					lane = 2,
					note = 74,
					velocity = 83
				},
				{
					time = 24.1714,
					beat = 70.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 24.1714,
					beat = 70.4999,
					lane = 2,
					note = 74,
					velocity = 83
				},
				{
					time = 24.3428,
					beat = 70.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 24.3428,
					beat = 70.9999,
					lane = 2,
					note = 74,
					velocity = 83
				},
				{
					time = 24.6857,
					beat = 72.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 24.6857,
					beat = 72.0,
					lane = 2,
					note = 74,
					velocity = 83
				},
				{
					time = 24.8571,
					beat = 72.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 24.8571,
					beat = 72.4999,
					lane = 2,
					note = 74,
					velocity = 83
				},
				{
					time = 25.0286,
					beat = 73.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 25.0286,
					beat = 73.0001,
					lane = 2,
					note = 74,
					velocity = 83
				},
				{
					time = 25.2,
					beat = 73.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 25.2,
					beat = 73.5,
					lane = 2,
					note = 74,
					velocity = 83
				},
				{
					time = 26.0571,
					beat = 75.9999,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 26.0571,
					beat = 75.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 26.2286,
					beat = 76.5001,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 26.2286,
					beat = 76.5001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 26.4,
					beat = 77.0,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 26.4,
					beat = 77.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 26.5714,
					beat = 77.4999,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 26.5714,
					beat = 77.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 27.4286,
					beat = 80.0001,
					lane = 2,
					note = 74,
					velocity = 107
				},
				{
					time = 27.4286,
					beat = 80.0001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 27.6,
					beat = 80.5,
					lane = 2,
					note = 74,
					velocity = 107
				},
				{
					time = 27.6,
					beat = 80.5,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 27.7714,
					beat = 81.0,
					lane = 2,
					note = 74,
					velocity = 107
				},
				{
					time = 27.7714,
					beat = 81.0,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 27.9428,
					beat = 81.4999,
					lane = 2,
					note = 74,
					velocity = 107
				},
				{
					time = 27.9428,
					beat = 81.4999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 30.1714,
					beat = 88.0,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 30.1714,
					beat = 88.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 30.5143,
					beat = 89.0001,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 30.5143,
					beat = 89.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 30.6857,
					beat = 89.5,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 30.6857,
					beat = 89.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 30.9428,
					beat = 90.2499,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 30.9428,
					beat = 90.2499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 31.1143,
					beat = 90.7501,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 31.1143,
					beat = 90.7501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 31.2857,
					beat = 91.25,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 31.2857,
					beat = 91.25,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 31.5428,
					beat = 91.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 31.5428,
					beat = 91.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 31.8857,
					beat = 93.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 31.8857,
					beat = 93.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 32.0571,
					beat = 93.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 32.0571,
					beat = 93.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 32.3143,
					beat = 94.2501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 32.3143,
					beat = 94.2501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 32.4857,
					beat = 94.75,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 32.4857,
					beat = 94.75,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 32.6571,
					beat = 95.2499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 32.6571,
					beat = 95.2499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 32.9143,
					beat = 96.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 32.9143,
					beat = 96.0001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 33.2571,
					beat = 96.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 33.2571,
					beat = 96.9999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 33.4286,
					beat = 97.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 33.4286,
					beat = 97.5001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 33.6857,
					beat = 98.25,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 33.6857,
					beat = 98.25,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 33.8571,
					beat = 98.7499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 33.8571,
					beat = 98.7499,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 34.0286,
					beat = 99.2501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 34.0286,
					beat = 99.2501,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 34.2857,
					beat = 100.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 34.2857,
					beat = 100.0,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 34.4571,
					beat = 100.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 34.4571,
					beat = 100.4999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 34.6286,
					beat = 101.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 34.6286,
					beat = 101.0001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 34.9714,
					beat = 102.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 34.9714,
					beat = 102.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 35.3143,
					beat = 103.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 35.3143,
					beat = 103.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 35.6571,
					beat = 103.9999,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 35.6571,
					beat = 103.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 36.0,
					beat = 105.0,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 36.0,
					beat = 105.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 36.1714,
					beat = 105.5,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 36.1714,
					beat = 105.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 36.4286,
					beat = 106.2501,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 36.4286,
					beat = 106.2501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 36.6,
					beat = 106.75,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 36.6,
					beat = 106.75,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 36.7714,
					beat = 107.25,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 36.7714,
					beat = 107.25,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 37.0286,
					beat = 108.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 37.0286,
					beat = 108.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 37.3714,
					beat = 109.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 37.3714,
					beat = 109.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 37.5428,
					beat = 109.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 37.5428,
					beat = 109.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 37.8,
					beat = 110.25,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 37.8,
					beat = 110.25,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 37.9714,
					beat = 110.75,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 37.9714,
					beat = 110.75,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 38.1428,
					beat = 111.2499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 38.1428,
					beat = 111.2499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 38.4,
					beat = 112.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 38.4,
					beat = 112.0,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 38.7428,
					beat = 112.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 38.7428,
					beat = 112.9999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 38.9143,
					beat = 113.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 38.9143,
					beat = 113.5001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 39.1714,
					beat = 114.25,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 39.1714,
					beat = 114.25,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 39.3428,
					beat = 114.7499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 39.3428,
					beat = 114.7499,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 39.5143,
					beat = 115.2501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 39.5143,
					beat = 115.2501,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 39.7714,
					beat = 116.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 39.7714,
					beat = 116.0,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 39.9428,
					beat = 116.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 39.9428,
					beat = 116.4999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 40.1143,
					beat = 117.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 40.1143,
					beat = 117.0001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 40.4571,
					beat = 117.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 40.4571,
					beat = 117.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 40.8,
					beat = 119.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 40.8,
					beat = 119.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 41.1428,
					beat = 119.9999,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 41.1428,
					beat = 119.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 41.4857,
					beat = 121.0,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 41.4857,
					beat = 121.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 41.6571,
					beat = 121.4999,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 41.6571,
					beat = 121.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 41.9143,
					beat = 122.2501,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 41.9143,
					beat = 122.2501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 42.0857,
					beat = 122.75,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 42.0857,
					beat = 122.75,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 42.2571,
					beat = 123.2499,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 42.2571,
					beat = 123.2499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 42.5143,
					beat = 124.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 42.5143,
					beat = 124.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 42.8571,
					beat = 124.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 42.8571,
					beat = 124.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 43.0286,
					beat = 125.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 43.0286,
					beat = 125.5001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 43.2857,
					beat = 126.25,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 43.2857,
					beat = 126.25,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 43.4571,
					beat = 126.7499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 43.4571,
					beat = 126.7499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 43.6286,
					beat = 127.2501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 43.6286,
					beat = 127.2501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 43.8857,
					beat = 128.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 43.8857,
					beat = 128.0,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 44.2286,
					beat = 129.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 44.2286,
					beat = 129.0001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 44.4,
					beat = 129.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 44.4,
					beat = 129.5001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 44.6571,
					beat = 130.2499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 44.6571,
					beat = 130.2499,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 44.8286,
					beat = 130.7501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 44.8286,
					beat = 130.7501,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 45.0,
					beat = 131.2501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 45.0,
					beat = 131.2501,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 45.2571,
					beat = 131.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 45.2571,
					beat = 131.9999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 45.4286,
					beat = 132.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 45.4286,
					beat = 132.5001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 45.6,
					beat = 133.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 45.6,
					beat = 133.0001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 45.9428,
					beat = 133.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 45.9428,
					beat = 133.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 46.2857,
					beat = 135.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 46.2857,
					beat = 135.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 46.6286,
					beat = 136.0001,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 46.6286,
					beat = 136.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 46.9714,
					beat = 137.0,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 46.9714,
					beat = 137.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 47.1428,
					beat = 137.4999,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 47.1428,
					beat = 137.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 47.4,
					beat = 138.2501,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 47.4,
					beat = 138.2501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 47.5714,
					beat = 138.75,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 47.5714,
					beat = 138.75,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 47.7428,
					beat = 139.2499,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 47.7428,
					beat = 139.2499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 48.0,
					beat = 140.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 48.0,
					beat = 140.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 48.3428,
					beat = 140.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 48.3428,
					beat = 140.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 48.5143,
					beat = 141.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 48.5143,
					beat = 141.5001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 48.7714,
					beat = 142.25,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 48.7714,
					beat = 142.25,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 48.9428,
					beat = 142.7499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 48.9428,
					beat = 142.7499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 49.1143,
					beat = 143.2501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 49.1143,
					beat = 143.2501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 49.3714,
					beat = 144.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 49.3714,
					beat = 144.0,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 49.7143,
					beat = 145.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 49.7143,
					beat = 145.0001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 49.8857,
					beat = 145.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 49.8857,
					beat = 145.5,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 50.1428,
					beat = 146.2499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 50.1428,
					beat = 146.2499,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 50.3143,
					beat = 146.7501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 50.3143,
					beat = 146.7501,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 50.4857,
					beat = 147.25,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 50.4857,
					beat = 147.25,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 50.7428,
					beat = 147.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 50.7428,
					beat = 147.9999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 50.9143,
					beat = 148.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 50.9143,
					beat = 148.5001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 51.0857,
					beat = 149.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 51.0857,
					beat = 149.0,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 51.4286,
					beat = 150.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 51.4286,
					beat = 150.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 51.7714,
					beat = 151.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 51.7714,
					beat = 151.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 52.1143,
					beat = 152.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 52.1143,
					beat = 152.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 52.6285,
					beat = 153.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 52.6285,
					beat = 153.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 53.3143,
					beat = 155.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 53.3143,
					beat = 155.5001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 53.4857,
					beat = 156.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 53.4857,
					beat = 156.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 53.6571,
					beat = 156.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 53.6571,
					beat = 156.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 54.0,
					beat = 157.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 54.0,
					beat = 157.5001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 54.1714,
					beat = 158.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 54.1714,
					beat = 158.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 54.3428,
					beat = 158.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 54.3428,
					beat = 158.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 54.5143,
					beat = 159.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 54.5143,
					beat = 159.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 54.8571,
					beat = 159.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 54.8571,
					beat = 159.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 55.3714,
					beat = 161.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 55.3714,
					beat = 161.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 56.0571,
					beat = 163.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 56.0571,
					beat = 163.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 56.4,
					beat = 164.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 56.4,
					beat = 164.5001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 56.9143,
					beat = 166.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 56.9143,
					beat = 166.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 57.0857,
					beat = 166.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 57.0857,
					beat = 166.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 57.2571,
					beat = 166.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 57.2571,
					beat = 166.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 57.6,
					beat = 168.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 57.6,
					beat = 168.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 58.1143,
					beat = 169.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 58.1143,
					beat = 169.5001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 58.8,
					beat = 171.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 58.8,
					beat = 171.5001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 58.9714,
					beat = 172.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 58.9714,
					beat = 172.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 59.1428,
					beat = 172.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 59.1428,
					beat = 172.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 59.4857,
					beat = 173.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 59.4857,
					beat = 173.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 59.6571,
					beat = 173.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 59.6571,
					beat = 173.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 59.8285,
					beat = 174.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 59.8285,
					beat = 174.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 60.0,
					beat = 175.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 60.0,
					beat = 175.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 60.3428,
					beat = 175.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 60.3428,
					beat = 175.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 60.8571,
					beat = 177.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 60.8571,
					beat = 177.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 61.5428,
					beat = 179.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 61.5428,
					beat = 179.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 61.8857,
					beat = 180.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 61.8857,
					beat = 180.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 62.4,
					beat = 182.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 62.4,
					beat = 182.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 62.5714,
					beat = 182.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 62.5714,
					beat = 182.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 62.7428,
					beat = 182.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 62.7428,
					beat = 182.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 63.0857,
					beat = 184.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 63.0857,
					beat = 184.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 63.6,
					beat = 185.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 63.6,
					beat = 185.5001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 64.2857,
					beat = 187.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 64.2857,
					beat = 187.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 64.4571,
					beat = 188.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 64.4571,
					beat = 188.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 64.6285,
					beat = 188.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 64.6285,
					beat = 188.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 64.9714,
					beat = 189.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 64.9714,
					beat = 189.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 65.1428,
					beat = 189.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 65.1428,
					beat = 189.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 65.3143,
					beat = 190.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 65.3143,
					beat = 190.5001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 65.4857,
					beat = 191.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 65.4857,
					beat = 191.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 65.8285,
					beat = 191.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 65.8285,
					beat = 191.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 66.3428,
					beat = 193.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 66.3428,
					beat = 193.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 67.0285,
					beat = 195.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 67.0285,
					beat = 195.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 67.3714,
					beat = 196.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 67.3714,
					beat = 196.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 67.8857,
					beat = 198.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 67.8857,
					beat = 198.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 68.0571,
					beat = 198.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 68.0571,
					beat = 198.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 68.2285,
					beat = 198.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 68.2285,
					beat = 198.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 68.5714,
					beat = 200.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 68.5714,
					beat = 200.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 69.0857,
					beat = 201.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 69.0857,
					beat = 201.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 69.7714,
					beat = 203.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 69.7714,
					beat = 203.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 69.9428,
					beat = 203.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 69.9428,
					beat = 203.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 70.1143,
					beat = 204.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 70.1143,
					beat = 204.5001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 70.4571,
					beat = 205.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 70.4571,
					beat = 205.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 70.6285,
					beat = 205.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 70.6285,
					beat = 205.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 70.8,
					beat = 206.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 70.8,
					beat = 206.5001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 70.9714,
					beat = 207.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 70.9714,
					beat = 207.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 71.3143,
					beat = 208.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 71.3143,
					beat = 208.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 71.8285,
					beat = 209.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 71.8285,
					beat = 209.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 72.5143,
					beat = 211.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 72.5143,
					beat = 211.5001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 72.8571,
					beat = 212.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 72.8571,
					beat = 212.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 73.3714,
					beat = 214.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 73.3714,
					beat = 214.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 73.5428,
					beat = 214.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 73.5428,
					beat = 214.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 73.7143,
					beat = 215.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 73.7143,
					beat = 215.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 76.8,
					beat = 224.0001,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 76.8,
					beat = 224.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 77.1428,
					beat = 224.9999,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 77.1428,
					beat = 224.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 77.3143,
					beat = 225.5001,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 77.3143,
					beat = 225.5001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 77.5714,
					beat = 226.25,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 77.5714,
					beat = 226.25,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 77.7428,
					beat = 226.7499,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 77.7428,
					beat = 226.7499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 77.9143,
					beat = 227.2501,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 77.9143,
					beat = 227.2501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 78.1714,
					beat = 228.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 78.1714,
					beat = 228.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 78.5143,
					beat = 229.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 78.5143,
					beat = 229.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 78.6857,
					beat = 229.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 78.6857,
					beat = 229.5001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 78.9428,
					beat = 230.2499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 78.9428,
					beat = 230.2499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 79.1143,
					beat = 230.7501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 79.1143,
					beat = 230.7501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 79.2857,
					beat = 231.2501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 79.2857,
					beat = 231.2501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 79.5428,
					beat = 231.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 79.5428,
					beat = 231.9999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 79.8857,
					beat = 233.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 79.8857,
					beat = 233.0001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 80.0571,
					beat = 233.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 80.0571,
					beat = 233.5,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 80.3143,
					beat = 234.2501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 80.3143,
					beat = 234.2501,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 80.4857,
					beat = 234.7501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 80.4857,
					beat = 234.7501,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 80.6571,
					beat = 235.25,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 80.6571,
					beat = 235.25,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 80.9143,
					beat = 236.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 80.9143,
					beat = 236.0001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 81.0857,
					beat = 236.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 81.0857,
					beat = 236.5001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 81.2571,
					beat = 237.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 81.2571,
					beat = 237.0,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 81.6,
					beat = 238.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 81.6,
					beat = 238.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 81.9428,
					beat = 238.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 81.9428,
					beat = 238.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 82.2857,
					beat = 240.0001,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 82.2857,
					beat = 240.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 82.6285,
					beat = 240.9999,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 82.6285,
					beat = 240.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 82.8,
					beat = 241.5001,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 82.8,
					beat = 241.5001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 83.0571,
					beat = 242.25,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 83.0571,
					beat = 242.25,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 83.2285,
					beat = 242.7499,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 83.2285,
					beat = 242.7499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 83.4,
					beat = 243.2501,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 83.4,
					beat = 243.2501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 83.6571,
					beat = 244.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 83.6571,
					beat = 244.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 84.0,
					beat = 245.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 84.0,
					beat = 245.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 84.1714,
					beat = 245.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 84.1714,
					beat = 245.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 84.4285,
					beat = 246.2499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 84.4285,
					beat = 246.2499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 84.6,
					beat = 246.7501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 84.6,
					beat = 246.7501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 84.7714,
					beat = 247.25,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 84.7714,
					beat = 247.25,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 85.0285,
					beat = 247.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 85.0285,
					beat = 247.9999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 85.3714,
					beat = 249.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 85.3714,
					beat = 249.0,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 85.5428,
					beat = 249.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 85.5428,
					beat = 249.4999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 85.8,
					beat = 250.2501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 85.8,
					beat = 250.2501,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 85.9714,
					beat = 250.75,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 85.9714,
					beat = 250.75,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 86.1428,
					beat = 251.2499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 86.1428,
					beat = 251.2499,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 86.4,
					beat = 252.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 86.4,
					beat = 252.0001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 86.5714,
					beat = 252.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 86.5714,
					beat = 252.5,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 86.7428,
					beat = 252.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 86.7428,
					beat = 252.9999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 87.0857,
					beat = 254.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 87.0857,
					beat = 254.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 87.4285,
					beat = 254.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 87.4285,
					beat = 254.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 87.7714,
					beat = 256.0,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 87.7714,
					beat = 256.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 88.1142,
					beat = 256.9999,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 88.1142,
					beat = 256.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 88.2857,
					beat = 257.5001,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 88.2857,
					beat = 257.5001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 88.5428,
					beat = 258.2499,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 88.5428,
					beat = 258.2499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 88.7142,
					beat = 258.7499,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 88.7142,
					beat = 258.7499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 88.8857,
					beat = 259.2501,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 88.8857,
					beat = 259.2501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 89.1428,
					beat = 259.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 89.1428,
					beat = 259.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 89.4857,
					beat = 261.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 89.4857,
					beat = 261.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 89.6571,
					beat = 261.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 89.6571,
					beat = 261.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 89.9142,
					beat = 262.2499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 89.9142,
					beat = 262.2499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 90.0857,
					beat = 262.7501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 90.0857,
					beat = 262.7501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 90.2571,
					beat = 263.25,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 90.2571,
					beat = 263.25,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 90.5142,
					beat = 263.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 90.5142,
					beat = 263.9999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 90.8571,
					beat = 265.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 90.8571,
					beat = 265.0,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 91.0285,
					beat = 265.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 91.0285,
					beat = 265.4999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 91.2857,
					beat = 266.2501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 91.2857,
					beat = 266.2501,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 91.4571,
					beat = 266.75,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 91.4571,
					beat = 266.75,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 91.6285,
					beat = 267.2499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 91.6285,
					beat = 267.2499,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 91.8857,
					beat = 268.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 91.8857,
					beat = 268.0001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 92.0571,
					beat = 268.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 92.0571,
					beat = 268.5,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 92.2285,
					beat = 268.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 92.2285,
					beat = 268.9999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 92.5714,
					beat = 270.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 92.5714,
					beat = 270.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 92.9142,
					beat = 270.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 92.9142,
					beat = 270.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 93.2571,
					beat = 272.0,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 93.2571,
					beat = 272.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 93.6,
					beat = 273.0001,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 93.6,
					beat = 273.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 93.7714,
					beat = 273.5,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 93.7714,
					beat = 273.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 94.0285,
					beat = 274.2499,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 94.0285,
					beat = 274.2499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 94.2,
					beat = 274.7501,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 94.2,
					beat = 274.7501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 94.3714,
					beat = 275.25,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 94.3714,
					beat = 275.25,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 94.6285,
					beat = 275.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 94.6285,
					beat = 275.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 94.9714,
					beat = 277.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 94.9714,
					beat = 277.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 95.1428,
					beat = 277.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 95.1428,
					beat = 277.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 95.4,
					beat = 278.2501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 95.4,
					beat = 278.2501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 95.5714,
					beat = 278.75,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 95.5714,
					beat = 278.75,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 95.7428,
					beat = 279.2499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 95.7428,
					beat = 279.2499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 96.0,
					beat = 280.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 96.0,
					beat = 280.0001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 96.3428,
					beat = 281.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 96.3428,
					beat = 281.0,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 96.5142,
					beat = 281.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 96.5142,
					beat = 281.4999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 96.7714,
					beat = 282.25,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 96.7714,
					beat = 282.25,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 96.9428,
					beat = 282.75,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 96.9428,
					beat = 282.75,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 97.1142,
					beat = 283.2499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 97.1142,
					beat = 283.2499,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 97.3714,
					beat = 284.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 97.3714,
					beat = 284.0,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 97.5428,
					beat = 284.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 97.5428,
					beat = 284.5,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 97.7142,
					beat = 284.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 97.7142,
					beat = 284.9999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 98.0571,
					beat = 286.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 98.0571,
					beat = 286.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 98.4,
					beat = 287.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 98.4,
					beat = 287.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 98.7428,
					beat = 288.0,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 98.7428,
					beat = 288.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 99.0857,
					beat = 289.0001,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 99.0857,
					beat = 289.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 99.2571,
					beat = 289.5,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 99.2571,
					beat = 289.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 99.5142,
					beat = 290.2499,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 99.5142,
					beat = 290.2499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 99.6857,
					beat = 290.7501,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 99.6857,
					beat = 290.7501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 99.8571,
					beat = 291.25,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 99.8571,
					beat = 291.25,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 100.1142,
					beat = 291.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 100.1142,
					beat = 291.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 100.4571,
					beat = 293.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 100.4571,
					beat = 293.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 100.6285,
					beat = 293.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 100.6285,
					beat = 293.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 100.8857,
					beat = 294.2501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 100.8857,
					beat = 294.2501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 101.0571,
					beat = 294.75,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 101.0571,
					beat = 294.75,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 101.2285,
					beat = 295.2499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 101.2285,
					beat = 295.2499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 101.4857,
					beat = 296.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 101.4857,
					beat = 296.0001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 101.8285,
					beat = 296.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 101.8285,
					beat = 296.9999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 102.0,
					beat = 297.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 102.0,
					beat = 297.5001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 102.2571,
					beat = 298.25,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 102.2571,
					beat = 298.25,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 102.4285,
					beat = 298.7499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 102.4285,
					beat = 298.7499,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 102.6,
					beat = 299.2501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 102.6,
					beat = 299.2501,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 102.8571,
					beat = 300.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 102.8571,
					beat = 300.0,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 103.0285,
					beat = 300.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 103.0285,
					beat = 300.4999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 103.2,
					beat = 301.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 103.2,
					beat = 301.0001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 103.5428,
					beat = 302.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 103.5428,
					beat = 302.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 103.8857,
					beat = 303.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 103.8857,
					beat = 303.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 104.2285,
					beat = 303.9999,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 104.2285,
					beat = 303.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 104.5714,
					beat = 305.0,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 104.5714,
					beat = 305.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 104.7428,
					beat = 305.5,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 104.7428,
					beat = 305.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 105.0,
					beat = 306.2501,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 105.0,
					beat = 306.2501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 105.1714,
					beat = 306.75,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 105.1714,
					beat = 306.75,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 105.3428,
					beat = 307.25,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 105.3428,
					beat = 307.25,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 105.6,
					beat = 308.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 105.6,
					beat = 308.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 105.9428,
					beat = 309.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 105.9428,
					beat = 309.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 106.1142,
					beat = 309.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 106.1142,
					beat = 309.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 106.3714,
					beat = 310.25,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 106.3714,
					beat = 310.25,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 106.5428,
					beat = 310.75,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 106.5428,
					beat = 310.75,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 106.7142,
					beat = 311.2499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 106.7142,
					beat = 311.2499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 106.9714,
					beat = 312.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 106.9714,
					beat = 312.0,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 107.3142,
					beat = 312.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 107.3142,
					beat = 312.9999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 107.4857,
					beat = 313.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 107.4857,
					beat = 313.5001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 107.7428,
					beat = 314.25,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 107.7428,
					beat = 314.25,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 107.9142,
					beat = 314.7499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 107.9142,
					beat = 314.7499,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 108.0857,
					beat = 315.2501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 108.0857,
					beat = 315.2501,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 108.3428,
					beat = 316.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 108.3428,
					beat = 316.0,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 108.5142,
					beat = 316.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 108.5142,
					beat = 316.4999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 108.6857,
					beat = 317.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 108.6857,
					beat = 317.0001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 109.0285,
					beat = 317.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 109.0285,
					beat = 317.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 109.3714,
					beat = 319.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 109.3714,
					beat = 319.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 109.7142,
					beat = 319.9999,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 109.7142,
					beat = 319.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 110.0571,
					beat = 321.0,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 110.0571,
					beat = 321.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 110.2285,
					beat = 321.4999,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 110.2285,
					beat = 321.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 110.4857,
					beat = 322.2501,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 110.4857,
					beat = 322.2501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 110.6571,
					beat = 322.75,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 110.6571,
					beat = 322.75,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 110.8285,
					beat = 323.2499,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 110.8285,
					beat = 323.2499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 111.0857,
					beat = 324.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 111.0857,
					beat = 324.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 111.4285,
					beat = 324.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 111.4285,
					beat = 324.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 111.6,
					beat = 325.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 111.6,
					beat = 325.5001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 111.8571,
					beat = 326.25,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 111.8571,
					beat = 326.25,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 112.0285,
					beat = 326.7499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 112.0285,
					beat = 326.7499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 112.2,
					beat = 327.2501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 112.2,
					beat = 327.2501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 112.4571,
					beat = 328.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 112.4571,
					beat = 328.0,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 112.8,
					beat = 329.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 112.8,
					beat = 329.0001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 112.9714,
					beat = 329.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 112.9714,
					beat = 329.5001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 113.2285,
					beat = 330.2499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 113.2285,
					beat = 330.2499,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 113.4,
					beat = 330.7501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 113.4,
					beat = 330.7501,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 113.5714,
					beat = 331.2501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 113.5714,
					beat = 331.2501,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 113.8285,
					beat = 331.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 113.8285,
					beat = 331.9999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 114.0,
					beat = 332.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 114.0,
					beat = 332.5001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 114.1714,
					beat = 333.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 114.1714,
					beat = 333.0001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 114.5142,
					beat = 333.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 114.5142,
					beat = 333.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 114.8571,
					beat = 335.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 114.8571,
					beat = 335.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 115.2,
					beat = 336.0001,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 115.2,
					beat = 336.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 115.5428,
					beat = 337.0,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 115.5428,
					beat = 337.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 115.7142,
					beat = 337.4999,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 115.7142,
					beat = 337.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 115.9714,
					beat = 338.2501,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 115.9714,
					beat = 338.2501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 116.1428,
					beat = 338.75,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 116.1428,
					beat = 338.75,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 116.3142,
					beat = 339.2499,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 116.3142,
					beat = 339.2499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 116.5714,
					beat = 340.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 116.5714,
					beat = 340.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 116.9142,
					beat = 340.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 116.9142,
					beat = 340.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 117.0857,
					beat = 341.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 117.0857,
					beat = 341.5001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 117.3428,
					beat = 342.25,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 117.3428,
					beat = 342.25,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 117.5142,
					beat = 342.7499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 117.5142,
					beat = 342.7499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 117.6857,
					beat = 343.2501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 117.6857,
					beat = 343.2501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 117.9428,
					beat = 344.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 117.9428,
					beat = 344.0,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 118.2857,
					beat = 345.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 118.2857,
					beat = 345.0001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 118.4571,
					beat = 345.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 118.4571,
					beat = 345.5,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 118.7142,
					beat = 346.2499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 118.7142,
					beat = 346.2499,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 118.8857,
					beat = 346.7501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 118.8857,
					beat = 346.7501,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 119.0571,
					beat = 347.25,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 119.0571,
					beat = 347.25,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 119.3142,
					beat = 347.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 119.3142,
					beat = 347.9999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 119.4857,
					beat = 348.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 119.4857,
					beat = 348.5001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 119.6571,
					beat = 349.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 119.6571,
					beat = 349.0,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 119.9999,
					beat = 349.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 119.9999,
					beat = 349.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 120.3428,
					beat = 351.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 120.3428,
					beat = 351.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 120.6857,
					beat = 352.0001,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 120.6857,
					beat = 352.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 121.0285,
					beat = 352.9999,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 121.0285,
					beat = 352.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 121.1999,
					beat = 353.4999,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 121.1999,
					beat = 353.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 121.4571,
					beat = 354.25,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 121.4571,
					beat = 354.25,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 121.6285,
					beat = 354.7499,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 121.6285,
					beat = 354.7499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 121.7999,
					beat = 355.2499,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 121.7999,
					beat = 355.2499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 122.0571,
					beat = 356.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 122.0571,
					beat = 356.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 122.3999,
					beat = 356.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 122.3999,
					beat = 356.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 122.5714,
					beat = 357.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 122.5714,
					beat = 357.5001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 122.8285,
					beat = 358.2499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 122.8285,
					beat = 358.2499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 122.9999,
					beat = 358.7499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 122.9999,
					beat = 358.7499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 123.1714,
					beat = 359.2501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 123.1714,
					beat = 359.2501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 123.4285,
					beat = 359.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 123.4285,
					beat = 359.9999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 123.7714,
					beat = 361.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 123.7714,
					beat = 361.0001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 123.9428,
					beat = 361.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 123.9428,
					beat = 361.5,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 124.1999,
					beat = 362.2499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 124.1999,
					beat = 362.2499,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 124.3714,
					beat = 362.7501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 124.3714,
					beat = 362.7501,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 124.5428,
					beat = 363.25,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 124.5428,
					beat = 363.25,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 124.7999,
					beat = 363.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 124.7999,
					beat = 363.9999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 124.9714,
					beat = 364.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 124.9714,
					beat = 364.5001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 125.1428,
					beat = 365.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 125.1428,
					beat = 365.0,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 125.4857,
					beat = 366.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 125.4857,
					beat = 366.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 125.8285,
					beat = 366.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 125.8285,
					beat = 366.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 126.1714,
					beat = 368.0001,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 126.1714,
					beat = 368.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 126.5142,
					beat = 368.9999,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 126.5142,
					beat = 368.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 126.6857,
					beat = 369.5001,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 126.6857,
					beat = 369.5001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 126.9428,
					beat = 370.25,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 126.9428,
					beat = 370.25,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 127.1142,
					beat = 370.7499,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 127.1142,
					beat = 370.7499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 127.2857,
					beat = 371.2501,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 127.2857,
					beat = 371.2501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 127.5428,
					beat = 372.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 127.5428,
					beat = 372.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 127.8857,
					beat = 373.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 127.8857,
					beat = 373.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 128.0571,
					beat = 373.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 128.0571,
					beat = 373.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 128.3142,
					beat = 374.2499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 128.3142,
					beat = 374.2499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 128.4857,
					beat = 374.7501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 128.4857,
					beat = 374.7501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 128.6571,
					beat = 375.25,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 128.6571,
					beat = 375.25,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 128.9142,
					beat = 375.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 128.9142,
					beat = 375.9999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 129.2571,
					beat = 377.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 129.2571,
					beat = 377.0,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 129.4285,
					beat = 377.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 129.4285,
					beat = 377.4999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 129.6857,
					beat = 378.2501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 129.6857,
					beat = 378.2501,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 129.8571,
					beat = 378.75,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 129.8571,
					beat = 378.75,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 130.0285,
					beat = 379.2499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 130.0285,
					beat = 379.2499,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 130.2857,
					beat = 380.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 130.2857,
					beat = 380.0001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 130.4571,
					beat = 380.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 130.4571,
					beat = 380.5,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 130.6285,
					beat = 381.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 130.6285,
					beat = 381.0,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 130.9714,
					beat = 382.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 130.9714,
					beat = 382.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 131.3142,
					beat = 382.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 131.3142,
					beat = 382.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 131.6571,
					beat = 384.0,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 131.6571,
					beat = 384.0,
					lane = 4,
					note = 77,
					velocity = 83
				}
			}
		},
		Keyboard = {
			Notes = {
				{
					time = 2.7429,
					beat = 8.0001,
					lane = 4,
					note = 89,
					velocity = 117
				},
				{
					time = 4.1143,
					beat = 12.0,
					lane = 2,
					note = 86,
					velocity = 117
				},
				{
					time = 5.4857,
					beat = 16.0,
					lane = 3,
					note = 88,
					velocity = 117
				},
				{
					time = 8.2286,
					beat = 24.0001,
					lane = 2,
					note = 86,
					velocity = 117
				},
				{
					time = 9.6,
					beat = 28.0,
					lane = 1,
					note = 84,
					velocity = 117
				},
				{
					time = 10.9714,
					beat = 31.9999,
					lane = 4,
					note = 89,
					velocity = 117
				},
				{
					time = 13.7143,
					beat = 40.0001,
					lane = 2,
					note = 86,
					velocity = 117
				},
				{
					time = 15.0857,
					beat = 44.0,
					lane = 1,
					note = 84,
					velocity = 117
				},
				{
					time = 16.4571,
					beat = 47.9999,
					lane = 4,
					note = 89,
					velocity = 117
				},
				{
					time = 19.2,
					beat = 56.0,
					lane = 3,
					note = 88,
					velocity = 87
				},
				{
					time = 19.7143,
					beat = 57.5001,
					lane = 3,
					note = 88,
					velocity = 105
				},
				{
					time = 20.5714,
					beat = 59.9999,
					lane = 1,
					note = 84,
					velocity = 87
				},
				{
					time = 20.7428,
					beat = 60.4999,
					lane = 1,
					note = 84,
					velocity = 105
				},
				{
					time = 20.9143,
					beat = 61.0001,
					lane = 1,
					note = 84,
					velocity = 87
				},
				{
					time = 21.0857,
					beat = 61.5,
					lane = 1,
					note = 84,
					velocity = 105
				},
				{
					time = 21.2571,
					beat = 61.9999,
					lane = 3,
					note = 88,
					velocity = 87
				},
				{
					time = 21.4286,
					beat = 62.5001,
					lane = 3,
					note = 88,
					velocity = 105
				},
				{
					time = 21.6,
					beat = 63.0,
					lane = 3,
					note = 88,
					velocity = 87
				},
				{
					time = 21.9428,
					beat = 63.9999,
					lane = 4,
					note = 89,
					velocity = 87
				},
				{
					time = 22.4571,
					beat = 65.4999,
					lane = 4,
					note = 89,
					velocity = 105
				},
				{
					time = 23.1428,
					beat = 67.4999,
					lane = 1,
					note = 84,
					velocity = 89
				},
				{
					time = 23.3143,
					beat = 68.0001,
					lane = 3,
					note = 88,
					velocity = 87
				},
				{
					time = 23.4857,
					beat = 68.5,
					lane = 3,
					note = 88,
					velocity = 105
				},
				{
					time = 23.6571,
					beat = 68.9999,
					lane = 3,
					note = 88,
					velocity = 87
				},
				{
					time = 23.8286,
					beat = 69.5001,
					lane = 3,
					note = 88,
					velocity = 105
				},
				{
					time = 24.0,
					beat = 70.0,
					lane = 2,
					note = 86,
					velocity = 87
				},
				{
					time = 24.1714,
					beat = 70.4999,
					lane = 2,
					note = 86,
					velocity = 105
				},
				{
					time = 24.3428,
					beat = 70.9999,
					lane = 2,
					note = 86,
					velocity = 87
				},
				{
					time = 24.6857,
					beat = 72.0,
					lane = 1,
					note = 84,
					velocity = 87
				},
				{
					time = 25.2,
					beat = 73.5,
					lane = 1,
					note = 84,
					velocity = 105
				},
				{
					time = 25.8857,
					beat = 75.5,
					lane = 2,
					note = 86,
					velocity = 89
				},
				{
					time = 26.0571,
					beat = 75.9999,
					lane = 3,
					note = 88,
					velocity = 87
				},
				{
					time = 26.2286,
					beat = 76.5001,
					lane = 3,
					note = 88,
					velocity = 105
				},
				{
					time = 26.4,
					beat = 77.0,
					lane = 3,
					note = 88,
					velocity = 87
				},
				{
					time = 26.5714,
					beat = 77.4999,
					lane = 3,
					note = 88,
					velocity = 105
				},
				{
					time = 26.7428,
					beat = 77.9999,
					lane = 4,
					note = 89,
					velocity = 87
				},
				{
					time = 26.9143,
					beat = 78.5001,
					lane = 4,
					note = 89,
					velocity = 105
				},
				{
					time = 27.0857,
					beat = 79.0,
					lane = 4,
					note = 89,
					velocity = 87
				},
				{
					time = 27.4286,
					beat = 80.0001,
					lane = 2,
					note = 86,
					velocity = 87
				},
				{
					time = 27.9428,
					beat = 81.4999,
					lane = 2,
					note = 86,
					velocity = 105
				},
				{
					time = 28.6286,
					beat = 83.5001,
					lane = 2,
					note = 86,
					velocity = 89
				},
				{
					time = 28.8,
					beat = 84.0,
					lane = 3,
					note = 88,
					velocity = 87
				},
				{
					time = 29.1428,
					beat = 84.9999,
					lane = 2,
					note = 86,
					velocity = 87
				},
				{
					time = 30.1714,
					beat = 88.0,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 30.5143,
					beat = 89.0001,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 30.6857,
					beat = 89.5,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 30.9428,
					beat = 90.2499,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 31.1143,
					beat = 90.7501,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 31.2857,
					beat = 91.25,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 31.5428,
					beat = 91.9999,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 31.8857,
					beat = 93.0,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 32.0571,
					beat = 93.4999,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 32.3143,
					beat = 94.2501,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 32.4857,
					beat = 94.75,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 32.6571,
					beat = 95.2499,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 32.9143,
					beat = 96.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 33.2571,
					beat = 96.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 33.4286,
					beat = 97.5001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 33.6857,
					beat = 98.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 33.8571,
					beat = 98.7499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 34.0286,
					beat = 99.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 34.2857,
					beat = 100.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 34.4571,
					beat = 100.4999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 34.6286,
					beat = 101.0001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 34.9714,
					beat = 102.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 35.3143,
					beat = 103.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 35.6571,
					beat = 103.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 36.0,
					beat = 105.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 36.1714,
					beat = 105.5,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 36.4286,
					beat = 106.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 36.6,
					beat = 106.75,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 36.7714,
					beat = 107.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 37.0286,
					beat = 108.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 37.3714,
					beat = 109.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 37.5428,
					beat = 109.4999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 37.8,
					beat = 110.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 37.9714,
					beat = 110.75,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 38.1428,
					beat = 111.2499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 38.4,
					beat = 112.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 38.7428,
					beat = 112.9999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 38.9143,
					beat = 113.5001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 39.1714,
					beat = 114.25,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 39.3428,
					beat = 114.7499,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 39.5143,
					beat = 115.2501,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 39.7714,
					beat = 116.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 39.9428,
					beat = 116.4999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 40.1143,
					beat = 117.0001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 40.4571,
					beat = 117.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 40.8,
					beat = 119.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 41.1428,
					beat = 119.9999,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 41.4857,
					beat = 121.0,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 41.6571,
					beat = 121.4999,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 41.9143,
					beat = 122.2501,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 42.0857,
					beat = 122.75,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 42.2571,
					beat = 123.2499,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 42.5143,
					beat = 124.0001,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 42.8571,
					beat = 124.9999,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 43.0286,
					beat = 125.5001,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 43.2857,
					beat = 126.25,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 43.4571,
					beat = 126.7499,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 43.6286,
					beat = 127.2501,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 43.8857,
					beat = 128.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 44.2286,
					beat = 129.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 44.4,
					beat = 129.5001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 44.6571,
					beat = 130.2499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 44.8286,
					beat = 130.7501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 45.0,
					beat = 131.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 45.2571,
					beat = 131.9999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 45.4286,
					beat = 132.5001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 45.6,
					beat = 133.0001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 45.9428,
					beat = 133.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 46.2857,
					beat = 135.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 46.6286,
					beat = 136.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 46.9714,
					beat = 137.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 47.1428,
					beat = 137.4999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 47.4,
					beat = 138.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 47.5714,
					beat = 138.75,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 47.7428,
					beat = 139.2499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 48.0,
					beat = 140.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 48.3428,
					beat = 140.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 48.5143,
					beat = 141.5001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 48.7714,
					beat = 142.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 48.9428,
					beat = 142.7499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 49.1143,
					beat = 143.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 49.3714,
					beat = 144.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 49.7143,
					beat = 145.0001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 49.8857,
					beat = 145.5,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 50.1428,
					beat = 146.2499,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 50.3143,
					beat = 146.7501,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 50.4857,
					beat = 147.25,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 50.7428,
					beat = 147.9999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 50.9143,
					beat = 148.5001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 51.0857,
					beat = 149.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 51.4286,
					beat = 150.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 51.7714,
					beat = 151.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 52.1143,
					beat = 152.0001,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 52.4571,
					beat = 152.9999,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 52.6285,
					beat = 153.4999,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 52.8857,
					beat = 154.25,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 53.0571,
					beat = 154.7499,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 53.2285,
					beat = 155.2499,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 53.4857,
					beat = 156.0,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 53.8285,
					beat = 156.9999,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 54.0,
					beat = 157.5001,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 54.2571,
					beat = 158.2499,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 54.4285,
					beat = 158.7499,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 54.6,
					beat = 159.2501,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 54.8571,
					beat = 159.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 55.2,
					beat = 161.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 55.3714,
					beat = 161.5,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 55.6285,
					beat = 162.2499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 55.8,
					beat = 162.7501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 55.9714,
					beat = 163.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 56.2285,
					beat = 163.9999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 56.4,
					beat = 164.5001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 56.5714,
					beat = 165.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 56.9143,
					beat = 166.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 57.2571,
					beat = 166.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 57.6,
					beat = 168.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 57.9428,
					beat = 168.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 58.1143,
					beat = 169.5001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 58.3714,
					beat = 170.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 58.5428,
					beat = 170.7499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 58.7143,
					beat = 171.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 58.9714,
					beat = 172.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 59.3143,
					beat = 173.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 59.4857,
					beat = 173.5,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 59.7428,
					beat = 174.2499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 59.9143,
					beat = 174.7501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 60.0857,
					beat = 175.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 60.3428,
					beat = 175.9999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 60.6857,
					beat = 177.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 60.8571,
					beat = 177.4999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 61.1143,
					beat = 178.2501,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 61.2857,
					beat = 178.75,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 61.4571,
					beat = 179.2499,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 61.7143,
					beat = 180.0001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 61.8857,
					beat = 180.5,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 62.0571,
					beat = 181.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 62.4,
					beat = 182.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 62.7428,
					beat = 182.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 63.0857,
					beat = 184.0,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 63.4285,
					beat = 184.9999,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 63.6,
					beat = 185.5001,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 63.8571,
					beat = 186.25,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 64.0285,
					beat = 186.7499,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 64.2,
					beat = 187.2501,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 64.4571,
					beat = 188.0,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 64.8,
					beat = 189.0001,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 64.9714,
					beat = 189.5,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 65.2285,
					beat = 190.2499,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 65.4,
					beat = 190.7501,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 65.5714,
					beat = 191.25,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 65.8285,
					beat = 191.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 66.1714,
					beat = 193.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 66.3428,
					beat = 193.4999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 66.6,
					beat = 194.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 66.7714,
					beat = 194.75,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 66.9428,
					beat = 195.2499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 67.2,
					beat = 196.0001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 67.3714,
					beat = 196.5,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 67.5428,
					beat = 196.9999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 67.8857,
					beat = 198.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 68.2285,
					beat = 198.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 68.5714,
					beat = 200.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 68.9143,
					beat = 201.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 69.0857,
					beat = 201.5,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 69.3428,
					beat = 202.2499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 69.5143,
					beat = 202.7501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 69.6857,
					beat = 203.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 69.9428,
					beat = 203.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 70.2857,
					beat = 205.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 70.4571,
					beat = 205.5,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 70.7143,
					beat = 206.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 70.8857,
					beat = 206.75,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 71.0571,
					beat = 207.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 71.3143,
					beat = 208.0001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 71.6571,
					beat = 209.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 71.8285,
					beat = 209.4999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 72.0857,
					beat = 210.25,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 72.2571,
					beat = 210.75,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 72.4285,
					beat = 211.2499,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 72.6857,
					beat = 212.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 72.8571,
					beat = 212.5,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 73.0285,
					beat = 212.9999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 73.3714,
					beat = 214.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 73.7143,
					beat = 215.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 76.8,
					beat = 224.0001,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 77.1428,
					beat = 224.9999,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 77.3143,
					beat = 225.5001,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 77.5714,
					beat = 226.25,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 77.7428,
					beat = 226.7499,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 77.9143,
					beat = 227.2501,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 78.1714,
					beat = 228.0,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 78.5143,
					beat = 229.0001,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 78.6857,
					beat = 229.5001,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 78.9428,
					beat = 230.2499,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 79.1143,
					beat = 230.7501,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 79.2857,
					beat = 231.2501,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 79.5428,
					beat = 231.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 79.8857,
					beat = 233.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 80.0571,
					beat = 233.5,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 80.3143,
					beat = 234.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 80.4857,
					beat = 234.7501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 80.6571,
					beat = 235.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 80.9143,
					beat = 236.0001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 81.0857,
					beat = 236.5001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 81.2571,
					beat = 237.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 81.6,
					beat = 238.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 81.9428,
					beat = 238.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 82.2857,
					beat = 240.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 82.6285,
					beat = 240.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 82.8,
					beat = 241.5001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 83.0571,
					beat = 242.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 83.2285,
					beat = 242.7499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 83.4,
					beat = 243.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 83.6571,
					beat = 244.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 84.0,
					beat = 245.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 84.1714,
					beat = 245.5,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 84.4285,
					beat = 246.2499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 84.6,
					beat = 246.7501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 84.7714,
					beat = 247.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 85.0285,
					beat = 247.9999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 85.3714,
					beat = 249.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 85.5428,
					beat = 249.4999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 85.8,
					beat = 250.2501,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 85.9714,
					beat = 250.75,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 86.1428,
					beat = 251.2499,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 86.4,
					beat = 252.0001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 86.5714,
					beat = 252.5,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 86.7428,
					beat = 252.9999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 87.0857,
					beat = 254.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 87.4285,
					beat = 254.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 87.7714,
					beat = 256.0,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 88.1142,
					beat = 256.9999,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 88.2857,
					beat = 257.5001,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 88.5428,
					beat = 258.2499,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 88.7142,
					beat = 258.7499,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 88.8857,
					beat = 259.2501,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 89.1428,
					beat = 259.9999,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 89.4857,
					beat = 261.0001,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 89.6571,
					beat = 261.5,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 89.9142,
					beat = 262.2499,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 90.0857,
					beat = 262.7501,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 90.2571,
					beat = 263.25,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 90.5142,
					beat = 263.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 90.8571,
					beat = 265.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 91.0285,
					beat = 265.4999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 91.2857,
					beat = 266.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 91.4571,
					beat = 266.75,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 91.6285,
					beat = 267.2499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 91.8857,
					beat = 268.0001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 92.0571,
					beat = 268.5,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 92.2285,
					beat = 268.9999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 92.5714,
					beat = 270.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 92.9142,
					beat = 270.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 93.2571,
					beat = 272.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 93.6,
					beat = 273.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 93.7714,
					beat = 273.5,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 94.0285,
					beat = 274.2499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 94.2,
					beat = 274.7501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 94.3714,
					beat = 275.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 94.6285,
					beat = 275.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 94.9714,
					beat = 277.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 95.1428,
					beat = 277.4999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 95.4,
					beat = 278.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 95.5714,
					beat = 278.75,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 95.7428,
					beat = 279.2499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 96.0,
					beat = 280.0001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 96.3428,
					beat = 281.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 96.5142,
					beat = 281.4999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 96.7714,
					beat = 282.25,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 96.9428,
					beat = 282.75,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 97.1142,
					beat = 283.2499,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 97.3714,
					beat = 284.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 97.5428,
					beat = 284.5,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 97.7142,
					beat = 284.9999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 98.0571,
					beat = 286.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 98.4,
					beat = 287.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 98.7428,
					beat = 288.0,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 99.0857,
					beat = 289.0001,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 99.2571,
					beat = 289.5,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 99.5142,
					beat = 290.2499,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 99.6857,
					beat = 290.7501,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 99.8571,
					beat = 291.25,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 100.1142,
					beat = 291.9999,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 100.4571,
					beat = 293.0,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 100.6285,
					beat = 293.4999,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 100.8857,
					beat = 294.2501,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 101.0571,
					beat = 294.75,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 101.2285,
					beat = 295.2499,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 101.4857,
					beat = 296.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 101.8285,
					beat = 296.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 102.0,
					beat = 297.5001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 102.2571,
					beat = 298.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 102.4285,
					beat = 298.7499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 102.6,
					beat = 299.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 102.8571,
					beat = 300.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 103.0285,
					beat = 300.4999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 103.2,
					beat = 301.0001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 103.5428,
					beat = 302.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 103.8857,
					beat = 303.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 104.2285,
					beat = 303.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 104.5714,
					beat = 305.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 104.7428,
					beat = 305.5,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 105.0,
					beat = 306.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 105.1714,
					beat = 306.75,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 105.3428,
					beat = 307.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 105.6,
					beat = 308.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 105.9428,
					beat = 309.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 106.1142,
					beat = 309.4999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 106.3714,
					beat = 310.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 106.5428,
					beat = 310.75,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 106.7142,
					beat = 311.2499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 106.9714,
					beat = 312.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 107.3142,
					beat = 312.9999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 107.4857,
					beat = 313.5001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 107.7428,
					beat = 314.25,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 107.9142,
					beat = 314.7499,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 108.0857,
					beat = 315.2501,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 108.3428,
					beat = 316.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 108.5142,
					beat = 316.4999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 108.6857,
					beat = 317.0001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 109.0285,
					beat = 317.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 109.3714,
					beat = 319.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 109.7142,
					beat = 319.9999,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 110.0571,
					beat = 321.0,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 110.2285,
					beat = 321.4999,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 110.4857,
					beat = 322.2501,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 110.6571,
					beat = 322.75,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 110.8285,
					beat = 323.2499,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 111.0857,
					beat = 324.0001,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 111.4285,
					beat = 324.9999,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 111.6,
					beat = 325.5001,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 111.8571,
					beat = 326.25,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 112.0285,
					beat = 326.7499,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 112.2,
					beat = 327.2501,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 112.4571,
					beat = 328.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 112.8,
					beat = 329.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 112.9714,
					beat = 329.5001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 113.2285,
					beat = 330.2499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 113.4,
					beat = 330.7501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 113.5714,
					beat = 331.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 113.8285,
					beat = 331.9999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 114.0,
					beat = 332.5001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 114.1714,
					beat = 333.0001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 114.5142,
					beat = 333.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 114.8571,
					beat = 335.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 115.2,
					beat = 336.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 115.5428,
					beat = 337.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 115.7142,
					beat = 337.4999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 115.9714,
					beat = 338.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 116.1428,
					beat = 338.75,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 116.3142,
					beat = 339.2499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 116.5714,
					beat = 340.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 116.9142,
					beat = 340.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 117.0857,
					beat = 341.5001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 117.3428,
					beat = 342.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 117.5142,
					beat = 342.7499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 117.6857,
					beat = 343.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 117.9428,
					beat = 344.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 118.2857,
					beat = 345.0001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 118.4571,
					beat = 345.5,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 118.7142,
					beat = 346.2499,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 118.8857,
					beat = 346.7501,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 119.0571,
					beat = 347.25,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 119.3142,
					beat = 347.9999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 119.4857,
					beat = 348.5001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 119.6571,
					beat = 349.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 119.9999,
					beat = 349.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 120.3428,
					beat = 351.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 120.6857,
					beat = 352.0001,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 121.0285,
					beat = 352.9999,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 121.1999,
					beat = 353.4999,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 121.4571,
					beat = 354.25,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 121.6285,
					beat = 354.7499,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 121.7999,
					beat = 355.2499,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 122.0571,
					beat = 356.0,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 122.3999,
					beat = 356.9999,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 122.5714,
					beat = 357.5001,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 122.8285,
					beat = 358.2499,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 122.9999,
					beat = 358.7499,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 123.1714,
					beat = 359.2501,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 123.4285,
					beat = 359.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 123.7714,
					beat = 361.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 123.9428,
					beat = 361.5,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 124.1999,
					beat = 362.2499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 124.3714,
					beat = 362.7501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 124.5428,
					beat = 363.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 124.7999,
					beat = 363.9999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 124.9714,
					beat = 364.5001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 125.1428,
					beat = 365.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 125.4857,
					beat = 366.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 125.8285,
					beat = 366.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 126.1714,
					beat = 368.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 126.5142,
					beat = 368.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 126.6857,
					beat = 369.5001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 126.9428,
					beat = 370.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 127.1142,
					beat = 370.7499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 127.2857,
					beat = 371.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 127.5428,
					beat = 372.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 127.8857,
					beat = 373.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 128.0571,
					beat = 373.5,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 128.3142,
					beat = 374.2499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 128.4857,
					beat = 374.7501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 128.6571,
					beat = 375.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 128.9142,
					beat = 375.9999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 129.2571,
					beat = 377.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 129.4285,
					beat = 377.4999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 129.6857,
					beat = 378.2501,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 129.8571,
					beat = 378.75,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 130.0285,
					beat = 379.2499,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 130.2857,
					beat = 380.0001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 130.4571,
					beat = 380.5,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 130.6285,
					beat = 381.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 130.9714,
					beat = 382.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 131.3142,
					beat = 382.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 131.6571,
					beat = 384.0,
					lane = 2,
					note = 86,
					velocity = 107
				}
			}
		}
	},
	Difficulty3 = {
		Drum = {
			Notes = {
				{
					time = 2.7429,
					beat = 8.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 3.0857,
					beat = 9.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 3.2571,
					beat = 9.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 3.6,
					beat = 10.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 3.7714,
					beat = 10.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 4.1143,
					beat = 12.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 4.4571,
					beat = 12.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 4.6286,
					beat = 13.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 4.9714,
					beat = 14.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 5.1429,
					beat = 15.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 5.3143,
					beat = 15.5,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 5.4857,
					beat = 16.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 5.8286,
					beat = 17.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 6.0,
					beat = 17.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 6.3429,
					beat = 18.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 6.5143,
					beat = 19.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 6.8571,
					beat = 19.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 7.2,
					beat = 21.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 7.3714,
					beat = 21.4999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 7.7143,
					beat = 22.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 7.8857,
					beat = 23.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 8.2286,
					beat = 24.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 8.5714,
					beat = 24.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 8.7429,
					beat = 25.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 9.0857,
					beat = 26.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 9.2571,
					beat = 26.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 9.6,
					beat = 28.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 9.9429,
					beat = 29.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 10.1143,
					beat = 29.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 10.4571,
					beat = 30.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 10.6286,
					beat = 31.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 10.9714,
					beat = 31.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 11.3143,
					beat = 33.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 11.4857,
					beat = 33.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 11.8286,
					beat = 34.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 12.0,
					beat = 35.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 12.3429,
					beat = 36.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 12.6857,
					beat = 37.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 12.8571,
					beat = 37.4999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 13.2,
					beat = 38.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 13.3714,
					beat = 38.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 13.7143,
					beat = 40.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 14.0571,
					beat = 40.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 14.2286,
					beat = 41.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 14.5714,
					beat = 42.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 14.7429,
					beat = 43.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 15.0857,
					beat = 44.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 15.4286,
					beat = 45.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 15.6,
					beat = 45.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 15.9429,
					beat = 46.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 16.1143,
					beat = 47.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 16.4571,
					beat = 47.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 16.8,
					beat = 49.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 16.9714,
					beat = 49.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 17.3143,
					beat = 50.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 17.4857,
					beat = 51.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 17.8286,
					beat = 52.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 18.1714,
					beat = 52.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 18.3428,
					beat = 53.4999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 18.6857,
					beat = 54.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 18.8571,
					beat = 54.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 19.2,
					beat = 56.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 19.5428,
					beat = 56.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 19.7143,
					beat = 57.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 20.0571,
					beat = 58.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 20.2286,
					beat = 59.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 20.5714,
					beat = 59.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 20.9143,
					beat = 61.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 21.0857,
					beat = 61.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 21.4286,
					beat = 62.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 21.6,
					beat = 63.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 21.9428,
					beat = 63.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 22.2857,
					beat = 65.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 22.4571,
					beat = 65.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 22.8,
					beat = 66.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 22.9714,
					beat = 66.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 23.3143,
					beat = 68.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 23.6571,
					beat = 68.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 23.8286,
					beat = 69.5001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 24.1714,
					beat = 70.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 24.3428,
					beat = 70.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 24.6857,
					beat = 72.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 25.0286,
					beat = 73.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 25.2,
					beat = 73.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 25.5428,
					beat = 74.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 25.7143,
					beat = 75.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 26.0571,
					beat = 75.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 26.4,
					beat = 77.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 26.5714,
					beat = 77.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 26.9143,
					beat = 78.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 27.0857,
					beat = 79.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 27.4286,
					beat = 80.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 27.7714,
					beat = 81.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 27.9428,
					beat = 81.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 28.2857,
					beat = 82.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 28.4571,
					beat = 82.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 28.8,
					beat = 84.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 28.9714,
					beat = 84.5,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 29.1428,
					beat = 84.9999,
					lane = 2,
					note = 50,
					velocity = 113
				},
				{
					time = 29.3143,
					beat = 85.5001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 29.4857,
					beat = 86.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 29.6571,
					beat = 86.4999,
					lane = 2,
					note = 50,
					velocity = 113
				},
				{
					time = 29.8286,
					beat = 87.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 30.0,
					beat = 87.5,
					lane = 2,
					note = 50,
					velocity = 113
				},
				{
					time = 30.1714,
					beat = 88.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 30.5143,
					beat = 89.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 30.6857,
					beat = 89.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 31.0286,
					beat = 90.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 31.2,
					beat = 91.0,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 31.5428,
					beat = 91.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 31.8857,
					beat = 93.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 32.0571,
					beat = 93.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 32.4,
					beat = 94.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 32.5714,
					beat = 95.0,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 32.9143,
					beat = 96.0001,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 33.2571,
					beat = 96.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 33.4286,
					beat = 97.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 33.7714,
					beat = 98.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 33.9428,
					beat = 98.9999,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 34.2857,
					beat = 100.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 34.4571,
					beat = 100.4999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 34.6286,
					beat = 101.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 34.8,
					beat = 101.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 34.9714,
					beat = 102.0,
					lane = 2,
					note = 50,
					velocity = 107
				},
				{
					time = 35.1428,
					beat = 102.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 35.3143,
					beat = 103.0001,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 35.6571,
					beat = 103.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 36.0,
					beat = 105.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 36.1714,
					beat = 105.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 36.5143,
					beat = 106.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 36.6857,
					beat = 107.0,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 37.0286,
					beat = 108.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 37.3714,
					beat = 109.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 37.5428,
					beat = 109.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 37.8857,
					beat = 110.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 38.0571,
					beat = 110.9999,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 38.4,
					beat = 112.0,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 38.7428,
					beat = 112.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 38.9143,
					beat = 113.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 39.2571,
					beat = 114.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 39.4286,
					beat = 115.0001,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 39.7714,
					beat = 116.0,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 39.9428,
					beat = 116.4999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 40.1143,
					beat = 117.0001,
					lane = 2,
					note = 50,
					velocity = 113
				},
				{
					time = 40.2857,
					beat = 117.5,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 40.4571,
					beat = 117.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 40.6286,
					beat = 118.5001,
					lane = 2,
					note = 50,
					velocity = 113
				},
				{
					time = 40.8,
					beat = 119.0,
					lane = 2,
					note = 50,
					velocity = 113
				},
				{
					time = 40.9714,
					beat = 119.5,
					lane = 2,
					note = 50,
					velocity = 113
				},
				{
					time = 41.1428,
					beat = 119.9999,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 41.4857,
					beat = 121.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 41.6571,
					beat = 121.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 42.0,
					beat = 122.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 42.1714,
					beat = 123.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 42.5143,
					beat = 124.0001,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 42.8571,
					beat = 124.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 43.0286,
					beat = 125.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 43.3714,
					beat = 126.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 43.5428,
					beat = 126.9999,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 43.8857,
					beat = 128.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 44.2286,
					beat = 129.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 44.4,
					beat = 129.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 44.7428,
					beat = 130.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 44.9143,
					beat = 131.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 45.2571,
					beat = 131.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 45.4286,
					beat = 132.5001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 45.6,
					beat = 133.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 45.7714,
					beat = 133.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 45.9428,
					beat = 133.9999,
					lane = 2,
					note = 50,
					velocity = 107
				},
				{
					time = 46.1143,
					beat = 134.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 46.2857,
					beat = 135.0,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 46.6286,
					beat = 136.0001,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 46.9714,
					beat = 137.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 47.1428,
					beat = 137.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 47.4857,
					beat = 138.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 47.6571,
					beat = 138.9999,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 48.0,
					beat = 140.0001,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 48.3428,
					beat = 140.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 48.5143,
					beat = 141.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 48.8571,
					beat = 142.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 49.0286,
					beat = 143.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 49.3714,
					beat = 144.0,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 49.7143,
					beat = 145.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 49.8857,
					beat = 145.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 50.2286,
					beat = 146.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 50.4,
					beat = 147.0001,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 50.7428,
					beat = 147.9999,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 50.9143,
					beat = 148.5001,
					lane = 2,
					note = 50,
					velocity = 122
				},
				{
					time = 51.0857,
					beat = 149.0,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 51.2571,
					beat = 149.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 51.4286,
					beat = 150.0001,
					lane = 3,
					note = 52,
					velocity = 107
				},
				{
					time = 51.6,
					beat = 150.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 51.7714,
					beat = 151.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 51.9428,
					beat = 151.4999,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 52.1143,
					beat = 152.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 52.4571,
					beat = 152.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 52.6285,
					beat = 153.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 52.9714,
					beat = 154.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 53.1428,
					beat = 154.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 53.4857,
					beat = 156.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 53.8285,
					beat = 156.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 54.0,
					beat = 157.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 54.3428,
					beat = 158.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 54.5143,
					beat = 159.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 54.8571,
					beat = 159.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 55.2,
					beat = 161.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 55.3714,
					beat = 161.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 55.7143,
					beat = 162.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 55.8857,
					beat = 163.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 56.2285,
					beat = 163.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 56.5714,
					beat = 165.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 56.7428,
					beat = 165.4999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 57.0857,
					beat = 166.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 57.2571,
					beat = 166.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 57.6,
					beat = 168.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 57.9428,
					beat = 168.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 58.1143,
					beat = 169.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 58.4571,
					beat = 170.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 58.6285,
					beat = 170.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 58.9714,
					beat = 172.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 59.3143,
					beat = 173.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 59.4857,
					beat = 173.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 59.8285,
					beat = 174.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 60.0,
					beat = 175.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 60.3428,
					beat = 175.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 60.6857,
					beat = 177.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 60.8571,
					beat = 177.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 61.2,
					beat = 178.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 61.3714,
					beat = 179.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 62.4,
					beat = 182.0001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 62.5714,
					beat = 182.5,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 62.7428,
					beat = 182.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 62.9143,
					beat = 183.5001,
					lane = 2,
					note = 50,
					velocity = 115
				},
				{
					time = 63.0857,
					beat = 184.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 63.4285,
					beat = 184.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 63.6,
					beat = 185.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 63.9428,
					beat = 186.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 64.1143,
					beat = 187.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 64.4571,
					beat = 188.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 64.8,
					beat = 189.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 64.9714,
					beat = 189.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 65.3143,
					beat = 190.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 65.4857,
					beat = 191.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 65.8285,
					beat = 191.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 66.1714,
					beat = 193.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 66.3428,
					beat = 193.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 66.6857,
					beat = 194.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 66.8571,
					beat = 195.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 67.2,
					beat = 196.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 67.5428,
					beat = 196.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 67.7143,
					beat = 197.5001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 68.0571,
					beat = 198.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 68.2285,
					beat = 198.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 68.5714,
					beat = 200.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 68.9143,
					beat = 201.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 69.0857,
					beat = 201.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 69.4285,
					beat = 202.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 69.6,
					beat = 203.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 69.9428,
					beat = 203.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 70.2857,
					beat = 205.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 70.4571,
					beat = 205.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 70.8,
					beat = 206.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 70.9714,
					beat = 207.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 71.3143,
					beat = 208.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 71.6571,
					beat = 209.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 71.8285,
					beat = 209.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 72.1714,
					beat = 210.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 72.3428,
					beat = 210.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 72.6857,
					beat = 212.0,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 72.8571,
					beat = 212.5,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 73.0285,
					beat = 212.9999,
					lane = 2,
					note = 50,
					velocity = 113
				},
				{
					time = 73.2,
					beat = 213.5001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 73.3714,
					beat = 214.0,
					lane = 4,
					note = 53,
					velocity = 107
				},
				{
					time = 73.5428,
					beat = 214.4999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 73.7143,
					beat = 215.0001,
					lane = 2,
					note = 50,
					velocity = 115
				},
				{
					time = 73.8857,
					beat = 215.5,
					lane = 2,
					note = 50,
					velocity = 115
				},
				{
					time = 74.0571,
					beat = 216.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 76.2857,
					beat = 222.5001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 76.4571,
					beat = 223.0,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 76.8,
					beat = 224.0001,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 77.1428,
					beat = 224.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 77.3143,
					beat = 225.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 77.6571,
					beat = 226.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 77.8285,
					beat = 226.9999,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 78.1714,
					beat = 228.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 78.5143,
					beat = 229.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 78.6857,
					beat = 229.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 79.0285,
					beat = 230.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 79.2,
					beat = 231.0001,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 79.5428,
					beat = 231.9999,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 79.8857,
					beat = 233.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 80.0571,
					beat = 233.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 80.4,
					beat = 234.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 80.5714,
					beat = 235.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 80.9143,
					beat = 236.0001,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 81.0857,
					beat = 236.5001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 81.2571,
					beat = 237.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 81.4285,
					beat = 237.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 81.6,
					beat = 238.0001,
					lane = 2,
					note = 50,
					velocity = 107
				},
				{
					time = 81.7714,
					beat = 238.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 81.9428,
					beat = 238.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 82.2857,
					beat = 240.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 82.6285,
					beat = 240.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 82.8,
					beat = 241.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 83.1428,
					beat = 242.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 83.3143,
					beat = 243.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 83.6571,
					beat = 244.0,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 84.0,
					beat = 245.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 84.1714,
					beat = 245.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 84.5143,
					beat = 246.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 84.6857,
					beat = 247.0001,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 85.0285,
					beat = 247.9999,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 85.3714,
					beat = 249.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 85.5428,
					beat = 249.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 85.8857,
					beat = 250.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 86.0571,
					beat = 251.0,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 86.4,
					beat = 252.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 86.5714,
					beat = 252.5,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 86.7428,
					beat = 252.9999,
					lane = 2,
					note = 50,
					velocity = 113
				},
				{
					time = 86.9142,
					beat = 253.4999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 87.0857,
					beat = 254.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 87.2571,
					beat = 254.5,
					lane = 2,
					note = 50,
					velocity = 113
				},
				{
					time = 87.4285,
					beat = 254.9999,
					lane = 2,
					note = 50,
					velocity = 113
				},
				{
					time = 87.6,
					beat = 255.5001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 87.7714,
					beat = 256.0,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 88.1142,
					beat = 256.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 88.2857,
					beat = 257.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 88.6285,
					beat = 258.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 88.8,
					beat = 259.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 89.1428,
					beat = 259.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 89.4857,
					beat = 261.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 89.6571,
					beat = 261.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 90.0,
					beat = 262.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 90.1714,
					beat = 263.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 90.5142,
					beat = 263.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 90.8571,
					beat = 265.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 91.0285,
					beat = 265.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 91.3714,
					beat = 266.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 91.5428,
					beat = 266.9999,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 91.8857,
					beat = 268.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 92.0571,
					beat = 268.5,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 92.2285,
					beat = 268.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 92.4,
					beat = 269.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 92.5714,
					beat = 270.0,
					lane = 2,
					note = 50,
					velocity = 107
				},
				{
					time = 92.7428,
					beat = 270.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 92.9142,
					beat = 270.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 93.2571,
					beat = 272.0,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 93.6,
					beat = 273.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 93.7714,
					beat = 273.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 94.1142,
					beat = 274.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 94.2857,
					beat = 275.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 94.6285,
					beat = 275.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 94.9714,
					beat = 277.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 95.1428,
					beat = 277.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 95.4857,
					beat = 278.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 95.6571,
					beat = 279.0,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 96.0,
					beat = 280.0001,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 96.3428,
					beat = 281.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 96.5142,
					beat = 281.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 96.8571,
					beat = 282.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 97.0285,
					beat = 282.9999,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 97.3714,
					beat = 284.0,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 97.5428,
					beat = 284.5,
					lane = 2,
					note = 50,
					velocity = 122
				},
				{
					time = 97.7142,
					beat = 284.9999,
					lane = 4,
					note = 53,
					velocity = 113
				},
				{
					time = 97.8857,
					beat = 285.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 98.0571,
					beat = 286.0,
					lane = 3,
					note = 52,
					velocity = 107
				},
				{
					time = 98.2285,
					beat = 286.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 98.4,
					beat = 287.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 98.5714,
					beat = 287.5,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 98.7428,
					beat = 288.0,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 99.0857,
					beat = 289.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 99.2571,
					beat = 289.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 99.6,
					beat = 290.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 99.7714,
					beat = 291.0,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 100.1142,
					beat = 291.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 100.4571,
					beat = 293.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 100.6285,
					beat = 293.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 100.9714,
					beat = 294.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 101.1428,
					beat = 295.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 101.4857,
					beat = 296.0001,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 101.8285,
					beat = 296.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 102.0,
					beat = 297.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 102.3428,
					beat = 298.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 102.5142,
					beat = 298.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 102.8571,
					beat = 300.0,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 103.0285,
					beat = 300.4999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 103.2,
					beat = 301.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 103.3714,
					beat = 301.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 103.5428,
					beat = 302.0,
					lane = 2,
					note = 50,
					velocity = 107
				},
				{
					time = 103.7142,
					beat = 302.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 103.8857,
					beat = 303.0001,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 104.2285,
					beat = 303.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 104.5714,
					beat = 305.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 104.7428,
					beat = 305.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 105.0857,
					beat = 306.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 105.2571,
					beat = 307.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 105.6,
					beat = 308.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 105.9428,
					beat = 309.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 106.1142,
					beat = 309.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 106.4571,
					beat = 310.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 106.6285,
					beat = 310.9999,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 106.9714,
					beat = 312.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 107.3142,
					beat = 312.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 107.4857,
					beat = 313.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 107.8285,
					beat = 314.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 108.0,
					beat = 315.0001,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 108.3428,
					beat = 316.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 108.5142,
					beat = 316.4999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 108.6857,
					beat = 317.0001,
					lane = 2,
					note = 50,
					velocity = 113
				},
				{
					time = 108.8571,
					beat = 317.5,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 109.0285,
					beat = 317.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 109.2,
					beat = 318.5001,
					lane = 2,
					note = 50,
					velocity = 113
				},
				{
					time = 109.3714,
					beat = 319.0,
					lane = 2,
					note = 50,
					velocity = 113
				},
				{
					time = 109.5428,
					beat = 319.5,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 109.7142,
					beat = 319.9999,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 110.0571,
					beat = 321.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 110.2285,
					beat = 321.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 110.5714,
					beat = 322.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 110.7428,
					beat = 323.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 111.0857,
					beat = 324.0001,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 111.4285,
					beat = 324.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 111.6,
					beat = 325.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 111.9428,
					beat = 326.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 112.1142,
					beat = 326.9999,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 112.4571,
					beat = 328.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 112.8,
					beat = 329.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 112.9714,
					beat = 329.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 113.3142,
					beat = 330.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 113.4857,
					beat = 331.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 113.8285,
					beat = 331.9999,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 114.0,
					beat = 332.5001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 114.1714,
					beat = 333.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 114.3428,
					beat = 333.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 114.5142,
					beat = 333.9999,
					lane = 2,
					note = 50,
					velocity = 107
				},
				{
					time = 114.6857,
					beat = 334.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 114.8571,
					beat = 335.0,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 115.2,
					beat = 336.0001,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 115.5428,
					beat = 337.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 115.7142,
					beat = 337.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 116.0571,
					beat = 338.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 116.2285,
					beat = 338.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 116.5714,
					beat = 340.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 116.9142,
					beat = 340.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 117.0857,
					beat = 341.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 117.4285,
					beat = 342.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 117.6,
					beat = 343.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 117.9428,
					beat = 344.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 118.2857,
					beat = 345.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 118.4571,
					beat = 345.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 118.8,
					beat = 346.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 118.9714,
					beat = 347.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 119.3142,
					beat = 347.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 119.4857,
					beat = 348.5001,
					lane = 2,
					note = 50,
					velocity = 122
				},
				{
					time = 119.6571,
					beat = 349.0,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 119.8285,
					beat = 349.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 119.9999,
					beat = 349.9999,
					lane = 3,
					note = 52,
					velocity = 107
				},
				{
					time = 120.1714,
					beat = 350.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 120.3428,
					beat = 351.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 120.5142,
					beat = 351.4999,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 120.6857,
					beat = 352.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 121.0285,
					beat = 352.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 121.1999,
					beat = 353.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 121.5428,
					beat = 354.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 121.7142,
					beat = 354.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 122.0571,
					beat = 356.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 122.3999,
					beat = 356.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 122.5714,
					beat = 357.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 122.9142,
					beat = 358.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 123.0857,
					beat = 359.0001,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 123.4285,
					beat = 359.9999,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 123.7714,
					beat = 361.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 123.9428,
					beat = 361.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 124.2857,
					beat = 362.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 124.4571,
					beat = 363.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 124.7999,
					beat = 363.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 124.9714,
					beat = 364.5001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 125.1428,
					beat = 365.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 125.3142,
					beat = 365.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 125.4857,
					beat = 366.0001,
					lane = 2,
					note = 50,
					velocity = 107
				},
				{
					time = 125.6571,
					beat = 366.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 125.8285,
					beat = 366.9999,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 126.1714,
					beat = 368.0001,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 126.5142,
					beat = 368.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 126.6857,
					beat = 369.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 127.0285,
					beat = 370.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 127.1999,
					beat = 370.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 127.5428,
					beat = 372.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 127.8857,
					beat = 373.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 128.0571,
					beat = 373.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 128.3999,
					beat = 374.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 128.5714,
					beat = 375.0001,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 128.9142,
					beat = 375.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 129.2571,
					beat = 377.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 129.4285,
					beat = 377.4999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 129.5999,
					beat = 377.9999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 129.7714,
					beat = 378.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 129.9428,
					beat = 379.0,
					lane = 2,
					note = 50,
					velocity = 115
				},
				{
					time = 130.1142,
					beat = 379.4999,
					lane = 2,
					note = 50,
					velocity = 115
				},
				{
					time = 130.2857,
					beat = 380.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 130.6285,
					beat = 381.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 130.7999,
					beat = 381.4999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 130.9714,
					beat = 382.0001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 131.1428,
					beat = 382.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 131.3142,
					beat = 382.9999,
					lane = 2,
					note = 50,
					velocity = 115
				},
				{
					time = 131.4857,
					beat = 383.5001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 131.6571,
					beat = 384.0,
					lane = 1,
					note = 48,
					velocity = 122
				}
			}
		},
		Bass = {
			Notes = {
				{
					time = 8.2286,
					beat = 24.0001,
					lane = 1,
					note = 60,
					velocity = 109
				},
				{
					time = 8.4,
					beat = 24.5,
					lane = 1,
					note = 60,
					velocity = 87
				},
				{
					time = 8.5714,
					beat = 24.9999,
					lane = 1,
					note = 60,
					velocity = 105
				},
				{
					time = 8.7429,
					beat = 25.5001,
					lane = 1,
					note = 60,
					velocity = 89
				},
				{
					time = 9.6,
					beat = 28.0,
					lane = 3,
					note = 64,
					velocity = 109
				},
				{
					time = 9.7714,
					beat = 28.4999,
					lane = 3,
					note = 64,
					velocity = 87
				},
				{
					time = 9.9429,
					beat = 29.0001,
					lane = 3,
					note = 64,
					velocity = 105
				},
				{
					time = 10.1143,
					beat = 29.5001,
					lane = 3,
					note = 64,
					velocity = 89
				},
				{
					time = 10.9714,
					beat = 31.9999,
					lane = 2,
					note = 62,
					velocity = 109
				},
				{
					time = 11.1429,
					beat = 32.5001,
					lane = 2,
					note = 62,
					velocity = 87
				},
				{
					time = 11.3143,
					beat = 33.0001,
					lane = 2,
					note = 62,
					velocity = 105
				},
				{
					time = 11.4857,
					beat = 33.5,
					lane = 2,
					note = 62,
					velocity = 89
				},
				{
					time = 13.0286,
					beat = 38.0001,
					lane = 2,
					note = 62,
					velocity = 87
				},
				{
					time = 13.2,
					beat = 38.5,
					lane = 2,
					note = 62,
					velocity = 105
				},
				{
					time = 13.3714,
					beat = 38.9999,
					lane = 2,
					note = 62,
					velocity = 89
				},
				{
					time = 13.7143,
					beat = 40.0001,
					lane = 1,
					note = 60,
					velocity = 109
				},
				{
					time = 13.8857,
					beat = 40.5,
					lane = 1,
					note = 60,
					velocity = 87
				},
				{
					time = 14.0571,
					beat = 40.9999,
					lane = 1,
					note = 60,
					velocity = 105
				},
				{
					time = 14.2286,
					beat = 41.5001,
					lane = 1,
					note = 60,
					velocity = 89
				},
				{
					time = 15.0857,
					beat = 44.0,
					lane = 3,
					note = 64,
					velocity = 109
				},
				{
					time = 15.2571,
					beat = 44.4999,
					lane = 3,
					note = 64,
					velocity = 87
				},
				{
					time = 15.4286,
					beat = 45.0001,
					lane = 3,
					note = 64,
					velocity = 105
				},
				{
					time = 15.6,
					beat = 45.5,
					lane = 3,
					note = 64,
					velocity = 89
				},
				{
					time = 16.4571,
					beat = 47.9999,
					lane = 2,
					note = 62,
					velocity = 109
				},
				{
					time = 16.6286,
					beat = 48.5001,
					lane = 2,
					note = 62,
					velocity = 87
				},
				{
					time = 16.8,
					beat = 49.0,
					lane = 2,
					note = 62,
					velocity = 105
				},
				{
					time = 16.9714,
					beat = 49.4999,
					lane = 2,
					note = 62,
					velocity = 89
				},
				{
					time = 18.5143,
					beat = 54.0001,
					lane = 2,
					note = 62,
					velocity = 87
				},
				{
					time = 18.6857,
					beat = 54.5,
					lane = 2,
					note = 62,
					velocity = 105
				},
				{
					time = 18.8571,
					beat = 54.9999,
					lane = 2,
					note = 62,
					velocity = 89
				},
				{
					time = 19.2,
					beat = 56.0,
					lane = 3,
					note = 64,
					velocity = 87
				},
				{
					time = 19.7143,
					beat = 57.5001,
					lane = 3,
					note = 64,
					velocity = 105
				},
				{
					time = 20.5714,
					beat = 59.9999,
					lane = 1,
					note = 60,
					velocity = 87
				},
				{
					time = 20.7428,
					beat = 60.4999,
					lane = 1,
					note = 60,
					velocity = 105
				},
				{
					time = 20.9143,
					beat = 61.0001,
					lane = 1,
					note = 60,
					velocity = 87
				},
				{
					time = 21.0857,
					beat = 61.5,
					lane = 1,
					note = 60,
					velocity = 105
				},
				{
					time = 21.2571,
					beat = 61.9999,
					lane = 3,
					note = 64,
					velocity = 87
				},
				{
					time = 21.4286,
					beat = 62.5001,
					lane = 3,
					note = 64,
					velocity = 105
				},
				{
					time = 21.6,
					beat = 63.0,
					lane = 3,
					note = 64,
					velocity = 87
				},
				{
					time = 21.9428,
					beat = 63.9999,
					lane = 4,
					note = 65,
					velocity = 87
				},
				{
					time = 22.4571,
					beat = 65.4999,
					lane = 4,
					note = 65,
					velocity = 105
				},
				{
					time = 23.1428,
					beat = 67.4999,
					lane = 1,
					note = 60,
					velocity = 89
				},
				{
					time = 23.3143,
					beat = 68.0001,
					lane = 3,
					note = 64,
					velocity = 87
				},
				{
					time = 23.4857,
					beat = 68.5,
					lane = 3,
					note = 64,
					velocity = 105
				},
				{
					time = 23.6571,
					beat = 68.9999,
					lane = 3,
					note = 64,
					velocity = 87
				},
				{
					time = 23.8286,
					beat = 69.5001,
					lane = 3,
					note = 64,
					velocity = 105
				},
				{
					time = 24.0,
					beat = 70.0,
					lane = 2,
					note = 62,
					velocity = 87
				},
				{
					time = 24.1714,
					beat = 70.4999,
					lane = 2,
					note = 62,
					velocity = 105
				},
				{
					time = 24.3428,
					beat = 70.9999,
					lane = 2,
					note = 62,
					velocity = 87
				},
				{
					time = 24.6857,
					beat = 72.0,
					lane = 1,
					note = 60,
					velocity = 87
				},
				{
					time = 25.2,
					beat = 73.5,
					lane = 1,
					note = 60,
					velocity = 105
				},
				{
					time = 25.8857,
					beat = 75.5,
					lane = 2,
					note = 62,
					velocity = 89
				},
				{
					time = 26.0571,
					beat = 75.9999,
					lane = 3,
					note = 64,
					velocity = 87
				},
				{
					time = 26.2286,
					beat = 76.5001,
					lane = 3,
					note = 64,
					velocity = 105
				},
				{
					time = 26.4,
					beat = 77.0,
					lane = 3,
					note = 64,
					velocity = 87
				},
				{
					time = 26.5714,
					beat = 77.4999,
					lane = 3,
					note = 64,
					velocity = 105
				},
				{
					time = 26.7428,
					beat = 77.9999,
					lane = 4,
					note = 65,
					velocity = 87
				},
				{
					time = 26.9143,
					beat = 78.5001,
					lane = 4,
					note = 65,
					velocity = 105
				},
				{
					time = 27.0857,
					beat = 79.0,
					lane = 4,
					note = 65,
					velocity = 87
				},
				{
					time = 27.4286,
					beat = 80.0001,
					lane = 2,
					note = 62,
					velocity = 87
				},
				{
					time = 27.9428,
					beat = 81.4999,
					lane = 2,
					note = 62,
					velocity = 105
				},
				{
					time = 28.6286,
					beat = 83.5001,
					lane = 2,
					note = 62,
					velocity = 89
				},
				{
					time = 28.8,
					beat = 84.0,
					lane = 3,
					note = 64,
					velocity = 87
				},
				{
					time = 29.1428,
					beat = 84.9999,
					lane = 2,
					note = 62,
					velocity = 87
				},
				{
					time = 30.1714,
					beat = 88.0,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 30.5143,
					beat = 89.0001,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 30.6857,
					beat = 89.5,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 30.9428,
					beat = 90.2499,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 31.1143,
					beat = 90.7501,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 31.2857,
					beat = 91.25,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 31.5428,
					beat = 91.9999,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 31.8857,
					beat = 93.0,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 32.0571,
					beat = 93.4999,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 32.3143,
					beat = 94.2501,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 32.4857,
					beat = 94.75,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 32.6571,
					beat = 95.2499,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 32.9143,
					beat = 96.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 33.2571,
					beat = 96.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 33.4286,
					beat = 97.5001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 33.6857,
					beat = 98.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 33.8571,
					beat = 98.7499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 34.0286,
					beat = 99.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 34.2857,
					beat = 100.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 34.4571,
					beat = 100.4999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 34.6286,
					beat = 101.0001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 34.9714,
					beat = 102.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 35.3143,
					beat = 103.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 35.6571,
					beat = 103.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 36.0,
					beat = 105.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 36.1714,
					beat = 105.5,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 36.4286,
					beat = 106.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 36.6,
					beat = 106.75,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 36.7714,
					beat = 107.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 37.0286,
					beat = 108.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 37.3714,
					beat = 109.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 37.5428,
					beat = 109.4999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 37.8,
					beat = 110.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 37.9714,
					beat = 110.75,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 38.1428,
					beat = 111.2499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 38.4,
					beat = 112.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 38.7428,
					beat = 112.9999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 38.9143,
					beat = 113.5001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 39.1714,
					beat = 114.25,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 39.3428,
					beat = 114.7499,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 39.5143,
					beat = 115.2501,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 39.7714,
					beat = 116.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 39.9428,
					beat = 116.4999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 40.1143,
					beat = 117.0001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 40.4571,
					beat = 117.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 40.8,
					beat = 119.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 41.1428,
					beat = 119.9999,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 41.4857,
					beat = 121.0,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 41.6571,
					beat = 121.4999,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 41.9143,
					beat = 122.2501,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 42.0857,
					beat = 122.75,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 42.2571,
					beat = 123.2499,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 42.5143,
					beat = 124.0001,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 42.8571,
					beat = 124.9999,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 43.0286,
					beat = 125.5001,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 43.2857,
					beat = 126.25,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 43.4571,
					beat = 126.7499,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 43.6286,
					beat = 127.2501,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 43.8857,
					beat = 128.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 44.2286,
					beat = 129.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 44.4,
					beat = 129.5001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 44.6571,
					beat = 130.2499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 44.8286,
					beat = 130.7501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 45.0,
					beat = 131.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 45.2571,
					beat = 131.9999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 45.4286,
					beat = 132.5001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 45.6,
					beat = 133.0001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 45.9428,
					beat = 133.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 46.2857,
					beat = 135.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 46.6286,
					beat = 136.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 46.9714,
					beat = 137.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 47.1428,
					beat = 137.4999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 47.4,
					beat = 138.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 47.5714,
					beat = 138.75,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 47.7428,
					beat = 139.2499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 48.0,
					beat = 140.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 48.3428,
					beat = 140.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 48.5143,
					beat = 141.5001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 48.7714,
					beat = 142.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 48.9428,
					beat = 142.7499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 49.1143,
					beat = 143.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 49.3714,
					beat = 144.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 49.7143,
					beat = 145.0001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 49.8857,
					beat = 145.5,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 50.1428,
					beat = 146.2499,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 50.3143,
					beat = 146.7501,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 50.4857,
					beat = 147.25,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 50.7428,
					beat = 147.9999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 50.9143,
					beat = 148.5001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 51.0857,
					beat = 149.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 51.4286,
					beat = 150.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 51.7714,
					beat = 151.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 52.1143,
					beat = 152.0001,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 52.4571,
					beat = 152.9999,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 52.6285,
					beat = 153.4999,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 52.8857,
					beat = 154.25,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 53.0571,
					beat = 154.7499,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 53.2285,
					beat = 155.2499,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 53.4857,
					beat = 156.0,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 53.8285,
					beat = 156.9999,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 54.0,
					beat = 157.5001,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 54.2571,
					beat = 158.2499,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 54.4285,
					beat = 158.7499,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 54.6,
					beat = 159.2501,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 54.8571,
					beat = 159.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 55.2,
					beat = 161.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 55.3714,
					beat = 161.5,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 55.6285,
					beat = 162.2499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 55.8,
					beat = 162.7501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 55.9714,
					beat = 163.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 56.2285,
					beat = 163.9999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 56.4,
					beat = 164.5001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 56.5714,
					beat = 165.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 56.9143,
					beat = 166.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 57.2571,
					beat = 166.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 57.6,
					beat = 168.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 57.9428,
					beat = 168.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 58.1143,
					beat = 169.5001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 58.3714,
					beat = 170.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 58.5428,
					beat = 170.7499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 58.7143,
					beat = 171.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 58.9714,
					beat = 172.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 59.3143,
					beat = 173.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 59.4857,
					beat = 173.5,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 59.7428,
					beat = 174.2499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 59.9143,
					beat = 174.7501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 60.0857,
					beat = 175.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 60.3428,
					beat = 175.9999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 60.6857,
					beat = 177.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 60.8571,
					beat = 177.4999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 61.1143,
					beat = 178.2501,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 61.2857,
					beat = 178.75,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 61.4571,
					beat = 179.2499,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 61.7143,
					beat = 180.0001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 61.8857,
					beat = 180.5,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 62.0571,
					beat = 181.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 62.4,
					beat = 182.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 62.7428,
					beat = 182.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 63.0857,
					beat = 184.0,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 63.4285,
					beat = 184.9999,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 63.6,
					beat = 185.5001,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 63.8571,
					beat = 186.25,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 64.0285,
					beat = 186.7499,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 64.2,
					beat = 187.2501,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 64.4571,
					beat = 188.0,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 64.8,
					beat = 189.0001,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 64.9714,
					beat = 189.5,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 65.2285,
					beat = 190.2499,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 65.4,
					beat = 190.7501,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 65.5714,
					beat = 191.25,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 65.8285,
					beat = 191.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 66.1714,
					beat = 193.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 66.3428,
					beat = 193.4999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 66.6,
					beat = 194.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 66.7714,
					beat = 194.75,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 66.9428,
					beat = 195.2499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 67.2,
					beat = 196.0001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 67.3714,
					beat = 196.5,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 67.5428,
					beat = 196.9999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 67.8857,
					beat = 198.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 68.2285,
					beat = 198.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 68.5714,
					beat = 200.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 68.9143,
					beat = 201.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 69.0857,
					beat = 201.5,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 69.3428,
					beat = 202.2499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 69.5143,
					beat = 202.7501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 69.6857,
					beat = 203.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 69.9428,
					beat = 203.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 70.2857,
					beat = 205.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 70.4571,
					beat = 205.5,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 70.7143,
					beat = 206.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 70.8857,
					beat = 206.75,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 71.0571,
					beat = 207.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 71.3143,
					beat = 208.0001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 71.6571,
					beat = 209.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 71.8285,
					beat = 209.4999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 72.0857,
					beat = 210.25,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 72.2571,
					beat = 210.75,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 72.4285,
					beat = 211.2499,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 72.6857,
					beat = 212.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 72.8571,
					beat = 212.5,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 73.0285,
					beat = 212.9999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 73.3714,
					beat = 214.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 73.7143,
					beat = 215.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 76.8,
					beat = 224.0001,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 77.1428,
					beat = 224.9999,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 77.3143,
					beat = 225.5001,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 77.5714,
					beat = 226.25,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 77.7428,
					beat = 226.7499,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 77.9143,
					beat = 227.2501,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 78.1714,
					beat = 228.0,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 78.5143,
					beat = 229.0001,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 78.6857,
					beat = 229.5001,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 78.9428,
					beat = 230.2499,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 79.1143,
					beat = 230.7501,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 79.2857,
					beat = 231.2501,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 79.5428,
					beat = 231.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 79.8857,
					beat = 233.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 80.0571,
					beat = 233.5,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 80.3143,
					beat = 234.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 80.4857,
					beat = 234.7501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 80.6571,
					beat = 235.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 80.9143,
					beat = 236.0001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 81.0857,
					beat = 236.5001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 81.2571,
					beat = 237.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 81.6,
					beat = 238.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 81.9428,
					beat = 238.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 82.2857,
					beat = 240.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 82.6285,
					beat = 240.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 82.8,
					beat = 241.5001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 83.0571,
					beat = 242.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 83.2285,
					beat = 242.7499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 83.4,
					beat = 243.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 83.6571,
					beat = 244.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 84.0,
					beat = 245.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 84.1714,
					beat = 245.5,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 84.4285,
					beat = 246.2499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 84.6,
					beat = 246.7501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 84.7714,
					beat = 247.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 85.0285,
					beat = 247.9999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 85.3714,
					beat = 249.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 85.5428,
					beat = 249.4999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 85.8,
					beat = 250.2501,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 85.9714,
					beat = 250.75,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 86.1428,
					beat = 251.2499,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 86.4,
					beat = 252.0001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 86.5714,
					beat = 252.5,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 86.7428,
					beat = 252.9999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 87.0857,
					beat = 254.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 87.4285,
					beat = 254.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 87.7714,
					beat = 256.0,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 88.1142,
					beat = 256.9999,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 88.2857,
					beat = 257.5001,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 88.5428,
					beat = 258.2499,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 88.7142,
					beat = 258.7499,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 88.8857,
					beat = 259.2501,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 89.1428,
					beat = 259.9999,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 89.4857,
					beat = 261.0001,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 89.6571,
					beat = 261.5,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 89.9142,
					beat = 262.2499,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 90.0857,
					beat = 262.7501,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 90.2571,
					beat = 263.25,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 90.5142,
					beat = 263.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 90.8571,
					beat = 265.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 91.0285,
					beat = 265.4999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 91.2857,
					beat = 266.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 91.4571,
					beat = 266.75,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 91.6285,
					beat = 267.2499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 91.8857,
					beat = 268.0001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 92.0571,
					beat = 268.5,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 92.2285,
					beat = 268.9999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 92.5714,
					beat = 270.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 92.9142,
					beat = 270.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 93.2571,
					beat = 272.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 93.6,
					beat = 273.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 93.7714,
					beat = 273.5,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 94.0285,
					beat = 274.2499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 94.2,
					beat = 274.7501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 94.3714,
					beat = 275.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 94.6285,
					beat = 275.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 94.9714,
					beat = 277.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 95.1428,
					beat = 277.4999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 95.4,
					beat = 278.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 95.5714,
					beat = 278.75,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 95.7428,
					beat = 279.2499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 96.0,
					beat = 280.0001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 96.3428,
					beat = 281.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 96.5142,
					beat = 281.4999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 96.7714,
					beat = 282.25,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 96.9428,
					beat = 282.75,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 97.1142,
					beat = 283.2499,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 97.3714,
					beat = 284.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 97.5428,
					beat = 284.5,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 97.7142,
					beat = 284.9999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 98.0571,
					beat = 286.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 98.4,
					beat = 287.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 98.7428,
					beat = 288.0,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 99.0857,
					beat = 289.0001,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 99.2571,
					beat = 289.5,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 99.5142,
					beat = 290.2499,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 99.6857,
					beat = 290.7501,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 99.8571,
					beat = 291.25,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 100.1142,
					beat = 291.9999,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 100.4571,
					beat = 293.0,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 100.6285,
					beat = 293.4999,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 100.8857,
					beat = 294.2501,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 101.0571,
					beat = 294.75,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 101.2285,
					beat = 295.2499,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 101.4857,
					beat = 296.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 101.8285,
					beat = 296.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 102.0,
					beat = 297.5001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 102.2571,
					beat = 298.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 102.4285,
					beat = 298.7499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 102.6,
					beat = 299.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 102.8571,
					beat = 300.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 103.0285,
					beat = 300.4999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 103.2,
					beat = 301.0001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 103.5428,
					beat = 302.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 103.8857,
					beat = 303.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 104.2285,
					beat = 303.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 104.5714,
					beat = 305.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 104.7428,
					beat = 305.5,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 105.0,
					beat = 306.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 105.1714,
					beat = 306.75,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 105.3428,
					beat = 307.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 105.6,
					beat = 308.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 105.9428,
					beat = 309.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 106.1142,
					beat = 309.4999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 106.3714,
					beat = 310.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 106.5428,
					beat = 310.75,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 106.7142,
					beat = 311.2499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 106.9714,
					beat = 312.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 107.3142,
					beat = 312.9999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 107.4857,
					beat = 313.5001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 107.7428,
					beat = 314.25,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 107.9142,
					beat = 314.7499,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 108.0857,
					beat = 315.2501,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 108.3428,
					beat = 316.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 108.5142,
					beat = 316.4999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 108.6857,
					beat = 317.0001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 109.0285,
					beat = 317.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 109.3714,
					beat = 319.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 109.7142,
					beat = 319.9999,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 110.0571,
					beat = 321.0,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 110.2285,
					beat = 321.4999,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 110.4857,
					beat = 322.2501,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 110.6571,
					beat = 322.75,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 110.8285,
					beat = 323.2499,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 111.0857,
					beat = 324.0001,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 111.4285,
					beat = 324.9999,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 111.6,
					beat = 325.5001,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 111.8571,
					beat = 326.25,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 112.0285,
					beat = 326.7499,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 112.2,
					beat = 327.2501,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 112.4571,
					beat = 328.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 112.8,
					beat = 329.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 112.9714,
					beat = 329.5001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 113.2285,
					beat = 330.2499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 113.4,
					beat = 330.7501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 113.5714,
					beat = 331.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 113.8285,
					beat = 331.9999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 114.0,
					beat = 332.5001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 114.1714,
					beat = 333.0001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 114.5142,
					beat = 333.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 114.8571,
					beat = 335.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 115.2,
					beat = 336.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 115.5428,
					beat = 337.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 115.7142,
					beat = 337.4999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 115.9714,
					beat = 338.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 116.1428,
					beat = 338.75,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 116.3142,
					beat = 339.2499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 116.5714,
					beat = 340.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 116.9142,
					beat = 340.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 117.0857,
					beat = 341.5001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 117.3428,
					beat = 342.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 117.5142,
					beat = 342.7499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 117.6857,
					beat = 343.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 117.9428,
					beat = 344.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 118.2857,
					beat = 345.0001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 118.4571,
					beat = 345.5,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 118.7142,
					beat = 346.2499,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 118.8857,
					beat = 346.7501,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 119.0571,
					beat = 347.25,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 119.3142,
					beat = 347.9999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 119.4857,
					beat = 348.5001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 119.6571,
					beat = 349.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 119.9999,
					beat = 349.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 120.3428,
					beat = 351.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 120.6857,
					beat = 352.0001,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 121.0285,
					beat = 352.9999,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 121.1999,
					beat = 353.4999,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 121.4571,
					beat = 354.25,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 121.6285,
					beat = 354.7499,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 121.7999,
					beat = 355.2499,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 122.0571,
					beat = 356.0,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 122.3999,
					beat = 356.9999,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 122.5714,
					beat = 357.5001,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 122.8285,
					beat = 358.2499,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 122.9999,
					beat = 358.7499,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 123.1714,
					beat = 359.2501,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 123.4285,
					beat = 359.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 123.7714,
					beat = 361.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 123.9428,
					beat = 361.5,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 124.1999,
					beat = 362.2499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 124.3714,
					beat = 362.7501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 124.5428,
					beat = 363.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 124.7999,
					beat = 363.9999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 124.9714,
					beat = 364.5001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 125.1428,
					beat = 365.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 125.4857,
					beat = 366.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 125.8285,
					beat = 366.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 126.1714,
					beat = 368.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 126.5142,
					beat = 368.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 126.6857,
					beat = 369.5001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 126.9428,
					beat = 370.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 127.1142,
					beat = 370.7499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 127.2857,
					beat = 371.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 127.5428,
					beat = 372.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 127.8857,
					beat = 373.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 128.0571,
					beat = 373.5,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 128.3142,
					beat = 374.2499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 128.4857,
					beat = 374.7501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 128.6571,
					beat = 375.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 128.9142,
					beat = 375.9999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 129.2571,
					beat = 377.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 129.4285,
					beat = 377.4999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 129.6857,
					beat = 378.2501,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 129.8571,
					beat = 378.75,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 130.0285,
					beat = 379.2499,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 130.2857,
					beat = 380.0001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 130.4571,
					beat = 380.5,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 130.6285,
					beat = 381.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 130.9714,
					beat = 382.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 131.3142,
					beat = 382.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 131.6571,
					beat = 384.0,
					lane = 2,
					note = 62,
					velocity = 107
				}
			}
		},
		Guitar = {
			Notes = {
				{
					time = 8.2286,
					beat = 24.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 8.4,
					beat = 24.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 8.5714,
					beat = 24.9999,
					lane = 2,
					note = 74,
					velocity = 83
				},
				{
					time = 8.7429,
					beat = 25.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 9.6,
					beat = 28.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 9.7714,
					beat = 28.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 9.9429,
					beat = 29.0001,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 10.1143,
					beat = 29.5001,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 10.9714,
					beat = 31.9999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 11.1429,
					beat = 32.5001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 11.3143,
					beat = 33.0001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 11.4857,
					beat = 33.5,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 13.0286,
					beat = 38.0001,
					lane = 2,
					note = 74,
					velocity = 83
				},
				{
					time = 13.2,
					beat = 38.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 13.3714,
					beat = 38.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 13.7143,
					beat = 40.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 13.8857,
					beat = 40.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 14.0571,
					beat = 40.9999,
					lane = 2,
					note = 74,
					velocity = 83
				},
				{
					time = 14.2286,
					beat = 41.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 15.0857,
					beat = 44.0,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 15.2571,
					beat = 44.4999,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 15.4286,
					beat = 45.0001,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 15.6,
					beat = 45.5,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 16.4571,
					beat = 47.9999,
					lane = 2,
					note = 74,
					velocity = 107
				},
				{
					time = 16.6286,
					beat = 48.5001,
					lane = 2,
					note = 74,
					velocity = 107
				},
				{
					time = 16.8,
					beat = 49.0,
					lane = 2,
					note = 74,
					velocity = 107
				},
				{
					time = 16.9714,
					beat = 49.4999,
					lane = 2,
					note = 74,
					velocity = 107
				},
				{
					time = 18.5143,
					beat = 54.0001,
					lane = 2,
					note = 74,
					velocity = 83
				},
				{
					time = 18.6857,
					beat = 54.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 18.8571,
					beat = 54.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 19.2,
					beat = 56.0,
					lane = 2,
					note = 74,
					velocity = 83
				},
				{
					time = 19.3714,
					beat = 56.4999,
					lane = 2,
					note = 74,
					velocity = 83
				},
				{
					time = 19.5428,
					beat = 56.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 19.7143,
					beat = 57.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 20.5714,
					beat = 59.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 20.7428,
					beat = 60.4999,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 20.9143,
					beat = 61.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 21.0857,
					beat = 61.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 21.9428,
					beat = 63.9999,
					lane = 2,
					note = 74,
					velocity = 107
				},
				{
					time = 22.1143,
					beat = 64.5001,
					lane = 2,
					note = 74,
					velocity = 107
				},
				{
					time = 22.2857,
					beat = 65.0,
					lane = 2,
					note = 74,
					velocity = 107
				},
				{
					time = 22.4571,
					beat = 65.4999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 24.0,
					beat = 70.0,
					lane = 2,
					note = 74,
					velocity = 83
				},
				{
					time = 24.1714,
					beat = 70.4999,
					lane = 2,
					note = 74,
					velocity = 83
				},
				{
					time = 24.3428,
					beat = 70.9999,
					lane = 2,
					note = 74,
					velocity = 83
				},
				{
					time = 24.6857,
					beat = 72.0,
					lane = 2,
					note = 74,
					velocity = 83
				},
				{
					time = 24.8571,
					beat = 72.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 25.0286,
					beat = 73.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 25.2,
					beat = 73.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 26.0571,
					beat = 75.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 26.2286,
					beat = 76.5001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 26.4,
					beat = 77.0,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 26.5714,
					beat = 77.4999,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 27.4286,
					beat = 80.0001,
					lane = 2,
					note = 74,
					velocity = 107
				},
				{
					time = 27.6,
					beat = 80.5,
					lane = 2,
					note = 74,
					velocity = 107
				},
				{
					time = 27.7714,
					beat = 81.0,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 27.9428,
					beat = 81.4999,
					lane = 2,
					note = 74,
					velocity = 107
				},
				{
					time = 30.1714,
					beat = 88.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 30.5143,
					beat = 89.0001,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 30.6857,
					beat = 89.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 30.9428,
					beat = 90.2499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 31.1143,
					beat = 90.7501,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 31.2857,
					beat = 91.25,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 31.5428,
					beat = 91.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 31.8857,
					beat = 93.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 32.0571,
					beat = 93.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 32.3143,
					beat = 94.2501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 32.4857,
					beat = 94.75,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 32.6571,
					beat = 95.2499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 32.9143,
					beat = 96.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 33.2571,
					beat = 96.9999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 33.4286,
					beat = 97.5001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 33.6857,
					beat = 98.25,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 33.8571,
					beat = 98.7499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 34.0286,
					beat = 99.2501,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 34.2857,
					beat = 100.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 34.4571,
					beat = 100.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 34.6286,
					beat = 101.0001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 34.9714,
					beat = 102.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 35.3143,
					beat = 103.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 35.6571,
					beat = 103.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 36.0,
					beat = 105.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 36.1714,
					beat = 105.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 36.4286,
					beat = 106.2501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 36.6,
					beat = 106.75,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 36.7714,
					beat = 107.25,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 37.0286,
					beat = 108.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 37.3714,
					beat = 109.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 37.5428,
					beat = 109.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 37.8,
					beat = 110.25,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 37.9714,
					beat = 110.75,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 38.1428,
					beat = 111.2499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 38.4,
					beat = 112.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 38.7428,
					beat = 112.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 38.9143,
					beat = 113.5001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 39.1714,
					beat = 114.25,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 39.3428,
					beat = 114.7499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 39.5143,
					beat = 115.2501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 39.7714,
					beat = 116.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 39.9428,
					beat = 116.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 40.1143,
					beat = 117.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 40.4571,
					beat = 117.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 40.8,
					beat = 119.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 41.1428,
					beat = 119.9999,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 41.4857,
					beat = 121.0,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 41.6571,
					beat = 121.4999,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 41.9143,
					beat = 122.2501,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 42.0857,
					beat = 122.75,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 42.2571,
					beat = 123.2499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 42.5143,
					beat = 124.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 42.8571,
					beat = 124.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 43.0286,
					beat = 125.5001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 43.2857,
					beat = 126.25,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 43.4571,
					beat = 126.7499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 43.6286,
					beat = 127.2501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 43.8857,
					beat = 128.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 44.2286,
					beat = 129.0001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 44.4,
					beat = 129.5001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 44.6571,
					beat = 130.2499,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 44.8286,
					beat = 130.7501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 45.0,
					beat = 131.2501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 45.2571,
					beat = 131.9999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 45.4286,
					beat = 132.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 45.6,
					beat = 133.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 45.9428,
					beat = 133.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 46.2857,
					beat = 135.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 46.6286,
					beat = 136.0001,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 46.9714,
					beat = 137.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 47.1428,
					beat = 137.4999,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 47.4,
					beat = 138.2501,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 47.5714,
					beat = 138.75,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 47.7428,
					beat = 139.2499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 48.0,
					beat = 140.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 48.3428,
					beat = 140.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 48.5143,
					beat = 141.5001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 48.7714,
					beat = 142.25,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 48.9428,
					beat = 142.7499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 49.1143,
					beat = 143.2501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 49.3714,
					beat = 144.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 49.7143,
					beat = 145.0001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 49.8857,
					beat = 145.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 50.1428,
					beat = 146.2499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 50.3143,
					beat = 146.7501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 50.4857,
					beat = 147.25,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 50.7428,
					beat = 147.9999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 50.9143,
					beat = 148.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 51.0857,
					beat = 149.0,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 51.4286,
					beat = 150.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 51.7714,
					beat = 151.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 52.1143,
					beat = 152.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 52.6285,
					beat = 153.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 53.3143,
					beat = 155.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 53.4857,
					beat = 156.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 53.6571,
					beat = 156.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 54.0,
					beat = 157.5001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 54.1714,
					beat = 158.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 54.3428,
					beat = 158.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 54.5143,
					beat = 159.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 54.8571,
					beat = 159.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 55.3714,
					beat = 161.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 56.0571,
					beat = 163.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 56.4,
					beat = 164.5001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 56.9143,
					beat = 166.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 57.0857,
					beat = 166.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 57.2571,
					beat = 166.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 57.6,
					beat = 168.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 58.1143,
					beat = 169.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 58.8,
					beat = 171.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 58.9714,
					beat = 172.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 59.1428,
					beat = 172.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 59.4857,
					beat = 173.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 59.6571,
					beat = 173.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 59.8285,
					beat = 174.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 60.0,
					beat = 175.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 60.3428,
					beat = 175.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 60.8571,
					beat = 177.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 61.5428,
					beat = 179.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 61.8857,
					beat = 180.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 62.4,
					beat = 182.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 62.5714,
					beat = 182.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 62.7428,
					beat = 182.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 63.0857,
					beat = 184.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 63.6,
					beat = 185.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 64.2857,
					beat = 187.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 64.4571,
					beat = 188.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 64.6285,
					beat = 188.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 64.9714,
					beat = 189.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 65.1428,
					beat = 189.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 65.3143,
					beat = 190.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 65.4857,
					beat = 191.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 65.8285,
					beat = 191.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 66.3428,
					beat = 193.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 67.0285,
					beat = 195.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 67.3714,
					beat = 196.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 67.8857,
					beat = 198.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 68.0571,
					beat = 198.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 68.2285,
					beat = 198.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 68.5714,
					beat = 200.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 69.0857,
					beat = 201.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 69.7714,
					beat = 203.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 69.9428,
					beat = 203.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 70.1143,
					beat = 204.5001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 70.4571,
					beat = 205.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 70.6285,
					beat = 205.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 70.8,
					beat = 206.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 70.9714,
					beat = 207.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 71.3143,
					beat = 208.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 71.8285,
					beat = 209.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 72.5143,
					beat = 211.5001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 72.8571,
					beat = 212.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 73.3714,
					beat = 214.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 73.5428,
					beat = 214.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 73.7143,
					beat = 215.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 76.8,
					beat = 224.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 77.1428,
					beat = 224.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 77.3143,
					beat = 225.5001,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 77.5714,
					beat = 226.25,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 77.7428,
					beat = 226.7499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 77.9143,
					beat = 227.2501,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 78.1714,
					beat = 228.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 78.5143,
					beat = 229.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 78.6857,
					beat = 229.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 78.9428,
					beat = 230.2499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 79.1143,
					beat = 230.7501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 79.2857,
					beat = 231.2501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 79.5428,
					beat = 231.9999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 79.8857,
					beat = 233.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 80.0571,
					beat = 233.5,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 80.3143,
					beat = 234.2501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 80.4857,
					beat = 234.7501,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 80.6571,
					beat = 235.25,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 80.9143,
					beat = 236.0001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 81.0857,
					beat = 236.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 81.2571,
					beat = 237.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 81.6,
					beat = 238.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 81.9428,
					beat = 238.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 82.2857,
					beat = 240.0001,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 82.6285,
					beat = 240.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 82.8,
					beat = 241.5001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 83.0571,
					beat = 242.25,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 83.2285,
					beat = 242.7499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 83.4,
					beat = 243.2501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 83.6571,
					beat = 244.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 84.0,
					beat = 245.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 84.1714,
					beat = 245.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 84.4285,
					beat = 246.2499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 84.6,
					beat = 246.7501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 84.7714,
					beat = 247.25,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 85.0285,
					beat = 247.9999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 85.3714,
					beat = 249.0,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 85.5428,
					beat = 249.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 85.8,
					beat = 250.2501,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 85.9714,
					beat = 250.75,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 86.1428,
					beat = 251.2499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 86.4,
					beat = 252.0001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 86.5714,
					beat = 252.5,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 86.7428,
					beat = 252.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 87.0857,
					beat = 254.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 87.4285,
					beat = 254.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 87.7714,
					beat = 256.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 88.1142,
					beat = 256.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 88.2857,
					beat = 257.5001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 88.5428,
					beat = 258.2499,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 88.7142,
					beat = 258.7499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 88.8857,
					beat = 259.2501,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 89.1428,
					beat = 259.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 89.4857,
					beat = 261.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 89.6571,
					beat = 261.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 89.9142,
					beat = 262.2499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 90.0857,
					beat = 262.7501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 90.2571,
					beat = 263.25,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 90.5142,
					beat = 263.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 90.8571,
					beat = 265.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 91.0285,
					beat = 265.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 91.2857,
					beat = 266.2501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 91.4571,
					beat = 266.75,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 91.6285,
					beat = 267.2499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 91.8857,
					beat = 268.0001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 92.0571,
					beat = 268.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 92.2285,
					beat = 268.9999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 92.5714,
					beat = 270.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 92.9142,
					beat = 270.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 93.2571,
					beat = 272.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 93.6,
					beat = 273.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 93.7714,
					beat = 273.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 94.0285,
					beat = 274.2499,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 94.2,
					beat = 274.7501,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 94.3714,
					beat = 275.25,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 94.6285,
					beat = 275.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 94.9714,
					beat = 277.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 95.1428,
					beat = 277.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 95.4,
					beat = 278.2501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 95.5714,
					beat = 278.75,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 95.7428,
					beat = 279.2499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 96.0,
					beat = 280.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 96.3428,
					beat = 281.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 96.5142,
					beat = 281.4999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 96.7714,
					beat = 282.25,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 96.9428,
					beat = 282.75,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 97.1142,
					beat = 283.2499,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 97.3714,
					beat = 284.0,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 97.5428,
					beat = 284.5,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 97.7142,
					beat = 284.9999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 98.0571,
					beat = 286.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 98.4,
					beat = 287.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 98.7428,
					beat = 288.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 99.0857,
					beat = 289.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 99.2571,
					beat = 289.5,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 99.5142,
					beat = 290.2499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 99.6857,
					beat = 290.7501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 99.8571,
					beat = 291.25,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 100.1142,
					beat = 291.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 100.4571,
					beat = 293.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 100.6285,
					beat = 293.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 100.8857,
					beat = 294.2501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 101.0571,
					beat = 294.75,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 101.2285,
					beat = 295.2499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 101.4857,
					beat = 296.0001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 101.8285,
					beat = 296.9999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 102.0,
					beat = 297.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 102.2571,
					beat = 298.25,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 102.4285,
					beat = 298.7499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 102.6,
					beat = 299.2501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 102.8571,
					beat = 300.0,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 103.0285,
					beat = 300.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 103.2,
					beat = 301.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 103.5428,
					beat = 302.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 103.8857,
					beat = 303.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 104.2285,
					beat = 303.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 104.5714,
					beat = 305.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 104.7428,
					beat = 305.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 105.0,
					beat = 306.2501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 105.1714,
					beat = 306.75,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 105.3428,
					beat = 307.25,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 105.6,
					beat = 308.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 105.9428,
					beat = 309.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 106.1142,
					beat = 309.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 106.3714,
					beat = 310.25,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 106.5428,
					beat = 310.75,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 106.7142,
					beat = 311.2499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 106.9714,
					beat = 312.0,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 107.3142,
					beat = 312.9999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 107.4857,
					beat = 313.5001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 107.7428,
					beat = 314.25,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 107.9142,
					beat = 314.7499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 108.0857,
					beat = 315.2501,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 108.3428,
					beat = 316.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 108.5142,
					beat = 316.4999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 108.6857,
					beat = 317.0001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 109.0285,
					beat = 317.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 109.3714,
					beat = 319.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 109.7142,
					beat = 319.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 110.0571,
					beat = 321.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 110.2285,
					beat = 321.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 110.4857,
					beat = 322.2501,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 110.6571,
					beat = 322.75,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 110.8285,
					beat = 323.2499,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 111.0857,
					beat = 324.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 111.4285,
					beat = 324.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 111.6,
					beat = 325.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 111.8571,
					beat = 326.25,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 112.0285,
					beat = 326.7499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 112.2,
					beat = 327.2501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 112.4571,
					beat = 328.0,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 112.8,
					beat = 329.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 112.9714,
					beat = 329.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 113.2285,
					beat = 330.2499,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 113.4,
					beat = 330.7501,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 113.5714,
					beat = 331.2501,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 113.8285,
					beat = 331.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 114.0,
					beat = 332.5001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 114.1714,
					beat = 333.0001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 114.5142,
					beat = 333.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 114.8571,
					beat = 335.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 115.2,
					beat = 336.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 115.5428,
					beat = 337.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 115.7142,
					beat = 337.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 115.9714,
					beat = 338.2501,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 116.1428,
					beat = 338.75,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 116.3142,
					beat = 339.2499,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 116.5714,
					beat = 340.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 116.9142,
					beat = 340.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 117.0857,
					beat = 341.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 117.3428,
					beat = 342.25,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 117.5142,
					beat = 342.7499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 117.6857,
					beat = 343.2501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 117.9428,
					beat = 344.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 118.2857,
					beat = 345.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 118.4571,
					beat = 345.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 118.7142,
					beat = 346.2499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 118.8857,
					beat = 346.7501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 119.0571,
					beat = 347.25,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 119.3142,
					beat = 347.9999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 119.4857,
					beat = 348.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 119.6571,
					beat = 349.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 119.9999,
					beat = 349.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 120.3428,
					beat = 351.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 120.6857,
					beat = 352.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 121.0285,
					beat = 352.9999,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 121.1999,
					beat = 353.4999,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 121.4571,
					beat = 354.25,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 121.6285,
					beat = 354.7499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 121.7999,
					beat = 355.2499,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 122.0571,
					beat = 356.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 122.3999,
					beat = 356.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 122.5714,
					beat = 357.5001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 122.8285,
					beat = 358.2499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 122.9999,
					beat = 358.7499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 123.1714,
					beat = 359.2501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 123.4285,
					beat = 359.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 123.7714,
					beat = 361.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 123.9428,
					beat = 361.5,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 124.1999,
					beat = 362.2499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 124.3714,
					beat = 362.7501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 124.5428,
					beat = 363.25,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 124.7999,
					beat = 363.9999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 124.9714,
					beat = 364.5001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 125.1428,
					beat = 365.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 125.4857,
					beat = 366.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 125.8285,
					beat = 366.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 126.1714,
					beat = 368.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 126.5142,
					beat = 368.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 126.6857,
					beat = 369.5001,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 126.9428,
					beat = 370.25,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 127.1142,
					beat = 370.7499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 127.2857,
					beat = 371.2501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 127.5428,
					beat = 372.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 127.8857,
					beat = 373.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 128.0571,
					beat = 373.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 128.3142,
					beat = 374.2499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 128.4857,
					beat = 374.7501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 128.6571,
					beat = 375.25,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 128.9142,
					beat = 375.9999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 129.2571,
					beat = 377.0,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 129.4285,
					beat = 377.4999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 129.6857,
					beat = 378.2501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 129.8571,
					beat = 378.75,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 130.0285,
					beat = 379.2499,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 130.2857,
					beat = 380.0001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 130.4571,
					beat = 380.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 130.6285,
					beat = 381.0,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 130.9714,
					beat = 382.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 131.3142,
					beat = 382.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 131.6571,
					beat = 384.0,
					lane = 3,
					note = 76,
					velocity = 107
				}
			}
		},
		Keyboard = {
			Notes = {
				{
					time = 2.7429,
					beat = 8.0001,
					lane = 4,
					note = 89,
					velocity = 117
				},
				{
					time = 4.1143,
					beat = 12.0,
					lane = 2,
					note = 86,
					velocity = 117
				},
				{
					time = 5.4857,
					beat = 16.0,
					lane = 3,
					note = 88,
					velocity = 117
				},
				{
					time = 8.2286,
					beat = 24.0001,
					lane = 2,
					note = 86,
					velocity = 117
				},
				{
					time = 9.6,
					beat = 28.0,
					lane = 1,
					note = 84,
					velocity = 117
				},
				{
					time = 10.9714,
					beat = 31.9999,
					lane = 4,
					note = 89,
					velocity = 117
				},
				{
					time = 13.7143,
					beat = 40.0001,
					lane = 2,
					note = 86,
					velocity = 117
				},
				{
					time = 15.0857,
					beat = 44.0,
					lane = 1,
					note = 84,
					velocity = 117
				},
				{
					time = 16.4571,
					beat = 47.9999,
					lane = 4,
					note = 89,
					velocity = 117
				},
				{
					time = 19.2,
					beat = 56.0,
					lane = 3,
					note = 88,
					velocity = 87
				},
				{
					time = 19.7143,
					beat = 57.5001,
					lane = 3,
					note = 88,
					velocity = 105
				},
				{
					time = 20.5714,
					beat = 59.9999,
					lane = 1,
					note = 84,
					velocity = 87
				},
				{
					time = 20.7428,
					beat = 60.4999,
					lane = 1,
					note = 84,
					velocity = 105
				},
				{
					time = 20.9143,
					beat = 61.0001,
					lane = 1,
					note = 84,
					velocity = 87
				},
				{
					time = 21.0857,
					beat = 61.5,
					lane = 1,
					note = 84,
					velocity = 105
				},
				{
					time = 21.2571,
					beat = 61.9999,
					lane = 3,
					note = 88,
					velocity = 87
				},
				{
					time = 21.4286,
					beat = 62.5001,
					lane = 3,
					note = 88,
					velocity = 105
				},
				{
					time = 21.6,
					beat = 63.0,
					lane = 3,
					note = 88,
					velocity = 87
				},
				{
					time = 21.9428,
					beat = 63.9999,
					lane = 4,
					note = 89,
					velocity = 87
				},
				{
					time = 22.4571,
					beat = 65.4999,
					lane = 4,
					note = 89,
					velocity = 105
				},
				{
					time = 23.1428,
					beat = 67.4999,
					lane = 1,
					note = 84,
					velocity = 89
				},
				{
					time = 23.3143,
					beat = 68.0001,
					lane = 3,
					note = 88,
					velocity = 87
				},
				{
					time = 23.4857,
					beat = 68.5,
					lane = 3,
					note = 88,
					velocity = 105
				},
				{
					time = 23.6571,
					beat = 68.9999,
					lane = 3,
					note = 88,
					velocity = 87
				},
				{
					time = 23.8286,
					beat = 69.5001,
					lane = 3,
					note = 88,
					velocity = 105
				},
				{
					time = 24.0,
					beat = 70.0,
					lane = 2,
					note = 86,
					velocity = 87
				},
				{
					time = 24.1714,
					beat = 70.4999,
					lane = 2,
					note = 86,
					velocity = 105
				},
				{
					time = 24.3428,
					beat = 70.9999,
					lane = 2,
					note = 86,
					velocity = 87
				},
				{
					time = 24.6857,
					beat = 72.0,
					lane = 1,
					note = 84,
					velocity = 87
				},
				{
					time = 25.2,
					beat = 73.5,
					lane = 1,
					note = 84,
					velocity = 105
				},
				{
					time = 25.8857,
					beat = 75.5,
					lane = 2,
					note = 86,
					velocity = 89
				},
				{
					time = 26.0571,
					beat = 75.9999,
					lane = 3,
					note = 88,
					velocity = 87
				},
				{
					time = 26.2286,
					beat = 76.5001,
					lane = 3,
					note = 88,
					velocity = 105
				},
				{
					time = 26.4,
					beat = 77.0,
					lane = 3,
					note = 88,
					velocity = 87
				},
				{
					time = 26.5714,
					beat = 77.4999,
					lane = 3,
					note = 88,
					velocity = 105
				},
				{
					time = 26.7428,
					beat = 77.9999,
					lane = 4,
					note = 89,
					velocity = 87
				},
				{
					time = 26.9143,
					beat = 78.5001,
					lane = 4,
					note = 89,
					velocity = 105
				},
				{
					time = 27.0857,
					beat = 79.0,
					lane = 4,
					note = 89,
					velocity = 87
				},
				{
					time = 27.4286,
					beat = 80.0001,
					lane = 2,
					note = 86,
					velocity = 87
				},
				{
					time = 27.9428,
					beat = 81.4999,
					lane = 2,
					note = 86,
					velocity = 105
				},
				{
					time = 28.6286,
					beat = 83.5001,
					lane = 2,
					note = 86,
					velocity = 89
				},
				{
					time = 28.8,
					beat = 84.0,
					lane = 3,
					note = 88,
					velocity = 87
				},
				{
					time = 29.1428,
					beat = 84.9999,
					lane = 2,
					note = 86,
					velocity = 87
				},
				{
					time = 30.1714,
					beat = 88.0,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 30.5143,
					beat = 89.0001,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 30.6857,
					beat = 89.5,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 30.9428,
					beat = 90.2499,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 31.1143,
					beat = 90.7501,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 31.2857,
					beat = 91.25,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 31.5428,
					beat = 91.9999,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 31.8857,
					beat = 93.0,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 32.0571,
					beat = 93.4999,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 32.3143,
					beat = 94.2501,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 32.4857,
					beat = 94.75,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 32.6571,
					beat = 95.2499,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 32.9143,
					beat = 96.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 33.2571,
					beat = 96.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 33.4286,
					beat = 97.5001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 33.6857,
					beat = 98.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 33.8571,
					beat = 98.7499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 34.0286,
					beat = 99.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 34.2857,
					beat = 100.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 34.4571,
					beat = 100.4999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 34.6286,
					beat = 101.0001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 34.9714,
					beat = 102.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 35.3143,
					beat = 103.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 35.6571,
					beat = 103.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 36.0,
					beat = 105.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 36.1714,
					beat = 105.5,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 36.4286,
					beat = 106.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 36.6,
					beat = 106.75,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 36.7714,
					beat = 107.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 37.0286,
					beat = 108.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 37.3714,
					beat = 109.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 37.5428,
					beat = 109.4999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 37.8,
					beat = 110.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 37.9714,
					beat = 110.75,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 38.1428,
					beat = 111.2499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 38.4,
					beat = 112.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 38.7428,
					beat = 112.9999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 38.9143,
					beat = 113.5001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 39.1714,
					beat = 114.25,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 39.3428,
					beat = 114.7499,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 39.5143,
					beat = 115.2501,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 39.7714,
					beat = 116.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 39.9428,
					beat = 116.4999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 40.1143,
					beat = 117.0001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 40.4571,
					beat = 117.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 40.8,
					beat = 119.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 41.1428,
					beat = 119.9999,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 41.4857,
					beat = 121.0,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 41.6571,
					beat = 121.4999,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 41.9143,
					beat = 122.2501,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 42.0857,
					beat = 122.75,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 42.2571,
					beat = 123.2499,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 42.5143,
					beat = 124.0001,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 42.8571,
					beat = 124.9999,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 43.0286,
					beat = 125.5001,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 43.2857,
					beat = 126.25,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 43.4571,
					beat = 126.7499,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 43.6286,
					beat = 127.2501,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 43.8857,
					beat = 128.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 44.2286,
					beat = 129.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 44.4,
					beat = 129.5001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 44.6571,
					beat = 130.2499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 44.8286,
					beat = 130.7501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 45.0,
					beat = 131.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 45.2571,
					beat = 131.9999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 45.4286,
					beat = 132.5001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 45.6,
					beat = 133.0001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 45.9428,
					beat = 133.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 46.2857,
					beat = 135.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 46.6286,
					beat = 136.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 46.9714,
					beat = 137.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 47.1428,
					beat = 137.4999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 47.4,
					beat = 138.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 47.5714,
					beat = 138.75,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 47.7428,
					beat = 139.2499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 48.0,
					beat = 140.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 48.3428,
					beat = 140.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 48.5143,
					beat = 141.5001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 48.7714,
					beat = 142.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 48.9428,
					beat = 142.7499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 49.1143,
					beat = 143.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 49.3714,
					beat = 144.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 49.7143,
					beat = 145.0001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 49.8857,
					beat = 145.5,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 50.1428,
					beat = 146.2499,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 50.3143,
					beat = 146.7501,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 50.4857,
					beat = 147.25,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 50.7428,
					beat = 147.9999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 50.9143,
					beat = 148.5001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 51.0857,
					beat = 149.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 51.4286,
					beat = 150.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 51.7714,
					beat = 151.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 52.1143,
					beat = 152.0001,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 52.4571,
					beat = 152.9999,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 52.6285,
					beat = 153.4999,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 52.8857,
					beat = 154.25,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 53.0571,
					beat = 154.7499,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 53.2285,
					beat = 155.2499,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 53.4857,
					beat = 156.0,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 53.8285,
					beat = 156.9999,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 54.0,
					beat = 157.5001,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 54.2571,
					beat = 158.2499,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 54.4285,
					beat = 158.7499,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 54.6,
					beat = 159.2501,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 54.8571,
					beat = 159.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 55.2,
					beat = 161.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 55.3714,
					beat = 161.5,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 55.6285,
					beat = 162.2499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 55.8,
					beat = 162.7501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 55.9714,
					beat = 163.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 56.2285,
					beat = 163.9999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 56.4,
					beat = 164.5001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 56.5714,
					beat = 165.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 56.9143,
					beat = 166.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 57.2571,
					beat = 166.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 57.6,
					beat = 168.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 57.9428,
					beat = 168.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 58.1143,
					beat = 169.5001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 58.3714,
					beat = 170.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 58.5428,
					beat = 170.7499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 58.7143,
					beat = 171.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 58.9714,
					beat = 172.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 59.3143,
					beat = 173.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 59.4857,
					beat = 173.5,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 59.7428,
					beat = 174.2499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 59.9143,
					beat = 174.7501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 60.0857,
					beat = 175.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 60.3428,
					beat = 175.9999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 60.6857,
					beat = 177.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 60.8571,
					beat = 177.4999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 61.1143,
					beat = 178.2501,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 61.2857,
					beat = 178.75,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 61.4571,
					beat = 179.2499,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 61.7143,
					beat = 180.0001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 61.8857,
					beat = 180.5,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 62.0571,
					beat = 181.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 62.4,
					beat = 182.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 62.7428,
					beat = 182.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 63.0857,
					beat = 184.0,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 63.4285,
					beat = 184.9999,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 63.6,
					beat = 185.5001,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 63.8571,
					beat = 186.25,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 64.0285,
					beat = 186.7499,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 64.2,
					beat = 187.2501,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 64.4571,
					beat = 188.0,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 64.8,
					beat = 189.0001,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 64.9714,
					beat = 189.5,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 65.2285,
					beat = 190.2499,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 65.4,
					beat = 190.7501,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 65.5714,
					beat = 191.25,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 65.8285,
					beat = 191.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 66.1714,
					beat = 193.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 66.3428,
					beat = 193.4999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 66.6,
					beat = 194.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 66.7714,
					beat = 194.75,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 66.9428,
					beat = 195.2499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 67.2,
					beat = 196.0001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 67.3714,
					beat = 196.5,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 67.5428,
					beat = 196.9999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 67.8857,
					beat = 198.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 68.2285,
					beat = 198.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 68.5714,
					beat = 200.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 68.9143,
					beat = 201.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 69.0857,
					beat = 201.5,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 69.3428,
					beat = 202.2499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 69.5143,
					beat = 202.7501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 69.6857,
					beat = 203.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 69.9428,
					beat = 203.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 70.2857,
					beat = 205.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 70.4571,
					beat = 205.5,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 70.7143,
					beat = 206.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 70.8857,
					beat = 206.75,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 71.0571,
					beat = 207.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 71.3143,
					beat = 208.0001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 71.6571,
					beat = 209.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 71.8285,
					beat = 209.4999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 72.0857,
					beat = 210.25,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 72.2571,
					beat = 210.75,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 72.4285,
					beat = 211.2499,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 72.6857,
					beat = 212.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 72.8571,
					beat = 212.5,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 73.0285,
					beat = 212.9999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 73.3714,
					beat = 214.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 73.7143,
					beat = 215.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 76.8,
					beat = 224.0001,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 77.1428,
					beat = 224.9999,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 77.3143,
					beat = 225.5001,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 77.5714,
					beat = 226.25,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 77.7428,
					beat = 226.7499,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 77.9143,
					beat = 227.2501,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 78.1714,
					beat = 228.0,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 78.5143,
					beat = 229.0001,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 78.6857,
					beat = 229.5001,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 78.9428,
					beat = 230.2499,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 79.1143,
					beat = 230.7501,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 79.2857,
					beat = 231.2501,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 79.5428,
					beat = 231.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 79.8857,
					beat = 233.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 80.0571,
					beat = 233.5,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 80.3143,
					beat = 234.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 80.4857,
					beat = 234.7501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 80.6571,
					beat = 235.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 80.9143,
					beat = 236.0001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 81.0857,
					beat = 236.5001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 81.2571,
					beat = 237.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 81.6,
					beat = 238.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 81.9428,
					beat = 238.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 82.2857,
					beat = 240.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 82.6285,
					beat = 240.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 82.8,
					beat = 241.5001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 83.0571,
					beat = 242.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 83.2285,
					beat = 242.7499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 83.4,
					beat = 243.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 83.6571,
					beat = 244.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 84.0,
					beat = 245.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 84.1714,
					beat = 245.5,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 84.4285,
					beat = 246.2499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 84.6,
					beat = 246.7501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 84.7714,
					beat = 247.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 85.0285,
					beat = 247.9999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 85.3714,
					beat = 249.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 85.5428,
					beat = 249.4999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 85.8,
					beat = 250.2501,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 85.9714,
					beat = 250.75,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 86.1428,
					beat = 251.2499,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 86.4,
					beat = 252.0001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 86.5714,
					beat = 252.5,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 86.7428,
					beat = 252.9999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 87.0857,
					beat = 254.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 87.4285,
					beat = 254.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 87.7714,
					beat = 256.0,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 88.1142,
					beat = 256.9999,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 88.2857,
					beat = 257.5001,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 88.5428,
					beat = 258.2499,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 88.7142,
					beat = 258.7499,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 88.8857,
					beat = 259.2501,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 89.1428,
					beat = 259.9999,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 89.4857,
					beat = 261.0001,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 89.6571,
					beat = 261.5,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 89.9142,
					beat = 262.2499,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 90.0857,
					beat = 262.7501,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 90.2571,
					beat = 263.25,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 90.5142,
					beat = 263.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 90.8571,
					beat = 265.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 91.0285,
					beat = 265.4999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 91.2857,
					beat = 266.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 91.4571,
					beat = 266.75,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 91.6285,
					beat = 267.2499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 91.8857,
					beat = 268.0001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 92.0571,
					beat = 268.5,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 92.2285,
					beat = 268.9999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 92.5714,
					beat = 270.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 92.9142,
					beat = 270.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 93.2571,
					beat = 272.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 93.6,
					beat = 273.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 93.7714,
					beat = 273.5,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 94.0285,
					beat = 274.2499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 94.2,
					beat = 274.7501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 94.3714,
					beat = 275.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 94.6285,
					beat = 275.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 94.9714,
					beat = 277.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 95.1428,
					beat = 277.4999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 95.4,
					beat = 278.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 95.5714,
					beat = 278.75,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 95.7428,
					beat = 279.2499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 96.0,
					beat = 280.0001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 96.3428,
					beat = 281.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 96.5142,
					beat = 281.4999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 96.7714,
					beat = 282.25,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 96.9428,
					beat = 282.75,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 97.1142,
					beat = 283.2499,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 97.3714,
					beat = 284.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 97.5428,
					beat = 284.5,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 97.7142,
					beat = 284.9999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 98.0571,
					beat = 286.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 98.4,
					beat = 287.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 98.7428,
					beat = 288.0,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 99.0857,
					beat = 289.0001,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 99.2571,
					beat = 289.5,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 99.5142,
					beat = 290.2499,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 99.6857,
					beat = 290.7501,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 99.8571,
					beat = 291.25,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 100.1142,
					beat = 291.9999,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 100.4571,
					beat = 293.0,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 100.6285,
					beat = 293.4999,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 100.8857,
					beat = 294.2501,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 101.0571,
					beat = 294.75,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 101.2285,
					beat = 295.2499,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 101.4857,
					beat = 296.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 101.8285,
					beat = 296.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 102.0,
					beat = 297.5001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 102.2571,
					beat = 298.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 102.4285,
					beat = 298.7499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 102.6,
					beat = 299.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 102.8571,
					beat = 300.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 103.0285,
					beat = 300.4999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 103.2,
					beat = 301.0001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 103.5428,
					beat = 302.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 103.8857,
					beat = 303.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 104.2285,
					beat = 303.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 104.5714,
					beat = 305.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 104.7428,
					beat = 305.5,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 105.0,
					beat = 306.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 105.1714,
					beat = 306.75,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 105.3428,
					beat = 307.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 105.6,
					beat = 308.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 105.9428,
					beat = 309.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 106.1142,
					beat = 309.4999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 106.3714,
					beat = 310.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 106.5428,
					beat = 310.75,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 106.7142,
					beat = 311.2499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 106.9714,
					beat = 312.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 107.3142,
					beat = 312.9999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 107.4857,
					beat = 313.5001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 107.7428,
					beat = 314.25,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 107.9142,
					beat = 314.7499,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 108.0857,
					beat = 315.2501,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 108.3428,
					beat = 316.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 108.5142,
					beat = 316.4999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 108.6857,
					beat = 317.0001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 109.0285,
					beat = 317.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 109.3714,
					beat = 319.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 109.7142,
					beat = 319.9999,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 110.0571,
					beat = 321.0,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 110.2285,
					beat = 321.4999,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 110.4857,
					beat = 322.2501,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 110.6571,
					beat = 322.75,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 110.8285,
					beat = 323.2499,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 111.0857,
					beat = 324.0001,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 111.4285,
					beat = 324.9999,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 111.6,
					beat = 325.5001,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 111.8571,
					beat = 326.25,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 112.0285,
					beat = 326.7499,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 112.2,
					beat = 327.2501,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 112.4571,
					beat = 328.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 112.8,
					beat = 329.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 112.9714,
					beat = 329.5001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 113.2285,
					beat = 330.2499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 113.4,
					beat = 330.7501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 113.5714,
					beat = 331.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 113.8285,
					beat = 331.9999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 114.0,
					beat = 332.5001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 114.1714,
					beat = 333.0001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 114.5142,
					beat = 333.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 114.8571,
					beat = 335.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 115.2,
					beat = 336.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 115.5428,
					beat = 337.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 115.7142,
					beat = 337.4999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 115.9714,
					beat = 338.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 116.1428,
					beat = 338.75,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 116.3142,
					beat = 339.2499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 116.5714,
					beat = 340.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 116.9142,
					beat = 340.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 117.0857,
					beat = 341.5001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 117.3428,
					beat = 342.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 117.5142,
					beat = 342.7499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 117.6857,
					beat = 343.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 117.9428,
					beat = 344.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 118.2857,
					beat = 345.0001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 118.4571,
					beat = 345.5,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 118.7142,
					beat = 346.2499,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 118.8857,
					beat = 346.7501,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 119.0571,
					beat = 347.25,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 119.3142,
					beat = 347.9999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 119.4857,
					beat = 348.5001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 119.6571,
					beat = 349.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 119.9999,
					beat = 349.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 120.3428,
					beat = 351.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 120.6857,
					beat = 352.0001,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 121.0285,
					beat = 352.9999,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 121.1999,
					beat = 353.4999,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 121.4571,
					beat = 354.25,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 121.6285,
					beat = 354.7499,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 121.7999,
					beat = 355.2499,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 122.0571,
					beat = 356.0,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 122.3999,
					beat = 356.9999,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 122.5714,
					beat = 357.5001,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 122.8285,
					beat = 358.2499,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 122.9999,
					beat = 358.7499,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 123.1714,
					beat = 359.2501,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 123.4285,
					beat = 359.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 123.7714,
					beat = 361.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 123.9428,
					beat = 361.5,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 124.1999,
					beat = 362.2499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 124.3714,
					beat = 362.7501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 124.5428,
					beat = 363.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 124.7999,
					beat = 363.9999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 124.9714,
					beat = 364.5001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 125.1428,
					beat = 365.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 125.4857,
					beat = 366.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 125.8285,
					beat = 366.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 126.1714,
					beat = 368.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 126.5142,
					beat = 368.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 126.6857,
					beat = 369.5001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 126.9428,
					beat = 370.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 127.1142,
					beat = 370.7499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 127.2857,
					beat = 371.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 127.5428,
					beat = 372.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 127.8857,
					beat = 373.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 128.0571,
					beat = 373.5,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 128.3142,
					beat = 374.2499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 128.4857,
					beat = 374.7501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 128.6571,
					beat = 375.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 128.9142,
					beat = 375.9999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 129.2571,
					beat = 377.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 129.4285,
					beat = 377.4999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 129.6857,
					beat = 378.2501,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 129.8571,
					beat = 378.75,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 130.0285,
					beat = 379.2499,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 130.2857,
					beat = 380.0001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 130.4571,
					beat = 380.5,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 130.6285,
					beat = 381.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 130.9714,
					beat = 382.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 131.3142,
					beat = 382.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 131.6571,
					beat = 384.0,
					lane = 2,
					note = 86,
					velocity = 107
				}
			}
		}
	},
	Normal = {
		Drum = {
			Notes = {
				{
					time = 2.7429,
					beat = 8.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 3.0857,
					beat = 9.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 3.2571,
					beat = 9.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 3.6,
					beat = 10.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 3.7714,
					beat = 10.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 4.1143,
					beat = 12.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 4.4571,
					beat = 12.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 4.6286,
					beat = 13.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 4.9714,
					beat = 14.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 5.1429,
					beat = 15.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 5.3143,
					beat = 15.5,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 5.4857,
					beat = 16.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 5.8286,
					beat = 17.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 6.0,
					beat = 17.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 6.3429,
					beat = 18.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 6.5143,
					beat = 19.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 6.8571,
					beat = 19.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 7.2,
					beat = 21.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 7.3714,
					beat = 21.4999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 7.7143,
					beat = 22.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 7.8857,
					beat = 23.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 8.2286,
					beat = 24.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 8.5714,
					beat = 24.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 8.7429,
					beat = 25.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 9.0857,
					beat = 26.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 9.2571,
					beat = 26.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 9.6,
					beat = 28.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 9.9429,
					beat = 29.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 10.1143,
					beat = 29.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 10.4571,
					beat = 30.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 10.6286,
					beat = 31.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 10.9714,
					beat = 31.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 11.3143,
					beat = 33.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 11.4857,
					beat = 33.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 11.8286,
					beat = 34.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 12.0,
					beat = 35.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 12.3429,
					beat = 36.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 12.6857,
					beat = 37.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 12.8571,
					beat = 37.4999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 13.2,
					beat = 38.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 13.3714,
					beat = 38.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 13.7143,
					beat = 40.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 14.0571,
					beat = 40.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 14.2286,
					beat = 41.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 14.5714,
					beat = 42.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 14.7429,
					beat = 43.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 15.0857,
					beat = 44.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 15.4286,
					beat = 45.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 15.6,
					beat = 45.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 15.9429,
					beat = 46.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 16.1143,
					beat = 47.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 16.4571,
					beat = 47.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 16.8,
					beat = 49.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 16.9714,
					beat = 49.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 17.3143,
					beat = 50.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 17.4857,
					beat = 51.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 17.8286,
					beat = 52.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 18.1714,
					beat = 52.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 18.3428,
					beat = 53.4999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 18.6857,
					beat = 54.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 18.8571,
					beat = 54.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 19.2,
					beat = 56.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 19.5428,
					beat = 56.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 19.7143,
					beat = 57.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 20.0571,
					beat = 58.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 20.2286,
					beat = 59.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 20.5714,
					beat = 59.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 20.9143,
					beat = 61.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 21.0857,
					beat = 61.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 21.4286,
					beat = 62.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 21.6,
					beat = 63.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 21.9428,
					beat = 63.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 22.2857,
					beat = 65.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 22.4571,
					beat = 65.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 22.8,
					beat = 66.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 22.9714,
					beat = 66.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 23.3143,
					beat = 68.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 23.6571,
					beat = 68.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 23.8286,
					beat = 69.5001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 24.1714,
					beat = 70.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 24.3428,
					beat = 70.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 24.6857,
					beat = 72.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 25.0286,
					beat = 73.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 25.2,
					beat = 73.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 25.5428,
					beat = 74.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 25.7143,
					beat = 75.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 26.0571,
					beat = 75.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 26.4,
					beat = 77.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 26.5714,
					beat = 77.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 26.9143,
					beat = 78.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 27.0857,
					beat = 79.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 27.4286,
					beat = 80.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 27.7714,
					beat = 81.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 27.9428,
					beat = 81.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 28.2857,
					beat = 82.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 28.4571,
					beat = 82.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 28.8,
					beat = 84.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 28.9714,
					beat = 84.5,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 29.1428,
					beat = 84.9999,
					lane = 2,
					note = 50,
					velocity = 113
				},
				{
					time = 29.3143,
					beat = 85.5001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 29.4857,
					beat = 86.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 29.6571,
					beat = 86.4999,
					lane = 2,
					note = 50,
					velocity = 113
				},
				{
					time = 29.8286,
					beat = 87.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 30.0,
					beat = 87.5,
					lane = 2,
					note = 50,
					velocity = 113
				},
				{
					time = 30.1714,
					beat = 88.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 30.5143,
					beat = 89.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 30.6857,
					beat = 89.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 31.0286,
					beat = 90.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 31.2,
					beat = 91.0,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 31.5428,
					beat = 91.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 31.8857,
					beat = 93.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 32.0571,
					beat = 93.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 32.4,
					beat = 94.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 32.5714,
					beat = 95.0,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 32.9143,
					beat = 96.0001,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 33.2571,
					beat = 96.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 33.4286,
					beat = 97.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 33.7714,
					beat = 98.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 33.9428,
					beat = 98.9999,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 34.2857,
					beat = 100.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 34.4571,
					beat = 100.4999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 34.6286,
					beat = 101.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 34.8,
					beat = 101.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 34.9714,
					beat = 102.0,
					lane = 2,
					note = 50,
					velocity = 107
				},
				{
					time = 35.1428,
					beat = 102.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 35.3143,
					beat = 103.0001,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 35.6571,
					beat = 103.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 36.0,
					beat = 105.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 36.1714,
					beat = 105.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 36.5143,
					beat = 106.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 36.6857,
					beat = 107.0,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 37.0286,
					beat = 108.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 37.3714,
					beat = 109.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 37.5428,
					beat = 109.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 37.8857,
					beat = 110.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 38.0571,
					beat = 110.9999,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 38.4,
					beat = 112.0,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 38.7428,
					beat = 112.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 38.9143,
					beat = 113.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 39.2571,
					beat = 114.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 39.4286,
					beat = 115.0001,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 39.7714,
					beat = 116.0,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 39.9428,
					beat = 116.4999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 40.1143,
					beat = 117.0001,
					lane = 2,
					note = 50,
					velocity = 113
				},
				{
					time = 40.2857,
					beat = 117.5,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 40.4571,
					beat = 117.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 40.6286,
					beat = 118.5001,
					lane = 2,
					note = 50,
					velocity = 113
				},
				{
					time = 40.8,
					beat = 119.0,
					lane = 2,
					note = 50,
					velocity = 113
				},
				{
					time = 40.9714,
					beat = 119.5,
					lane = 2,
					note = 50,
					velocity = 113
				},
				{
					time = 41.1428,
					beat = 119.9999,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 41.4857,
					beat = 121.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 41.6571,
					beat = 121.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 42.0,
					beat = 122.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 42.1714,
					beat = 123.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 42.5143,
					beat = 124.0001,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 42.8571,
					beat = 124.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 43.0286,
					beat = 125.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 43.3714,
					beat = 126.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 43.5428,
					beat = 126.9999,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 43.8857,
					beat = 128.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 44.2286,
					beat = 129.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 44.4,
					beat = 129.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 44.7428,
					beat = 130.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 44.9143,
					beat = 131.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 45.2571,
					beat = 131.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 45.4286,
					beat = 132.5001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 45.6,
					beat = 133.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 45.7714,
					beat = 133.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 45.9428,
					beat = 133.9999,
					lane = 2,
					note = 50,
					velocity = 107
				},
				{
					time = 46.1143,
					beat = 134.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 46.2857,
					beat = 135.0,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 46.6286,
					beat = 136.0001,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 46.9714,
					beat = 137.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 47.1428,
					beat = 137.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 47.4857,
					beat = 138.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 47.6571,
					beat = 138.9999,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 48.0,
					beat = 140.0001,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 48.3428,
					beat = 140.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 48.5143,
					beat = 141.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 48.8571,
					beat = 142.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 49.0286,
					beat = 143.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 49.3714,
					beat = 144.0,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 49.7143,
					beat = 145.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 49.8857,
					beat = 145.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 50.2286,
					beat = 146.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 50.4,
					beat = 147.0001,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 50.7428,
					beat = 147.9999,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 50.9143,
					beat = 148.5001,
					lane = 2,
					note = 50,
					velocity = 122
				},
				{
					time = 51.0857,
					beat = 149.0,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 51.2571,
					beat = 149.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 51.4286,
					beat = 150.0001,
					lane = 3,
					note = 52,
					velocity = 107
				},
				{
					time = 51.6,
					beat = 150.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 51.7714,
					beat = 151.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 51.9428,
					beat = 151.4999,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 52.1143,
					beat = 152.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 52.4571,
					beat = 152.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 52.6285,
					beat = 153.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 52.9714,
					beat = 154.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 53.1428,
					beat = 154.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 53.4857,
					beat = 156.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 53.8285,
					beat = 156.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 54.0,
					beat = 157.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 54.3428,
					beat = 158.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 54.5143,
					beat = 159.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 54.8571,
					beat = 159.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 55.2,
					beat = 161.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 55.3714,
					beat = 161.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 55.7143,
					beat = 162.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 55.8857,
					beat = 163.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 56.2285,
					beat = 163.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 56.5714,
					beat = 165.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 56.7428,
					beat = 165.4999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 57.0857,
					beat = 166.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 57.2571,
					beat = 166.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 57.6,
					beat = 168.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 57.9428,
					beat = 168.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 58.1143,
					beat = 169.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 58.4571,
					beat = 170.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 58.6285,
					beat = 170.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 58.9714,
					beat = 172.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 59.3143,
					beat = 173.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 59.4857,
					beat = 173.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 59.8285,
					beat = 174.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 60.0,
					beat = 175.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 60.3428,
					beat = 175.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 60.6857,
					beat = 177.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 60.8571,
					beat = 177.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 61.2,
					beat = 178.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 61.3714,
					beat = 179.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 62.4,
					beat = 182.0001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 62.5714,
					beat = 182.5,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 62.7428,
					beat = 182.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 62.9143,
					beat = 183.5001,
					lane = 2,
					note = 50,
					velocity = 115
				},
				{
					time = 63.0857,
					beat = 184.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 63.4285,
					beat = 184.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 63.6,
					beat = 185.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 63.9428,
					beat = 186.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 64.1143,
					beat = 187.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 64.4571,
					beat = 188.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 64.8,
					beat = 189.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 64.9714,
					beat = 189.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 65.3143,
					beat = 190.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 65.4857,
					beat = 191.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 65.8285,
					beat = 191.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 66.1714,
					beat = 193.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 66.3428,
					beat = 193.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 66.6857,
					beat = 194.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 66.8571,
					beat = 195.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 67.2,
					beat = 196.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 67.5428,
					beat = 196.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 67.7143,
					beat = 197.5001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 68.0571,
					beat = 198.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 68.2285,
					beat = 198.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 68.5714,
					beat = 200.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 68.9143,
					beat = 201.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 69.0857,
					beat = 201.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 69.4285,
					beat = 202.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 69.6,
					beat = 203.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 69.9428,
					beat = 203.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 70.2857,
					beat = 205.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 70.4571,
					beat = 205.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 70.8,
					beat = 206.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 70.9714,
					beat = 207.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 71.3143,
					beat = 208.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 71.6571,
					beat = 209.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 71.8285,
					beat = 209.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 72.1714,
					beat = 210.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 72.3428,
					beat = 210.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 72.6857,
					beat = 212.0,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 72.8571,
					beat = 212.5,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 73.0285,
					beat = 212.9999,
					lane = 2,
					note = 50,
					velocity = 113
				},
				{
					time = 73.2,
					beat = 213.5001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 73.3714,
					beat = 214.0,
					lane = 4,
					note = 53,
					velocity = 107
				},
				{
					time = 73.5428,
					beat = 214.4999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 73.7143,
					beat = 215.0001,
					lane = 2,
					note = 50,
					velocity = 115
				},
				{
					time = 73.8857,
					beat = 215.5,
					lane = 2,
					note = 50,
					velocity = 115
				},
				{
					time = 74.0571,
					beat = 216.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 76.2857,
					beat = 222.5001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 76.4571,
					beat = 223.0,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 76.8,
					beat = 224.0001,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 77.1428,
					beat = 224.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 77.3143,
					beat = 225.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 77.6571,
					beat = 226.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 77.8285,
					beat = 226.9999,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 78.1714,
					beat = 228.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 78.5143,
					beat = 229.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 78.6857,
					beat = 229.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 79.0285,
					beat = 230.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 79.2,
					beat = 231.0001,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 79.5428,
					beat = 231.9999,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 79.8857,
					beat = 233.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 80.0571,
					beat = 233.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 80.4,
					beat = 234.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 80.5714,
					beat = 235.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 80.9143,
					beat = 236.0001,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 81.0857,
					beat = 236.5001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 81.2571,
					beat = 237.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 81.4285,
					beat = 237.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 81.6,
					beat = 238.0001,
					lane = 2,
					note = 50,
					velocity = 107
				},
				{
					time = 81.7714,
					beat = 238.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 81.9428,
					beat = 238.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 82.2857,
					beat = 240.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 82.6285,
					beat = 240.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 82.8,
					beat = 241.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 83.1428,
					beat = 242.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 83.3143,
					beat = 243.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 83.6571,
					beat = 244.0,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 84.0,
					beat = 245.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 84.1714,
					beat = 245.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 84.5143,
					beat = 246.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 84.6857,
					beat = 247.0001,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 85.0285,
					beat = 247.9999,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 85.3714,
					beat = 249.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 85.5428,
					beat = 249.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 85.8857,
					beat = 250.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 86.0571,
					beat = 251.0,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 86.4,
					beat = 252.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 86.5714,
					beat = 252.5,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 86.7428,
					beat = 252.9999,
					lane = 2,
					note = 50,
					velocity = 113
				},
				{
					time = 86.9142,
					beat = 253.4999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 87.0857,
					beat = 254.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 87.2571,
					beat = 254.5,
					lane = 2,
					note = 50,
					velocity = 113
				},
				{
					time = 87.4285,
					beat = 254.9999,
					lane = 2,
					note = 50,
					velocity = 113
				},
				{
					time = 87.6,
					beat = 255.5001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 87.7714,
					beat = 256.0,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 88.1142,
					beat = 256.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 88.2857,
					beat = 257.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 88.6285,
					beat = 258.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 88.8,
					beat = 259.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 89.1428,
					beat = 259.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 89.4857,
					beat = 261.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 89.6571,
					beat = 261.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 90.0,
					beat = 262.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 90.1714,
					beat = 263.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 90.5142,
					beat = 263.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 90.8571,
					beat = 265.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 91.0285,
					beat = 265.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 91.3714,
					beat = 266.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 91.5428,
					beat = 266.9999,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 91.8857,
					beat = 268.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 92.0571,
					beat = 268.5,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 92.2285,
					beat = 268.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 92.4,
					beat = 269.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 92.5714,
					beat = 270.0,
					lane = 2,
					note = 50,
					velocity = 107
				},
				{
					time = 92.7428,
					beat = 270.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 92.9142,
					beat = 270.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 93.2571,
					beat = 272.0,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 93.6,
					beat = 273.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 93.7714,
					beat = 273.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 94.1142,
					beat = 274.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 94.2857,
					beat = 275.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 94.6285,
					beat = 275.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 94.9714,
					beat = 277.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 95.1428,
					beat = 277.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 95.4857,
					beat = 278.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 95.6571,
					beat = 279.0,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 96.0,
					beat = 280.0001,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 96.3428,
					beat = 281.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 96.5142,
					beat = 281.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 96.8571,
					beat = 282.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 97.0285,
					beat = 282.9999,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 97.3714,
					beat = 284.0,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 97.5428,
					beat = 284.5,
					lane = 2,
					note = 50,
					velocity = 122
				},
				{
					time = 97.7142,
					beat = 284.9999,
					lane = 4,
					note = 53,
					velocity = 113
				},
				{
					time = 97.8857,
					beat = 285.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 98.0571,
					beat = 286.0,
					lane = 3,
					note = 52,
					velocity = 107
				},
				{
					time = 98.2285,
					beat = 286.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 98.4,
					beat = 287.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 98.5714,
					beat = 287.5,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 98.7428,
					beat = 288.0,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 99.0857,
					beat = 289.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 99.2571,
					beat = 289.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 99.6,
					beat = 290.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 99.7714,
					beat = 291.0,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 100.1142,
					beat = 291.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 100.4571,
					beat = 293.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 100.6285,
					beat = 293.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 100.9714,
					beat = 294.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 101.1428,
					beat = 295.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 101.4857,
					beat = 296.0001,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 101.8285,
					beat = 296.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 102.0,
					beat = 297.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 102.3428,
					beat = 298.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 102.5142,
					beat = 298.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 102.8571,
					beat = 300.0,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 103.0285,
					beat = 300.4999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 103.2,
					beat = 301.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 103.3714,
					beat = 301.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 103.5428,
					beat = 302.0,
					lane = 2,
					note = 50,
					velocity = 107
				},
				{
					time = 103.7142,
					beat = 302.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 103.8857,
					beat = 303.0001,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 104.2285,
					beat = 303.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 104.5714,
					beat = 305.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 104.7428,
					beat = 305.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 105.0857,
					beat = 306.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 105.2571,
					beat = 307.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 105.6,
					beat = 308.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 105.9428,
					beat = 309.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 106.1142,
					beat = 309.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 106.4571,
					beat = 310.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 106.6285,
					beat = 310.9999,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 106.9714,
					beat = 312.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 107.3142,
					beat = 312.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 107.4857,
					beat = 313.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 107.8285,
					beat = 314.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 108.0,
					beat = 315.0001,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 108.3428,
					beat = 316.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 108.5142,
					beat = 316.4999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 108.6857,
					beat = 317.0001,
					lane = 2,
					note = 50,
					velocity = 113
				},
				{
					time = 108.8571,
					beat = 317.5,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 109.0285,
					beat = 317.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 109.2,
					beat = 318.5001,
					lane = 2,
					note = 50,
					velocity = 113
				},
				{
					time = 109.3714,
					beat = 319.0,
					lane = 2,
					note = 50,
					velocity = 113
				},
				{
					time = 109.5428,
					beat = 319.5,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 109.7142,
					beat = 319.9999,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 110.0571,
					beat = 321.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 110.2285,
					beat = 321.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 110.5714,
					beat = 322.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 110.7428,
					beat = 323.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 111.0857,
					beat = 324.0001,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 111.4285,
					beat = 324.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 111.6,
					beat = 325.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 111.9428,
					beat = 326.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 112.1142,
					beat = 326.9999,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 112.4571,
					beat = 328.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 112.8,
					beat = 329.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 112.9714,
					beat = 329.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 113.3142,
					beat = 330.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 113.4857,
					beat = 331.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 113.8285,
					beat = 331.9999,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 114.0,
					beat = 332.5001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 114.1714,
					beat = 333.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 114.3428,
					beat = 333.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 114.5142,
					beat = 333.9999,
					lane = 2,
					note = 50,
					velocity = 107
				},
				{
					time = 114.6857,
					beat = 334.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 114.8571,
					beat = 335.0,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 115.2,
					beat = 336.0001,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 115.5428,
					beat = 337.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 115.7142,
					beat = 337.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 116.0571,
					beat = 338.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 116.2285,
					beat = 338.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 116.5714,
					beat = 340.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 116.9142,
					beat = 340.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 117.0857,
					beat = 341.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 117.4285,
					beat = 342.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 117.6,
					beat = 343.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 117.9428,
					beat = 344.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 118.2857,
					beat = 345.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 118.4571,
					beat = 345.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 118.8,
					beat = 346.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 118.9714,
					beat = 347.0001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 119.3142,
					beat = 347.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 119.4857,
					beat = 348.5001,
					lane = 2,
					note = 50,
					velocity = 122
				},
				{
					time = 119.6571,
					beat = 349.0,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 119.8285,
					beat = 349.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 119.9999,
					beat = 349.9999,
					lane = 3,
					note = 52,
					velocity = 107
				},
				{
					time = 120.1714,
					beat = 350.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 120.3428,
					beat = 351.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 120.5142,
					beat = 351.4999,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 120.6857,
					beat = 352.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 121.0285,
					beat = 352.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 121.1999,
					beat = 353.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 121.5428,
					beat = 354.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 121.7142,
					beat = 354.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 122.0571,
					beat = 356.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 122.3999,
					beat = 356.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 122.5714,
					beat = 357.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 122.9142,
					beat = 358.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 123.0857,
					beat = 359.0001,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 123.4285,
					beat = 359.9999,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 123.7714,
					beat = 361.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 123.9428,
					beat = 361.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 124.2857,
					beat = 362.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 124.4571,
					beat = 363.0,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 124.7999,
					beat = 363.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 124.9714,
					beat = 364.5001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 125.1428,
					beat = 365.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 125.3142,
					beat = 365.4999,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 125.4857,
					beat = 366.0001,
					lane = 2,
					note = 50,
					velocity = 107
				},
				{
					time = 125.6571,
					beat = 366.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 125.8285,
					beat = 366.9999,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 126.1714,
					beat = 368.0001,
					lane = 4,
					note = 53,
					velocity = 122
				},
				{
					time = 126.5142,
					beat = 368.9999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 126.6857,
					beat = 369.5001,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 127.0285,
					beat = 370.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 127.1999,
					beat = 370.9999,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 127.5428,
					beat = 372.0,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 127.8857,
					beat = 373.0001,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 128.0571,
					beat = 373.5,
					lane = 1,
					note = 48,
					velocity = 113
				},
				{
					time = 128.3999,
					beat = 374.4999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 128.5714,
					beat = 375.0001,
					lane = 1,
					note = 48,
					velocity = 115
				},
				{
					time = 128.9142,
					beat = 375.9999,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 129.2571,
					beat = 377.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 129.4285,
					beat = 377.4999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 129.5999,
					beat = 377.9999,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 129.7714,
					beat = 378.5001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 129.9428,
					beat = 379.0,
					lane = 2,
					note = 50,
					velocity = 115
				},
				{
					time = 130.1142,
					beat = 379.4999,
					lane = 2,
					note = 50,
					velocity = 115
				},
				{
					time = 130.2857,
					beat = 380.0001,
					lane = 1,
					note = 48,
					velocity = 122
				},
				{
					time = 130.6285,
					beat = 381.0,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 130.7999,
					beat = 381.4999,
					lane = 3,
					note = 52,
					velocity = 113
				},
				{
					time = 130.9714,
					beat = 382.0001,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 131.1428,
					beat = 382.5,
					lane = 1,
					note = 48,
					velocity = 107
				},
				{
					time = 131.3142,
					beat = 382.9999,
					lane = 2,
					note = 50,
					velocity = 115
				},
				{
					time = 131.4857,
					beat = 383.5001,
					lane = 3,
					note = 52,
					velocity = 115
				},
				{
					time = 131.6571,
					beat = 384.0,
					lane = 1,
					note = 48,
					velocity = 122
				}
			}
		},
		Bass = {
			Notes = {
				{
					time = 8.2286,
					beat = 24.0001,
					lane = 1,
					note = 60,
					velocity = 109
				},
				{
					time = 8.4,
					beat = 24.5,
					lane = 1,
					note = 60,
					velocity = 87
				},
				{
					time = 8.5714,
					beat = 24.9999,
					lane = 1,
					note = 60,
					velocity = 105
				},
				{
					time = 8.7429,
					beat = 25.5001,
					lane = 1,
					note = 60,
					velocity = 89
				},
				{
					time = 9.6,
					beat = 28.0,
					lane = 3,
					note = 64,
					velocity = 109
				},
				{
					time = 9.7714,
					beat = 28.4999,
					lane = 3,
					note = 64,
					velocity = 87
				},
				{
					time = 9.9429,
					beat = 29.0001,
					lane = 3,
					note = 64,
					velocity = 105
				},
				{
					time = 10.1143,
					beat = 29.5001,
					lane = 3,
					note = 64,
					velocity = 89
				},
				{
					time = 10.9714,
					beat = 31.9999,
					lane = 2,
					note = 62,
					velocity = 109
				},
				{
					time = 11.1429,
					beat = 32.5001,
					lane = 2,
					note = 62,
					velocity = 87
				},
				{
					time = 11.3143,
					beat = 33.0001,
					lane = 2,
					note = 62,
					velocity = 105
				},
				{
					time = 11.4857,
					beat = 33.5,
					lane = 2,
					note = 62,
					velocity = 89
				},
				{
					time = 13.0286,
					beat = 38.0001,
					lane = 2,
					note = 62,
					velocity = 87
				},
				{
					time = 13.2,
					beat = 38.5,
					lane = 2,
					note = 62,
					velocity = 105
				},
				{
					time = 13.3714,
					beat = 38.9999,
					lane = 2,
					note = 62,
					velocity = 89
				},
				{
					time = 13.7143,
					beat = 40.0001,
					lane = 1,
					note = 60,
					velocity = 109
				},
				{
					time = 13.8857,
					beat = 40.5,
					lane = 1,
					note = 60,
					velocity = 87
				},
				{
					time = 14.0571,
					beat = 40.9999,
					lane = 1,
					note = 60,
					velocity = 105
				},
				{
					time = 14.2286,
					beat = 41.5001,
					lane = 1,
					note = 60,
					velocity = 89
				},
				{
					time = 15.0857,
					beat = 44.0,
					lane = 3,
					note = 64,
					velocity = 109
				},
				{
					time = 15.2571,
					beat = 44.4999,
					lane = 3,
					note = 64,
					velocity = 87
				},
				{
					time = 15.4286,
					beat = 45.0001,
					lane = 3,
					note = 64,
					velocity = 105
				},
				{
					time = 15.6,
					beat = 45.5,
					lane = 3,
					note = 64,
					velocity = 89
				},
				{
					time = 16.4571,
					beat = 47.9999,
					lane = 2,
					note = 62,
					velocity = 109
				},
				{
					time = 16.6286,
					beat = 48.5001,
					lane = 2,
					note = 62,
					velocity = 87
				},
				{
					time = 16.8,
					beat = 49.0,
					lane = 2,
					note = 62,
					velocity = 105
				},
				{
					time = 16.9714,
					beat = 49.4999,
					lane = 2,
					note = 62,
					velocity = 89
				},
				{
					time = 18.5143,
					beat = 54.0001,
					lane = 2,
					note = 62,
					velocity = 87
				},
				{
					time = 18.6857,
					beat = 54.5,
					lane = 2,
					note = 62,
					velocity = 105
				},
				{
					time = 18.8571,
					beat = 54.9999,
					lane = 2,
					note = 62,
					velocity = 89
				},
				{
					time = 19.2,
					beat = 56.0,
					lane = 3,
					note = 64,
					velocity = 87
				},
				{
					time = 19.7143,
					beat = 57.5001,
					lane = 3,
					note = 64,
					velocity = 105
				},
				{
					time = 20.5714,
					beat = 59.9999,
					lane = 1,
					note = 60,
					velocity = 87
				},
				{
					time = 20.7428,
					beat = 60.4999,
					lane = 1,
					note = 60,
					velocity = 105
				},
				{
					time = 20.9143,
					beat = 61.0001,
					lane = 1,
					note = 60,
					velocity = 87
				},
				{
					time = 21.0857,
					beat = 61.5,
					lane = 1,
					note = 60,
					velocity = 105
				},
				{
					time = 21.2571,
					beat = 61.9999,
					lane = 3,
					note = 64,
					velocity = 87
				},
				{
					time = 21.4286,
					beat = 62.5001,
					lane = 3,
					note = 64,
					velocity = 105
				},
				{
					time = 21.6,
					beat = 63.0,
					lane = 3,
					note = 64,
					velocity = 87
				},
				{
					time = 21.9428,
					beat = 63.9999,
					lane = 4,
					note = 65,
					velocity = 87
				},
				{
					time = 22.4571,
					beat = 65.4999,
					lane = 4,
					note = 65,
					velocity = 105
				},
				{
					time = 23.1428,
					beat = 67.4999,
					lane = 1,
					note = 60,
					velocity = 89
				},
				{
					time = 23.3143,
					beat = 68.0001,
					lane = 3,
					note = 64,
					velocity = 87
				},
				{
					time = 23.4857,
					beat = 68.5,
					lane = 3,
					note = 64,
					velocity = 105
				},
				{
					time = 23.6571,
					beat = 68.9999,
					lane = 3,
					note = 64,
					velocity = 87
				},
				{
					time = 23.8286,
					beat = 69.5001,
					lane = 3,
					note = 64,
					velocity = 105
				},
				{
					time = 24.0,
					beat = 70.0,
					lane = 2,
					note = 62,
					velocity = 87
				},
				{
					time = 24.1714,
					beat = 70.4999,
					lane = 2,
					note = 62,
					velocity = 105
				},
				{
					time = 24.3428,
					beat = 70.9999,
					lane = 2,
					note = 62,
					velocity = 87
				},
				{
					time = 24.6857,
					beat = 72.0,
					lane = 1,
					note = 60,
					velocity = 87
				},
				{
					time = 25.2,
					beat = 73.5,
					lane = 1,
					note = 60,
					velocity = 105
				},
				{
					time = 25.8857,
					beat = 75.5,
					lane = 2,
					note = 62,
					velocity = 89
				},
				{
					time = 26.0571,
					beat = 75.9999,
					lane = 3,
					note = 64,
					velocity = 87
				},
				{
					time = 26.2286,
					beat = 76.5001,
					lane = 3,
					note = 64,
					velocity = 105
				},
				{
					time = 26.4,
					beat = 77.0,
					lane = 3,
					note = 64,
					velocity = 87
				},
				{
					time = 26.5714,
					beat = 77.4999,
					lane = 3,
					note = 64,
					velocity = 105
				},
				{
					time = 26.7428,
					beat = 77.9999,
					lane = 4,
					note = 65,
					velocity = 87
				},
				{
					time = 26.9143,
					beat = 78.5001,
					lane = 4,
					note = 65,
					velocity = 105
				},
				{
					time = 27.0857,
					beat = 79.0,
					lane = 4,
					note = 65,
					velocity = 87
				},
				{
					time = 27.4286,
					beat = 80.0001,
					lane = 2,
					note = 62,
					velocity = 87
				},
				{
					time = 27.9428,
					beat = 81.4999,
					lane = 2,
					note = 62,
					velocity = 105
				},
				{
					time = 28.6286,
					beat = 83.5001,
					lane = 2,
					note = 62,
					velocity = 89
				},
				{
					time = 28.8,
					beat = 84.0,
					lane = 3,
					note = 64,
					velocity = 87
				},
				{
					time = 29.1428,
					beat = 84.9999,
					lane = 2,
					note = 62,
					velocity = 87
				},
				{
					time = 30.1714,
					beat = 88.0,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 30.5143,
					beat = 89.0001,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 30.6857,
					beat = 89.5,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 30.9428,
					beat = 90.2499,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 31.1143,
					beat = 90.7501,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 31.2857,
					beat = 91.25,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 31.5428,
					beat = 91.9999,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 31.8857,
					beat = 93.0,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 32.0571,
					beat = 93.4999,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 32.3143,
					beat = 94.2501,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 32.4857,
					beat = 94.75,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 32.6571,
					beat = 95.2499,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 32.9143,
					beat = 96.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 33.2571,
					beat = 96.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 33.4286,
					beat = 97.5001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 33.6857,
					beat = 98.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 33.8571,
					beat = 98.7499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 34.0286,
					beat = 99.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 34.2857,
					beat = 100.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 34.4571,
					beat = 100.4999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 34.6286,
					beat = 101.0001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 34.9714,
					beat = 102.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 35.3143,
					beat = 103.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 35.6571,
					beat = 103.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 36.0,
					beat = 105.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 36.1714,
					beat = 105.5,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 36.4286,
					beat = 106.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 36.6,
					beat = 106.75,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 36.7714,
					beat = 107.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 37.0286,
					beat = 108.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 37.3714,
					beat = 109.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 37.5428,
					beat = 109.4999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 37.8,
					beat = 110.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 37.9714,
					beat = 110.75,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 38.1428,
					beat = 111.2499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 38.4,
					beat = 112.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 38.7428,
					beat = 112.9999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 38.9143,
					beat = 113.5001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 39.1714,
					beat = 114.25,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 39.3428,
					beat = 114.7499,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 39.5143,
					beat = 115.2501,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 39.7714,
					beat = 116.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 39.9428,
					beat = 116.4999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 40.1143,
					beat = 117.0001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 40.4571,
					beat = 117.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 40.8,
					beat = 119.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 41.1428,
					beat = 119.9999,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 41.4857,
					beat = 121.0,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 41.6571,
					beat = 121.4999,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 41.9143,
					beat = 122.2501,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 42.0857,
					beat = 122.75,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 42.2571,
					beat = 123.2499,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 42.5143,
					beat = 124.0001,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 42.8571,
					beat = 124.9999,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 43.0286,
					beat = 125.5001,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 43.2857,
					beat = 126.25,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 43.4571,
					beat = 126.7499,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 43.6286,
					beat = 127.2501,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 43.8857,
					beat = 128.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 44.2286,
					beat = 129.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 44.4,
					beat = 129.5001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 44.6571,
					beat = 130.2499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 44.8286,
					beat = 130.7501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 45.0,
					beat = 131.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 45.2571,
					beat = 131.9999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 45.4286,
					beat = 132.5001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 45.6,
					beat = 133.0001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 45.9428,
					beat = 133.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 46.2857,
					beat = 135.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 46.6286,
					beat = 136.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 46.9714,
					beat = 137.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 47.1428,
					beat = 137.4999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 47.4,
					beat = 138.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 47.5714,
					beat = 138.75,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 47.7428,
					beat = 139.2499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 48.0,
					beat = 140.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 48.3428,
					beat = 140.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 48.5143,
					beat = 141.5001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 48.7714,
					beat = 142.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 48.9428,
					beat = 142.7499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 49.1143,
					beat = 143.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 49.3714,
					beat = 144.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 49.7143,
					beat = 145.0001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 49.8857,
					beat = 145.5,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 50.1428,
					beat = 146.2499,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 50.3143,
					beat = 146.7501,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 50.4857,
					beat = 147.25,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 50.7428,
					beat = 147.9999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 50.9143,
					beat = 148.5001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 51.0857,
					beat = 149.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 51.4286,
					beat = 150.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 51.7714,
					beat = 151.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 52.1143,
					beat = 152.0001,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 52.4571,
					beat = 152.9999,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 52.6285,
					beat = 153.4999,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 52.8857,
					beat = 154.25,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 53.0571,
					beat = 154.7499,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 53.2285,
					beat = 155.2499,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 53.4857,
					beat = 156.0,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 53.8285,
					beat = 156.9999,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 54.0,
					beat = 157.5001,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 54.2571,
					beat = 158.2499,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 54.4285,
					beat = 158.7499,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 54.6,
					beat = 159.2501,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 54.8571,
					beat = 159.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 55.2,
					beat = 161.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 55.3714,
					beat = 161.5,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 55.6285,
					beat = 162.2499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 55.8,
					beat = 162.7501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 55.9714,
					beat = 163.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 56.2285,
					beat = 163.9999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 56.4,
					beat = 164.5001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 56.5714,
					beat = 165.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 56.9143,
					beat = 166.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 57.2571,
					beat = 166.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 57.6,
					beat = 168.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 57.9428,
					beat = 168.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 58.1143,
					beat = 169.5001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 58.3714,
					beat = 170.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 58.5428,
					beat = 170.7499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 58.7143,
					beat = 171.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 58.9714,
					beat = 172.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 59.3143,
					beat = 173.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 59.4857,
					beat = 173.5,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 59.7428,
					beat = 174.2499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 59.9143,
					beat = 174.7501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 60.0857,
					beat = 175.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 60.3428,
					beat = 175.9999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 60.6857,
					beat = 177.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 60.8571,
					beat = 177.4999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 61.1143,
					beat = 178.2501,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 61.2857,
					beat = 178.75,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 61.4571,
					beat = 179.2499,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 61.7143,
					beat = 180.0001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 61.8857,
					beat = 180.5,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 62.0571,
					beat = 181.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 62.4,
					beat = 182.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 62.7428,
					beat = 182.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 63.0857,
					beat = 184.0,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 63.4285,
					beat = 184.9999,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 63.6,
					beat = 185.5001,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 63.8571,
					beat = 186.25,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 64.0285,
					beat = 186.7499,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 64.2,
					beat = 187.2501,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 64.4571,
					beat = 188.0,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 64.8,
					beat = 189.0001,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 64.9714,
					beat = 189.5,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 65.2285,
					beat = 190.2499,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 65.4,
					beat = 190.7501,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 65.5714,
					beat = 191.25,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 65.8285,
					beat = 191.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 66.1714,
					beat = 193.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 66.3428,
					beat = 193.4999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 66.6,
					beat = 194.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 66.7714,
					beat = 194.75,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 66.9428,
					beat = 195.2499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 67.2,
					beat = 196.0001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 67.3714,
					beat = 196.5,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 67.5428,
					beat = 196.9999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 67.8857,
					beat = 198.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 68.2285,
					beat = 198.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 68.5714,
					beat = 200.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 68.9143,
					beat = 201.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 69.0857,
					beat = 201.5,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 69.3428,
					beat = 202.2499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 69.5143,
					beat = 202.7501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 69.6857,
					beat = 203.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 69.9428,
					beat = 203.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 70.2857,
					beat = 205.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 70.4571,
					beat = 205.5,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 70.7143,
					beat = 206.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 70.8857,
					beat = 206.75,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 71.0571,
					beat = 207.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 71.3143,
					beat = 208.0001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 71.6571,
					beat = 209.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 71.8285,
					beat = 209.4999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 72.0857,
					beat = 210.25,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 72.2571,
					beat = 210.75,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 72.4285,
					beat = 211.2499,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 72.6857,
					beat = 212.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 72.8571,
					beat = 212.5,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 73.0285,
					beat = 212.9999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 73.3714,
					beat = 214.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 73.7143,
					beat = 215.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 76.8,
					beat = 224.0001,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 77.1428,
					beat = 224.9999,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 77.3143,
					beat = 225.5001,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 77.5714,
					beat = 226.25,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 77.7428,
					beat = 226.7499,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 77.9143,
					beat = 227.2501,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 78.1714,
					beat = 228.0,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 78.5143,
					beat = 229.0001,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 78.6857,
					beat = 229.5001,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 78.9428,
					beat = 230.2499,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 79.1143,
					beat = 230.7501,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 79.2857,
					beat = 231.2501,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 79.5428,
					beat = 231.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 79.8857,
					beat = 233.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 80.0571,
					beat = 233.5,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 80.3143,
					beat = 234.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 80.4857,
					beat = 234.7501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 80.6571,
					beat = 235.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 80.9143,
					beat = 236.0001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 81.0857,
					beat = 236.5001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 81.2571,
					beat = 237.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 81.6,
					beat = 238.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 81.9428,
					beat = 238.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 82.2857,
					beat = 240.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 82.6285,
					beat = 240.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 82.8,
					beat = 241.5001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 83.0571,
					beat = 242.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 83.2285,
					beat = 242.7499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 83.4,
					beat = 243.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 83.6571,
					beat = 244.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 84.0,
					beat = 245.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 84.1714,
					beat = 245.5,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 84.4285,
					beat = 246.2499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 84.6,
					beat = 246.7501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 84.7714,
					beat = 247.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 85.0285,
					beat = 247.9999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 85.3714,
					beat = 249.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 85.5428,
					beat = 249.4999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 85.8,
					beat = 250.2501,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 85.9714,
					beat = 250.75,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 86.1428,
					beat = 251.2499,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 86.4,
					beat = 252.0001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 86.5714,
					beat = 252.5,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 86.7428,
					beat = 252.9999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 87.0857,
					beat = 254.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 87.4285,
					beat = 254.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 87.7714,
					beat = 256.0,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 88.1142,
					beat = 256.9999,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 88.2857,
					beat = 257.5001,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 88.5428,
					beat = 258.2499,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 88.7142,
					beat = 258.7499,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 88.8857,
					beat = 259.2501,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 89.1428,
					beat = 259.9999,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 89.4857,
					beat = 261.0001,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 89.6571,
					beat = 261.5,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 89.9142,
					beat = 262.2499,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 90.0857,
					beat = 262.7501,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 90.2571,
					beat = 263.25,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 90.5142,
					beat = 263.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 90.8571,
					beat = 265.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 91.0285,
					beat = 265.4999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 91.2857,
					beat = 266.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 91.4571,
					beat = 266.75,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 91.6285,
					beat = 267.2499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 91.8857,
					beat = 268.0001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 92.0571,
					beat = 268.5,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 92.2285,
					beat = 268.9999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 92.5714,
					beat = 270.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 92.9142,
					beat = 270.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 93.2571,
					beat = 272.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 93.6,
					beat = 273.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 93.7714,
					beat = 273.5,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 94.0285,
					beat = 274.2499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 94.2,
					beat = 274.7501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 94.3714,
					beat = 275.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 94.6285,
					beat = 275.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 94.9714,
					beat = 277.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 95.1428,
					beat = 277.4999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 95.4,
					beat = 278.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 95.5714,
					beat = 278.75,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 95.7428,
					beat = 279.2499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 96.0,
					beat = 280.0001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 96.3428,
					beat = 281.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 96.5142,
					beat = 281.4999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 96.7714,
					beat = 282.25,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 96.9428,
					beat = 282.75,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 97.1142,
					beat = 283.2499,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 97.3714,
					beat = 284.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 97.5428,
					beat = 284.5,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 97.7142,
					beat = 284.9999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 98.0571,
					beat = 286.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 98.4,
					beat = 287.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 98.7428,
					beat = 288.0,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 99.0857,
					beat = 289.0001,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 99.2571,
					beat = 289.5,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 99.5142,
					beat = 290.2499,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 99.6857,
					beat = 290.7501,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 99.8571,
					beat = 291.25,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 100.1142,
					beat = 291.9999,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 100.4571,
					beat = 293.0,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 100.6285,
					beat = 293.4999,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 100.8857,
					beat = 294.2501,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 101.0571,
					beat = 294.75,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 101.2285,
					beat = 295.2499,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 101.4857,
					beat = 296.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 101.8285,
					beat = 296.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 102.0,
					beat = 297.5001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 102.2571,
					beat = 298.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 102.4285,
					beat = 298.7499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 102.6,
					beat = 299.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 102.8571,
					beat = 300.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 103.0285,
					beat = 300.4999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 103.2,
					beat = 301.0001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 103.5428,
					beat = 302.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 103.8857,
					beat = 303.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 104.2285,
					beat = 303.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 104.5714,
					beat = 305.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 104.7428,
					beat = 305.5,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 105.0,
					beat = 306.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 105.1714,
					beat = 306.75,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 105.3428,
					beat = 307.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 105.6,
					beat = 308.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 105.9428,
					beat = 309.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 106.1142,
					beat = 309.4999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 106.3714,
					beat = 310.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 106.5428,
					beat = 310.75,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 106.7142,
					beat = 311.2499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 106.9714,
					beat = 312.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 107.3142,
					beat = 312.9999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 107.4857,
					beat = 313.5001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 107.7428,
					beat = 314.25,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 107.9142,
					beat = 314.7499,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 108.0857,
					beat = 315.2501,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 108.3428,
					beat = 316.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 108.5142,
					beat = 316.4999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 108.6857,
					beat = 317.0001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 109.0285,
					beat = 317.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 109.3714,
					beat = 319.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 109.7142,
					beat = 319.9999,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 110.0571,
					beat = 321.0,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 110.2285,
					beat = 321.4999,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 110.4857,
					beat = 322.2501,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 110.6571,
					beat = 322.75,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 110.8285,
					beat = 323.2499,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 111.0857,
					beat = 324.0001,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 111.4285,
					beat = 324.9999,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 111.6,
					beat = 325.5001,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 111.8571,
					beat = 326.25,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 112.0285,
					beat = 326.7499,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 112.2,
					beat = 327.2501,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 112.4571,
					beat = 328.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 112.8,
					beat = 329.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 112.9714,
					beat = 329.5001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 113.2285,
					beat = 330.2499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 113.4,
					beat = 330.7501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 113.5714,
					beat = 331.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 113.8285,
					beat = 331.9999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 114.0,
					beat = 332.5001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 114.1714,
					beat = 333.0001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 114.5142,
					beat = 333.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 114.8571,
					beat = 335.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 115.2,
					beat = 336.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 115.5428,
					beat = 337.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 115.7142,
					beat = 337.4999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 115.9714,
					beat = 338.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 116.1428,
					beat = 338.75,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 116.3142,
					beat = 339.2499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 116.5714,
					beat = 340.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 116.9142,
					beat = 340.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 117.0857,
					beat = 341.5001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 117.3428,
					beat = 342.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 117.5142,
					beat = 342.7499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 117.6857,
					beat = 343.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 117.9428,
					beat = 344.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 118.2857,
					beat = 345.0001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 118.4571,
					beat = 345.5,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 118.7142,
					beat = 346.2499,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 118.8857,
					beat = 346.7501,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 119.0571,
					beat = 347.25,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 119.3142,
					beat = 347.9999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 119.4857,
					beat = 348.5001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 119.6571,
					beat = 349.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 119.9999,
					beat = 349.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 120.3428,
					beat = 351.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 120.6857,
					beat = 352.0001,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 121.0285,
					beat = 352.9999,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 121.1999,
					beat = 353.4999,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 121.4571,
					beat = 354.25,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 121.6285,
					beat = 354.7499,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 121.7999,
					beat = 355.2499,
					lane = 2,
					note = 62,
					velocity = 107
				},
				{
					time = 122.0571,
					beat = 356.0,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 122.3999,
					beat = 356.9999,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 122.5714,
					beat = 357.5001,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 122.8285,
					beat = 358.2499,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 122.9999,
					beat = 358.7499,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 123.1714,
					beat = 359.2501,
					lane = 1,
					note = 60,
					velocity = 107
				},
				{
					time = 123.4285,
					beat = 359.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 123.7714,
					beat = 361.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 123.9428,
					beat = 361.5,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 124.1999,
					beat = 362.2499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 124.3714,
					beat = 362.7501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 124.5428,
					beat = 363.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 124.7999,
					beat = 363.9999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 124.9714,
					beat = 364.5001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 125.1428,
					beat = 365.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 125.4857,
					beat = 366.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 125.8285,
					beat = 366.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 126.1714,
					beat = 368.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 126.5142,
					beat = 368.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 126.6857,
					beat = 369.5001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 126.9428,
					beat = 370.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 127.1142,
					beat = 370.7499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 127.2857,
					beat = 371.2501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 127.5428,
					beat = 372.0,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 127.8857,
					beat = 373.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 128.0571,
					beat = 373.5,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 128.3142,
					beat = 374.2499,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 128.4857,
					beat = 374.7501,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 128.6571,
					beat = 375.25,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 128.9142,
					beat = 375.9999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 129.2571,
					beat = 377.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 129.4285,
					beat = 377.4999,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 129.6857,
					beat = 378.2501,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 129.8571,
					beat = 378.75,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 130.0285,
					beat = 379.2499,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 130.2857,
					beat = 380.0001,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 130.4571,
					beat = 380.5,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 130.6285,
					beat = 381.0,
					lane = 3,
					note = 64,
					velocity = 83
				},
				{
					time = 130.9714,
					beat = 382.0001,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 131.3142,
					beat = 382.9999,
					lane = 4,
					note = 65,
					velocity = 83
				},
				{
					time = 131.6571,
					beat = 384.0,
					lane = 2,
					note = 62,
					velocity = 107
				}
			}
		},
		Guitar = {
			Notes = {
				{
					time = 8.2286,
					beat = 24.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 8.4,
					beat = 24.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 8.5714,
					beat = 24.9999,
					lane = 2,
					note = 74,
					velocity = 83
				},
				{
					time = 8.7429,
					beat = 25.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 9.6,
					beat = 28.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 9.7714,
					beat = 28.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 9.9429,
					beat = 29.0001,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 10.1143,
					beat = 29.5001,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 10.9714,
					beat = 31.9999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 11.1429,
					beat = 32.5001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 11.3143,
					beat = 33.0001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 11.4857,
					beat = 33.5,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 13.0286,
					beat = 38.0001,
					lane = 2,
					note = 74,
					velocity = 83
				},
				{
					time = 13.2,
					beat = 38.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 13.3714,
					beat = 38.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 13.7143,
					beat = 40.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 13.8857,
					beat = 40.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 14.0571,
					beat = 40.9999,
					lane = 2,
					note = 74,
					velocity = 83
				},
				{
					time = 14.2286,
					beat = 41.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 15.0857,
					beat = 44.0,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 15.2571,
					beat = 44.4999,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 15.4286,
					beat = 45.0001,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 15.6,
					beat = 45.5,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 16.4571,
					beat = 47.9999,
					lane = 2,
					note = 74,
					velocity = 107
				},
				{
					time = 16.6286,
					beat = 48.5001,
					lane = 2,
					note = 74,
					velocity = 107
				},
				{
					time = 16.8,
					beat = 49.0,
					lane = 2,
					note = 74,
					velocity = 107
				},
				{
					time = 16.9714,
					beat = 49.4999,
					lane = 2,
					note = 74,
					velocity = 107
				},
				{
					time = 18.5143,
					beat = 54.0001,
					lane = 2,
					note = 74,
					velocity = 83
				},
				{
					time = 18.6857,
					beat = 54.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 18.8571,
					beat = 54.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 19.2,
					beat = 56.0,
					lane = 2,
					note = 74,
					velocity = 83
				},
				{
					time = 19.3714,
					beat = 56.4999,
					lane = 2,
					note = 74,
					velocity = 83
				},
				{
					time = 19.5428,
					beat = 56.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 19.7143,
					beat = 57.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 20.5714,
					beat = 59.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 20.7428,
					beat = 60.4999,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 20.9143,
					beat = 61.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 21.0857,
					beat = 61.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 21.9428,
					beat = 63.9999,
					lane = 2,
					note = 74,
					velocity = 107
				},
				{
					time = 22.1143,
					beat = 64.5001,
					lane = 2,
					note = 74,
					velocity = 107
				},
				{
					time = 22.2857,
					beat = 65.0,
					lane = 2,
					note = 74,
					velocity = 107
				},
				{
					time = 22.4571,
					beat = 65.4999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 24.0,
					beat = 70.0,
					lane = 2,
					note = 74,
					velocity = 83
				},
				{
					time = 24.1714,
					beat = 70.4999,
					lane = 2,
					note = 74,
					velocity = 83
				},
				{
					time = 24.3428,
					beat = 70.9999,
					lane = 2,
					note = 74,
					velocity = 83
				},
				{
					time = 24.6857,
					beat = 72.0,
					lane = 2,
					note = 74,
					velocity = 83
				},
				{
					time = 24.8571,
					beat = 72.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 25.0286,
					beat = 73.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 25.2,
					beat = 73.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 26.0571,
					beat = 75.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 26.2286,
					beat = 76.5001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 26.4,
					beat = 77.0,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 26.5714,
					beat = 77.4999,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 27.4286,
					beat = 80.0001,
					lane = 2,
					note = 74,
					velocity = 107
				},
				{
					time = 27.6,
					beat = 80.5,
					lane = 2,
					note = 74,
					velocity = 107
				},
				{
					time = 27.7714,
					beat = 81.0,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 27.9428,
					beat = 81.4999,
					lane = 2,
					note = 74,
					velocity = 107
				},
				{
					time = 30.1714,
					beat = 88.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 30.5143,
					beat = 89.0001,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 30.6857,
					beat = 89.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 30.9428,
					beat = 90.2499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 31.1143,
					beat = 90.7501,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 31.2857,
					beat = 91.25,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 31.5428,
					beat = 91.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 31.8857,
					beat = 93.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 32.0571,
					beat = 93.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 32.3143,
					beat = 94.2501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 32.4857,
					beat = 94.75,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 32.6571,
					beat = 95.2499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 32.9143,
					beat = 96.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 33.2571,
					beat = 96.9999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 33.4286,
					beat = 97.5001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 33.6857,
					beat = 98.25,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 33.8571,
					beat = 98.7499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 34.0286,
					beat = 99.2501,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 34.2857,
					beat = 100.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 34.4571,
					beat = 100.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 34.6286,
					beat = 101.0001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 34.9714,
					beat = 102.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 35.3143,
					beat = 103.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 35.6571,
					beat = 103.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 36.0,
					beat = 105.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 36.1714,
					beat = 105.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 36.4286,
					beat = 106.2501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 36.6,
					beat = 106.75,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 36.7714,
					beat = 107.25,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 37.0286,
					beat = 108.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 37.3714,
					beat = 109.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 37.5428,
					beat = 109.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 37.8,
					beat = 110.25,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 37.9714,
					beat = 110.75,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 38.1428,
					beat = 111.2499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 38.4,
					beat = 112.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 38.7428,
					beat = 112.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 38.9143,
					beat = 113.5001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 39.1714,
					beat = 114.25,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 39.3428,
					beat = 114.7499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 39.5143,
					beat = 115.2501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 39.7714,
					beat = 116.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 39.9428,
					beat = 116.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 40.1143,
					beat = 117.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 40.4571,
					beat = 117.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 40.8,
					beat = 119.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 41.1428,
					beat = 119.9999,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 41.4857,
					beat = 121.0,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 41.6571,
					beat = 121.4999,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 41.9143,
					beat = 122.2501,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 42.0857,
					beat = 122.75,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 42.2571,
					beat = 123.2499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 42.5143,
					beat = 124.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 42.8571,
					beat = 124.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 43.0286,
					beat = 125.5001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 43.2857,
					beat = 126.25,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 43.4571,
					beat = 126.7499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 43.6286,
					beat = 127.2501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 43.8857,
					beat = 128.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 44.2286,
					beat = 129.0001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 44.4,
					beat = 129.5001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 44.6571,
					beat = 130.2499,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 44.8286,
					beat = 130.7501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 45.0,
					beat = 131.2501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 45.2571,
					beat = 131.9999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 45.4286,
					beat = 132.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 45.6,
					beat = 133.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 45.9428,
					beat = 133.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 46.2857,
					beat = 135.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 46.6286,
					beat = 136.0001,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 46.9714,
					beat = 137.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 47.1428,
					beat = 137.4999,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 47.4,
					beat = 138.2501,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 47.5714,
					beat = 138.75,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 47.7428,
					beat = 139.2499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 48.0,
					beat = 140.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 48.3428,
					beat = 140.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 48.5143,
					beat = 141.5001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 48.7714,
					beat = 142.25,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 48.9428,
					beat = 142.7499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 49.1143,
					beat = 143.2501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 49.3714,
					beat = 144.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 49.7143,
					beat = 145.0001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 49.8857,
					beat = 145.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 50.1428,
					beat = 146.2499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 50.3143,
					beat = 146.7501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 50.4857,
					beat = 147.25,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 50.7428,
					beat = 147.9999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 50.9143,
					beat = 148.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 51.0857,
					beat = 149.0,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 51.4286,
					beat = 150.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 51.7714,
					beat = 151.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 52.1143,
					beat = 152.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 52.6285,
					beat = 153.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 53.3143,
					beat = 155.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 53.4857,
					beat = 156.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 53.6571,
					beat = 156.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 54.0,
					beat = 157.5001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 54.1714,
					beat = 158.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 54.3428,
					beat = 158.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 54.5143,
					beat = 159.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 54.8571,
					beat = 159.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 55.3714,
					beat = 161.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 56.0571,
					beat = 163.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 56.4,
					beat = 164.5001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 56.9143,
					beat = 166.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 57.0857,
					beat = 166.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 57.2571,
					beat = 166.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 57.6,
					beat = 168.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 58.1143,
					beat = 169.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 58.8,
					beat = 171.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 58.9714,
					beat = 172.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 59.1428,
					beat = 172.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 59.4857,
					beat = 173.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 59.6571,
					beat = 173.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 59.8285,
					beat = 174.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 60.0,
					beat = 175.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 60.3428,
					beat = 175.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 60.8571,
					beat = 177.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 61.5428,
					beat = 179.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 61.8857,
					beat = 180.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 62.4,
					beat = 182.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 62.5714,
					beat = 182.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 62.7428,
					beat = 182.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 63.0857,
					beat = 184.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 63.6,
					beat = 185.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 64.2857,
					beat = 187.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 64.4571,
					beat = 188.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 64.6285,
					beat = 188.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 64.9714,
					beat = 189.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 65.1428,
					beat = 189.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 65.3143,
					beat = 190.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 65.4857,
					beat = 191.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 65.8285,
					beat = 191.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 66.3428,
					beat = 193.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 67.0285,
					beat = 195.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 67.3714,
					beat = 196.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 67.8857,
					beat = 198.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 68.0571,
					beat = 198.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 68.2285,
					beat = 198.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 68.5714,
					beat = 200.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 69.0857,
					beat = 201.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 69.7714,
					beat = 203.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 69.9428,
					beat = 203.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 70.1143,
					beat = 204.5001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 70.4571,
					beat = 205.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 70.6285,
					beat = 205.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 70.8,
					beat = 206.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 70.9714,
					beat = 207.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 71.3143,
					beat = 208.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 71.8285,
					beat = 209.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 72.5143,
					beat = 211.5001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 72.8571,
					beat = 212.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 73.3714,
					beat = 214.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 73.5428,
					beat = 214.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 73.7143,
					beat = 215.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 76.8,
					beat = 224.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 77.1428,
					beat = 224.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 77.3143,
					beat = 225.5001,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 77.5714,
					beat = 226.25,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 77.7428,
					beat = 226.7499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 77.9143,
					beat = 227.2501,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 78.1714,
					beat = 228.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 78.5143,
					beat = 229.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 78.6857,
					beat = 229.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 78.9428,
					beat = 230.2499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 79.1143,
					beat = 230.7501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 79.2857,
					beat = 231.2501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 79.5428,
					beat = 231.9999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 79.8857,
					beat = 233.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 80.0571,
					beat = 233.5,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 80.3143,
					beat = 234.2501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 80.4857,
					beat = 234.7501,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 80.6571,
					beat = 235.25,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 80.9143,
					beat = 236.0001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 81.0857,
					beat = 236.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 81.2571,
					beat = 237.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 81.6,
					beat = 238.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 81.9428,
					beat = 238.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 82.2857,
					beat = 240.0001,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 82.6285,
					beat = 240.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 82.8,
					beat = 241.5001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 83.0571,
					beat = 242.25,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 83.2285,
					beat = 242.7499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 83.4,
					beat = 243.2501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 83.6571,
					beat = 244.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 84.0,
					beat = 245.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 84.1714,
					beat = 245.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 84.4285,
					beat = 246.2499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 84.6,
					beat = 246.7501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 84.7714,
					beat = 247.25,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 85.0285,
					beat = 247.9999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 85.3714,
					beat = 249.0,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 85.5428,
					beat = 249.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 85.8,
					beat = 250.2501,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 85.9714,
					beat = 250.75,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 86.1428,
					beat = 251.2499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 86.4,
					beat = 252.0001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 86.5714,
					beat = 252.5,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 86.7428,
					beat = 252.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 87.0857,
					beat = 254.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 87.4285,
					beat = 254.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 87.7714,
					beat = 256.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 88.1142,
					beat = 256.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 88.2857,
					beat = 257.5001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 88.5428,
					beat = 258.2499,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 88.7142,
					beat = 258.7499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 88.8857,
					beat = 259.2501,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 89.1428,
					beat = 259.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 89.4857,
					beat = 261.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 89.6571,
					beat = 261.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 89.9142,
					beat = 262.2499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 90.0857,
					beat = 262.7501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 90.2571,
					beat = 263.25,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 90.5142,
					beat = 263.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 90.8571,
					beat = 265.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 91.0285,
					beat = 265.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 91.2857,
					beat = 266.2501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 91.4571,
					beat = 266.75,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 91.6285,
					beat = 267.2499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 91.8857,
					beat = 268.0001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 92.0571,
					beat = 268.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 92.2285,
					beat = 268.9999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 92.5714,
					beat = 270.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 92.9142,
					beat = 270.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 93.2571,
					beat = 272.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 93.6,
					beat = 273.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 93.7714,
					beat = 273.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 94.0285,
					beat = 274.2499,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 94.2,
					beat = 274.7501,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 94.3714,
					beat = 275.25,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 94.6285,
					beat = 275.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 94.9714,
					beat = 277.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 95.1428,
					beat = 277.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 95.4,
					beat = 278.2501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 95.5714,
					beat = 278.75,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 95.7428,
					beat = 279.2499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 96.0,
					beat = 280.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 96.3428,
					beat = 281.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 96.5142,
					beat = 281.4999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 96.7714,
					beat = 282.25,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 96.9428,
					beat = 282.75,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 97.1142,
					beat = 283.2499,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 97.3714,
					beat = 284.0,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 97.5428,
					beat = 284.5,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 97.7142,
					beat = 284.9999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 98.0571,
					beat = 286.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 98.4,
					beat = 287.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 98.7428,
					beat = 288.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 99.0857,
					beat = 289.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 99.2571,
					beat = 289.5,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 99.5142,
					beat = 290.2499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 99.6857,
					beat = 290.7501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 99.8571,
					beat = 291.25,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 100.1142,
					beat = 291.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 100.4571,
					beat = 293.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 100.6285,
					beat = 293.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 100.8857,
					beat = 294.2501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 101.0571,
					beat = 294.75,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 101.2285,
					beat = 295.2499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 101.4857,
					beat = 296.0001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 101.8285,
					beat = 296.9999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 102.0,
					beat = 297.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 102.2571,
					beat = 298.25,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 102.4285,
					beat = 298.7499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 102.6,
					beat = 299.2501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 102.8571,
					beat = 300.0,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 103.0285,
					beat = 300.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 103.2,
					beat = 301.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 103.5428,
					beat = 302.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 103.8857,
					beat = 303.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 104.2285,
					beat = 303.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 104.5714,
					beat = 305.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 104.7428,
					beat = 305.5,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 105.0,
					beat = 306.2501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 105.1714,
					beat = 306.75,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 105.3428,
					beat = 307.25,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 105.6,
					beat = 308.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 105.9428,
					beat = 309.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 106.1142,
					beat = 309.4999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 106.3714,
					beat = 310.25,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 106.5428,
					beat = 310.75,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 106.7142,
					beat = 311.2499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 106.9714,
					beat = 312.0,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 107.3142,
					beat = 312.9999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 107.4857,
					beat = 313.5001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 107.7428,
					beat = 314.25,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 107.9142,
					beat = 314.7499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 108.0857,
					beat = 315.2501,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 108.3428,
					beat = 316.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 108.5142,
					beat = 316.4999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 108.6857,
					beat = 317.0001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 109.0285,
					beat = 317.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 109.3714,
					beat = 319.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 109.7142,
					beat = 319.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 110.0571,
					beat = 321.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 110.2285,
					beat = 321.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 110.4857,
					beat = 322.2501,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 110.6571,
					beat = 322.75,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 110.8285,
					beat = 323.2499,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 111.0857,
					beat = 324.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 111.4285,
					beat = 324.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 111.6,
					beat = 325.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 111.8571,
					beat = 326.25,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 112.0285,
					beat = 326.7499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 112.2,
					beat = 327.2501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 112.4571,
					beat = 328.0,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 112.8,
					beat = 329.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 112.9714,
					beat = 329.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 113.2285,
					beat = 330.2499,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 113.4,
					beat = 330.7501,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 113.5714,
					beat = 331.2501,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 113.8285,
					beat = 331.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 114.0,
					beat = 332.5001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 114.1714,
					beat = 333.0001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 114.5142,
					beat = 333.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 114.8571,
					beat = 335.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 115.2,
					beat = 336.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 115.5428,
					beat = 337.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 115.7142,
					beat = 337.4999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 115.9714,
					beat = 338.2501,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 116.1428,
					beat = 338.75,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 116.3142,
					beat = 339.2499,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 116.5714,
					beat = 340.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 116.9142,
					beat = 340.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 117.0857,
					beat = 341.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 117.3428,
					beat = 342.25,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 117.5142,
					beat = 342.7499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 117.6857,
					beat = 343.2501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 117.9428,
					beat = 344.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 118.2857,
					beat = 345.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 118.4571,
					beat = 345.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 118.7142,
					beat = 346.2499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 118.8857,
					beat = 346.7501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 119.0571,
					beat = 347.25,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 119.3142,
					beat = 347.9999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 119.4857,
					beat = 348.5001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 119.6571,
					beat = 349.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 119.9999,
					beat = 349.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 120.3428,
					beat = 351.0,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 120.6857,
					beat = 352.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 121.0285,
					beat = 352.9999,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 121.1999,
					beat = 353.4999,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 121.4571,
					beat = 354.25,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 121.6285,
					beat = 354.7499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 121.7999,
					beat = 355.2499,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 122.0571,
					beat = 356.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 122.3999,
					beat = 356.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 122.5714,
					beat = 357.5001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 122.8285,
					beat = 358.2499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 122.9999,
					beat = 358.7499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 123.1714,
					beat = 359.2501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 123.4285,
					beat = 359.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 123.7714,
					beat = 361.0001,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 123.9428,
					beat = 361.5,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 124.1999,
					beat = 362.2499,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 124.3714,
					beat = 362.7501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 124.5428,
					beat = 363.25,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 124.7999,
					beat = 363.9999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 124.9714,
					beat = 364.5001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 125.1428,
					beat = 365.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 125.4857,
					beat = 366.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 125.8285,
					beat = 366.9999,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 126.1714,
					beat = 368.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 126.5142,
					beat = 368.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 126.6857,
					beat = 369.5001,
					lane = 3,
					note = 76,
					velocity = 107
				},
				{
					time = 126.9428,
					beat = 370.25,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 127.1142,
					beat = 370.7499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 127.2857,
					beat = 371.2501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 127.5428,
					beat = 372.0,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 127.8857,
					beat = 373.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 128.0571,
					beat = 373.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 128.3142,
					beat = 374.2499,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 128.4857,
					beat = 374.7501,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 128.6571,
					beat = 375.25,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 128.9142,
					beat = 375.9999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 129.2571,
					beat = 377.0,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 129.4285,
					beat = 377.4999,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 129.6857,
					beat = 378.2501,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 129.8571,
					beat = 378.75,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 130.0285,
					beat = 379.2499,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 130.2857,
					beat = 380.0001,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 130.4571,
					beat = 380.5,
					lane = 1,
					note = 72,
					velocity = 107
				},
				{
					time = 130.6285,
					beat = 381.0,
					lane = 3,
					note = 76,
					velocity = 83
				},
				{
					time = 130.9714,
					beat = 382.0001,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 131.3142,
					beat = 382.9999,
					lane = 4,
					note = 77,
					velocity = 83
				},
				{
					time = 131.6571,
					beat = 384.0,
					lane = 3,
					note = 76,
					velocity = 107
				}
			}
		},
		Keyboard = {
			Notes = {
				{
					time = 2.7429,
					beat = 8.0001,
					lane = 4,
					note = 89,
					velocity = 117
				},
				{
					time = 4.1143,
					beat = 12.0,
					lane = 2,
					note = 86,
					velocity = 117
				},
				{
					time = 5.4857,
					beat = 16.0,
					lane = 3,
					note = 88,
					velocity = 117
				},
				{
					time = 8.2286,
					beat = 24.0001,
					lane = 2,
					note = 86,
					velocity = 117
				},
				{
					time = 9.6,
					beat = 28.0,
					lane = 1,
					note = 84,
					velocity = 117
				},
				{
					time = 10.9714,
					beat = 31.9999,
					lane = 4,
					note = 89,
					velocity = 117
				},
				{
					time = 13.7143,
					beat = 40.0001,
					lane = 2,
					note = 86,
					velocity = 117
				},
				{
					time = 15.0857,
					beat = 44.0,
					lane = 1,
					note = 84,
					velocity = 117
				},
				{
					time = 16.4571,
					beat = 47.9999,
					lane = 4,
					note = 89,
					velocity = 117
				},
				{
					time = 19.2,
					beat = 56.0,
					lane = 3,
					note = 88,
					velocity = 87
				},
				{
					time = 19.7143,
					beat = 57.5001,
					lane = 3,
					note = 88,
					velocity = 105
				},
				{
					time = 20.5714,
					beat = 59.9999,
					lane = 1,
					note = 84,
					velocity = 87
				},
				{
					time = 20.7428,
					beat = 60.4999,
					lane = 1,
					note = 84,
					velocity = 105
				},
				{
					time = 20.9143,
					beat = 61.0001,
					lane = 1,
					note = 84,
					velocity = 87
				},
				{
					time = 21.0857,
					beat = 61.5,
					lane = 1,
					note = 84,
					velocity = 105
				},
				{
					time = 21.2571,
					beat = 61.9999,
					lane = 3,
					note = 88,
					velocity = 87
				},
				{
					time = 21.4286,
					beat = 62.5001,
					lane = 3,
					note = 88,
					velocity = 105
				},
				{
					time = 21.6,
					beat = 63.0,
					lane = 3,
					note = 88,
					velocity = 87
				},
				{
					time = 21.9428,
					beat = 63.9999,
					lane = 4,
					note = 89,
					velocity = 87
				},
				{
					time = 22.4571,
					beat = 65.4999,
					lane = 4,
					note = 89,
					velocity = 105
				},
				{
					time = 23.1428,
					beat = 67.4999,
					lane = 1,
					note = 84,
					velocity = 89
				},
				{
					time = 23.3143,
					beat = 68.0001,
					lane = 3,
					note = 88,
					velocity = 87
				},
				{
					time = 23.4857,
					beat = 68.5,
					lane = 3,
					note = 88,
					velocity = 105
				},
				{
					time = 23.6571,
					beat = 68.9999,
					lane = 3,
					note = 88,
					velocity = 87
				},
				{
					time = 23.8286,
					beat = 69.5001,
					lane = 3,
					note = 88,
					velocity = 105
				},
				{
					time = 24.0,
					beat = 70.0,
					lane = 2,
					note = 86,
					velocity = 87
				},
				{
					time = 24.1714,
					beat = 70.4999,
					lane = 2,
					note = 86,
					velocity = 105
				},
				{
					time = 24.3428,
					beat = 70.9999,
					lane = 2,
					note = 86,
					velocity = 87
				},
				{
					time = 24.6857,
					beat = 72.0,
					lane = 1,
					note = 84,
					velocity = 87
				},
				{
					time = 25.2,
					beat = 73.5,
					lane = 1,
					note = 84,
					velocity = 105
				},
				{
					time = 25.8857,
					beat = 75.5,
					lane = 2,
					note = 86,
					velocity = 89
				},
				{
					time = 26.0571,
					beat = 75.9999,
					lane = 3,
					note = 88,
					velocity = 87
				},
				{
					time = 26.2286,
					beat = 76.5001,
					lane = 3,
					note = 88,
					velocity = 105
				},
				{
					time = 26.4,
					beat = 77.0,
					lane = 3,
					note = 88,
					velocity = 87
				},
				{
					time = 26.5714,
					beat = 77.4999,
					lane = 3,
					note = 88,
					velocity = 105
				},
				{
					time = 26.7428,
					beat = 77.9999,
					lane = 4,
					note = 89,
					velocity = 87
				},
				{
					time = 26.9143,
					beat = 78.5001,
					lane = 4,
					note = 89,
					velocity = 105
				},
				{
					time = 27.0857,
					beat = 79.0,
					lane = 4,
					note = 89,
					velocity = 87
				},
				{
					time = 27.4286,
					beat = 80.0001,
					lane = 2,
					note = 86,
					velocity = 87
				},
				{
					time = 27.9428,
					beat = 81.4999,
					lane = 2,
					note = 86,
					velocity = 105
				},
				{
					time = 28.6286,
					beat = 83.5001,
					lane = 2,
					note = 86,
					velocity = 89
				},
				{
					time = 28.8,
					beat = 84.0,
					lane = 3,
					note = 88,
					velocity = 87
				},
				{
					time = 29.1428,
					beat = 84.9999,
					lane = 2,
					note = 86,
					velocity = 87
				},
				{
					time = 30.1714,
					beat = 88.0,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 30.5143,
					beat = 89.0001,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 30.6857,
					beat = 89.5,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 30.9428,
					beat = 90.2499,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 31.1143,
					beat = 90.7501,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 31.2857,
					beat = 91.25,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 31.5428,
					beat = 91.9999,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 31.8857,
					beat = 93.0,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 32.0571,
					beat = 93.4999,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 32.3143,
					beat = 94.2501,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 32.4857,
					beat = 94.75,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 32.6571,
					beat = 95.2499,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 32.9143,
					beat = 96.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 33.2571,
					beat = 96.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 33.4286,
					beat = 97.5001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 33.6857,
					beat = 98.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 33.8571,
					beat = 98.7499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 34.0286,
					beat = 99.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 34.2857,
					beat = 100.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 34.4571,
					beat = 100.4999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 34.6286,
					beat = 101.0001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 34.9714,
					beat = 102.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 35.3143,
					beat = 103.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 35.6571,
					beat = 103.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 36.0,
					beat = 105.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 36.1714,
					beat = 105.5,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 36.4286,
					beat = 106.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 36.6,
					beat = 106.75,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 36.7714,
					beat = 107.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 37.0286,
					beat = 108.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 37.3714,
					beat = 109.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 37.5428,
					beat = 109.4999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 37.8,
					beat = 110.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 37.9714,
					beat = 110.75,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 38.1428,
					beat = 111.2499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 38.4,
					beat = 112.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 38.7428,
					beat = 112.9999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 38.9143,
					beat = 113.5001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 39.1714,
					beat = 114.25,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 39.3428,
					beat = 114.7499,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 39.5143,
					beat = 115.2501,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 39.7714,
					beat = 116.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 39.9428,
					beat = 116.4999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 40.1143,
					beat = 117.0001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 40.4571,
					beat = 117.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 40.8,
					beat = 119.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 41.1428,
					beat = 119.9999,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 41.4857,
					beat = 121.0,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 41.6571,
					beat = 121.4999,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 41.9143,
					beat = 122.2501,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 42.0857,
					beat = 122.75,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 42.2571,
					beat = 123.2499,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 42.5143,
					beat = 124.0001,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 42.8571,
					beat = 124.9999,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 43.0286,
					beat = 125.5001,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 43.2857,
					beat = 126.25,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 43.4571,
					beat = 126.7499,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 43.6286,
					beat = 127.2501,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 43.8857,
					beat = 128.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 44.2286,
					beat = 129.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 44.4,
					beat = 129.5001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 44.6571,
					beat = 130.2499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 44.8286,
					beat = 130.7501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 45.0,
					beat = 131.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 45.2571,
					beat = 131.9999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 45.4286,
					beat = 132.5001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 45.6,
					beat = 133.0001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 45.9428,
					beat = 133.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 46.2857,
					beat = 135.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 46.6286,
					beat = 136.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 46.9714,
					beat = 137.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 47.1428,
					beat = 137.4999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 47.4,
					beat = 138.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 47.5714,
					beat = 138.75,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 47.7428,
					beat = 139.2499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 48.0,
					beat = 140.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 48.3428,
					beat = 140.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 48.5143,
					beat = 141.5001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 48.7714,
					beat = 142.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 48.9428,
					beat = 142.7499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 49.1143,
					beat = 143.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 49.3714,
					beat = 144.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 49.7143,
					beat = 145.0001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 49.8857,
					beat = 145.5,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 50.1428,
					beat = 146.2499,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 50.3143,
					beat = 146.7501,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 50.4857,
					beat = 147.25,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 50.7428,
					beat = 147.9999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 50.9143,
					beat = 148.5001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 51.0857,
					beat = 149.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 51.4286,
					beat = 150.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 51.7714,
					beat = 151.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 52.1143,
					beat = 152.0001,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 52.4571,
					beat = 152.9999,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 52.6285,
					beat = 153.4999,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 52.8857,
					beat = 154.25,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 53.0571,
					beat = 154.7499,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 53.2285,
					beat = 155.2499,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 53.4857,
					beat = 156.0,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 53.8285,
					beat = 156.9999,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 54.0,
					beat = 157.5001,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 54.2571,
					beat = 158.2499,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 54.4285,
					beat = 158.7499,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 54.6,
					beat = 159.2501,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 54.8571,
					beat = 159.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 55.2,
					beat = 161.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 55.3714,
					beat = 161.5,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 55.6285,
					beat = 162.2499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 55.8,
					beat = 162.7501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 55.9714,
					beat = 163.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 56.2285,
					beat = 163.9999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 56.4,
					beat = 164.5001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 56.5714,
					beat = 165.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 56.9143,
					beat = 166.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 57.2571,
					beat = 166.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 57.6,
					beat = 168.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 57.9428,
					beat = 168.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 58.1143,
					beat = 169.5001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 58.3714,
					beat = 170.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 58.5428,
					beat = 170.7499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 58.7143,
					beat = 171.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 58.9714,
					beat = 172.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 59.3143,
					beat = 173.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 59.4857,
					beat = 173.5,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 59.7428,
					beat = 174.2499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 59.9143,
					beat = 174.7501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 60.0857,
					beat = 175.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 60.3428,
					beat = 175.9999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 60.6857,
					beat = 177.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 60.8571,
					beat = 177.4999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 61.1143,
					beat = 178.2501,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 61.2857,
					beat = 178.75,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 61.4571,
					beat = 179.2499,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 61.7143,
					beat = 180.0001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 61.8857,
					beat = 180.5,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 62.0571,
					beat = 181.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 62.4,
					beat = 182.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 62.7428,
					beat = 182.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 63.0857,
					beat = 184.0,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 63.4285,
					beat = 184.9999,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 63.6,
					beat = 185.5001,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 63.8571,
					beat = 186.25,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 64.0285,
					beat = 186.7499,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 64.2,
					beat = 187.2501,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 64.4571,
					beat = 188.0,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 64.8,
					beat = 189.0001,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 64.9714,
					beat = 189.5,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 65.2285,
					beat = 190.2499,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 65.4,
					beat = 190.7501,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 65.5714,
					beat = 191.25,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 65.8285,
					beat = 191.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 66.1714,
					beat = 193.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 66.3428,
					beat = 193.4999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 66.6,
					beat = 194.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 66.7714,
					beat = 194.75,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 66.9428,
					beat = 195.2499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 67.2,
					beat = 196.0001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 67.3714,
					beat = 196.5,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 67.5428,
					beat = 196.9999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 67.8857,
					beat = 198.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 68.2285,
					beat = 198.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 68.5714,
					beat = 200.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 68.9143,
					beat = 201.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 69.0857,
					beat = 201.5,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 69.3428,
					beat = 202.2499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 69.5143,
					beat = 202.7501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 69.6857,
					beat = 203.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 69.9428,
					beat = 203.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 70.2857,
					beat = 205.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 70.4571,
					beat = 205.5,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 70.7143,
					beat = 206.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 70.8857,
					beat = 206.75,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 71.0571,
					beat = 207.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 71.3143,
					beat = 208.0001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 71.6571,
					beat = 209.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 71.8285,
					beat = 209.4999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 72.0857,
					beat = 210.25,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 72.2571,
					beat = 210.75,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 72.4285,
					beat = 211.2499,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 72.6857,
					beat = 212.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 72.8571,
					beat = 212.5,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 73.0285,
					beat = 212.9999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 73.3714,
					beat = 214.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 73.7143,
					beat = 215.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 76.8,
					beat = 224.0001,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 77.1428,
					beat = 224.9999,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 77.3143,
					beat = 225.5001,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 77.5714,
					beat = 226.25,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 77.7428,
					beat = 226.7499,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 77.9143,
					beat = 227.2501,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 78.1714,
					beat = 228.0,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 78.5143,
					beat = 229.0001,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 78.6857,
					beat = 229.5001,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 78.9428,
					beat = 230.2499,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 79.1143,
					beat = 230.7501,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 79.2857,
					beat = 231.2501,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 79.5428,
					beat = 231.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 79.8857,
					beat = 233.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 80.0571,
					beat = 233.5,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 80.3143,
					beat = 234.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 80.4857,
					beat = 234.7501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 80.6571,
					beat = 235.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 80.9143,
					beat = 236.0001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 81.0857,
					beat = 236.5001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 81.2571,
					beat = 237.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 81.6,
					beat = 238.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 81.9428,
					beat = 238.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 82.2857,
					beat = 240.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 82.6285,
					beat = 240.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 82.8,
					beat = 241.5001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 83.0571,
					beat = 242.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 83.2285,
					beat = 242.7499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 83.4,
					beat = 243.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 83.6571,
					beat = 244.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 84.0,
					beat = 245.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 84.1714,
					beat = 245.5,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 84.4285,
					beat = 246.2499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 84.6,
					beat = 246.7501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 84.7714,
					beat = 247.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 85.0285,
					beat = 247.9999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 85.3714,
					beat = 249.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 85.5428,
					beat = 249.4999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 85.8,
					beat = 250.2501,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 85.9714,
					beat = 250.75,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 86.1428,
					beat = 251.2499,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 86.4,
					beat = 252.0001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 86.5714,
					beat = 252.5,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 86.7428,
					beat = 252.9999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 87.0857,
					beat = 254.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 87.4285,
					beat = 254.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 87.7714,
					beat = 256.0,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 88.1142,
					beat = 256.9999,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 88.2857,
					beat = 257.5001,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 88.5428,
					beat = 258.2499,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 88.7142,
					beat = 258.7499,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 88.8857,
					beat = 259.2501,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 89.1428,
					beat = 259.9999,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 89.4857,
					beat = 261.0001,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 89.6571,
					beat = 261.5,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 89.9142,
					beat = 262.2499,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 90.0857,
					beat = 262.7501,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 90.2571,
					beat = 263.25,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 90.5142,
					beat = 263.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 90.8571,
					beat = 265.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 91.0285,
					beat = 265.4999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 91.2857,
					beat = 266.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 91.4571,
					beat = 266.75,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 91.6285,
					beat = 267.2499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 91.8857,
					beat = 268.0001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 92.0571,
					beat = 268.5,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 92.2285,
					beat = 268.9999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 92.5714,
					beat = 270.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 92.9142,
					beat = 270.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 93.2571,
					beat = 272.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 93.6,
					beat = 273.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 93.7714,
					beat = 273.5,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 94.0285,
					beat = 274.2499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 94.2,
					beat = 274.7501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 94.3714,
					beat = 275.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 94.6285,
					beat = 275.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 94.9714,
					beat = 277.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 95.1428,
					beat = 277.4999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 95.4,
					beat = 278.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 95.5714,
					beat = 278.75,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 95.7428,
					beat = 279.2499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 96.0,
					beat = 280.0001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 96.3428,
					beat = 281.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 96.5142,
					beat = 281.4999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 96.7714,
					beat = 282.25,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 96.9428,
					beat = 282.75,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 97.1142,
					beat = 283.2499,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 97.3714,
					beat = 284.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 97.5428,
					beat = 284.5,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 97.7142,
					beat = 284.9999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 98.0571,
					beat = 286.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 98.4,
					beat = 287.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 98.7428,
					beat = 288.0,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 99.0857,
					beat = 289.0001,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 99.2571,
					beat = 289.5,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 99.5142,
					beat = 290.2499,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 99.6857,
					beat = 290.7501,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 99.8571,
					beat = 291.25,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 100.1142,
					beat = 291.9999,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 100.4571,
					beat = 293.0,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 100.6285,
					beat = 293.4999,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 100.8857,
					beat = 294.2501,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 101.0571,
					beat = 294.75,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 101.2285,
					beat = 295.2499,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 101.4857,
					beat = 296.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 101.8285,
					beat = 296.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 102.0,
					beat = 297.5001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 102.2571,
					beat = 298.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 102.4285,
					beat = 298.7499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 102.6,
					beat = 299.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 102.8571,
					beat = 300.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 103.0285,
					beat = 300.4999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 103.2,
					beat = 301.0001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 103.5428,
					beat = 302.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 103.8857,
					beat = 303.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 104.2285,
					beat = 303.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 104.5714,
					beat = 305.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 104.7428,
					beat = 305.5,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 105.0,
					beat = 306.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 105.1714,
					beat = 306.75,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 105.3428,
					beat = 307.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 105.6,
					beat = 308.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 105.9428,
					beat = 309.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 106.1142,
					beat = 309.4999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 106.3714,
					beat = 310.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 106.5428,
					beat = 310.75,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 106.7142,
					beat = 311.2499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 106.9714,
					beat = 312.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 107.3142,
					beat = 312.9999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 107.4857,
					beat = 313.5001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 107.7428,
					beat = 314.25,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 107.9142,
					beat = 314.7499,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 108.0857,
					beat = 315.2501,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 108.3428,
					beat = 316.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 108.5142,
					beat = 316.4999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 108.6857,
					beat = 317.0001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 109.0285,
					beat = 317.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 109.3714,
					beat = 319.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 109.7142,
					beat = 319.9999,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 110.0571,
					beat = 321.0,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 110.2285,
					beat = 321.4999,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 110.4857,
					beat = 322.2501,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 110.6571,
					beat = 322.75,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 110.8285,
					beat = 323.2499,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 111.0857,
					beat = 324.0001,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 111.4285,
					beat = 324.9999,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 111.6,
					beat = 325.5001,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 111.8571,
					beat = 326.25,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 112.0285,
					beat = 326.7499,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 112.2,
					beat = 327.2501,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 112.4571,
					beat = 328.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 112.8,
					beat = 329.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 112.9714,
					beat = 329.5001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 113.2285,
					beat = 330.2499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 113.4,
					beat = 330.7501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 113.5714,
					beat = 331.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 113.8285,
					beat = 331.9999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 114.0,
					beat = 332.5001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 114.1714,
					beat = 333.0001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 114.5142,
					beat = 333.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 114.8571,
					beat = 335.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 115.2,
					beat = 336.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 115.5428,
					beat = 337.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 115.7142,
					beat = 337.4999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 115.9714,
					beat = 338.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 116.1428,
					beat = 338.75,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 116.3142,
					beat = 339.2499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 116.5714,
					beat = 340.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 116.9142,
					beat = 340.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 117.0857,
					beat = 341.5001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 117.3428,
					beat = 342.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 117.5142,
					beat = 342.7499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 117.6857,
					beat = 343.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 117.9428,
					beat = 344.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 118.2857,
					beat = 345.0001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 118.4571,
					beat = 345.5,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 118.7142,
					beat = 346.2499,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 118.8857,
					beat = 346.7501,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 119.0571,
					beat = 347.25,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 119.3142,
					beat = 347.9999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 119.4857,
					beat = 348.5001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 119.6571,
					beat = 349.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 119.9999,
					beat = 349.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 120.3428,
					beat = 351.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 120.6857,
					beat = 352.0001,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 121.0285,
					beat = 352.9999,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 121.1999,
					beat = 353.4999,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 121.4571,
					beat = 354.25,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 121.6285,
					beat = 354.7499,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 121.7999,
					beat = 355.2499,
					lane = 2,
					note = 86,
					velocity = 107
				},
				{
					time = 122.0571,
					beat = 356.0,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 122.3999,
					beat = 356.9999,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 122.5714,
					beat = 357.5001,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 122.8285,
					beat = 358.2499,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 122.9999,
					beat = 358.7499,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 123.1714,
					beat = 359.2501,
					lane = 1,
					note = 84,
					velocity = 107
				},
				{
					time = 123.4285,
					beat = 359.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 123.7714,
					beat = 361.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 123.9428,
					beat = 361.5,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 124.1999,
					beat = 362.2499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 124.3714,
					beat = 362.7501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 124.5428,
					beat = 363.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 124.7999,
					beat = 363.9999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 124.9714,
					beat = 364.5001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 125.1428,
					beat = 365.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 125.4857,
					beat = 366.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 125.8285,
					beat = 366.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 126.1714,
					beat = 368.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 126.5142,
					beat = 368.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 126.6857,
					beat = 369.5001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 126.9428,
					beat = 370.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 127.1142,
					beat = 370.7499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 127.2857,
					beat = 371.2501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 127.5428,
					beat = 372.0,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 127.8857,
					beat = 373.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 128.0571,
					beat = 373.5,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 128.3142,
					beat = 374.2499,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 128.4857,
					beat = 374.7501,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 128.6571,
					beat = 375.25,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 128.9142,
					beat = 375.9999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 129.2571,
					beat = 377.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 129.4285,
					beat = 377.4999,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 129.6857,
					beat = 378.2501,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 129.8571,
					beat = 378.75,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 130.0285,
					beat = 379.2499,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 130.2857,
					beat = 380.0001,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 130.4571,
					beat = 380.5,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 130.6285,
					beat = 381.0,
					lane = 3,
					note = 88,
					velocity = 83
				},
				{
					time = 130.9714,
					beat = 382.0001,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 131.3142,
					beat = 382.9999,
					lane = 4,
					note = 89,
					velocity = 83
				},
				{
					time = 131.6571,
					beat = 384.0,
					lane = 2,
					note = 86,
					velocity = 107
				}
			}
		}
	}
}

-----------------------------------
-- 난이도 레이블
-----------------------------------
SongData.DifficultyLabels = {
	["Difficulty5"] = "Lv.5 ★★★★★",
	["Difficulty4"] = "Lv.4 ★★★★☆",
	["Difficulty3"] = "Lv.3 ★★★☆☆",
}

SongData.SelectedDifficulty = "Normal"

-----------------------------------
-- 노트 생성 함수
-----------------------------------
function SongData:GetActiveNotes(instrument)
	local diff = SongData.Difficulties[SongData.SelectedDifficulty]
				 or SongData.Difficulties["Difficulty5"]
	if not diff then return {} end
	local instData = diff[instrument]
	if not instData then return {} end
	local notes = {}
	for _, note in ipairs(instData.Notes) do
		local noteTime = note.time + SongData.Offset
		table.insert(notes, {
			lane = note.lane,
			beat = note.beat,
			time = noteTime,
			spawnTime = noteTime - SongData.ApproachTime,
			hit = false,
			spawned = false
		})
	end
	return notes
end

return SongData
