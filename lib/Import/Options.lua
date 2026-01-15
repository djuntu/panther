-- Creates an option list for a list of given blobs.
return function(keyList: { [string]: {} })
	local paths = {}
	local callables = {}

	for key, data in pairs(keyList) do
		if key ~= "$path" then
			callables[key] = data
		end
	end

	if keyList["$path"] then
		paths = keyList["$path"]
	end

	local function evaluateCallableImport(_, ...)
		local importThese = { ... }
		local exportThese = {}

		for key, importable in ipairs(importThese) do
			exportThese[key] = callables[importable]
		end

		return unpack(exportThese)
	end
	paths.here = evaluateCallableImport
	return setmetatable(paths, paths)
end
