local NoteModule = {}

function NoteModule:GetBeatTime(bpm)
	return 60 / bpm
end

function NoteModule:GetNoteTime(beatIndex, bpm)
	local beatTime = 60 / bpm
	return beatIndex * beatTime
end

return NoteModule
