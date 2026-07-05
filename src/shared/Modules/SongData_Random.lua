local SongData = {}

SongData.Title = "Random Song"
SongData.BPM = 0
SongData.Offset = 0
SongData.ApproachTime = 1.5
SongData.SoundId = ""
SongData.Artist = "Various Artists"
SongData.License = "Random Selection"
SongData.Source = "System Library"
SongData.Copyright = "A song will be selected at random from the song library when the game starts."

SongData.InstrumentRatings = {
	Drum = 1,
	Guitar = 1,
	Bass = 1,
	Keyboard = 1
}

SongData.CountdownNotes = {}

SongData.Difficulties = {
	Normal = {
		Drum = { Notes = {} },
		Bass = { Notes = {} },
		Guitar = { Notes = {} },
		Keyboard = { Notes = {} }
	}
}

function SongData:GetActiveNotes(instrument)
	return {}
end

return SongData
