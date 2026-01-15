-- Creates and points the call metamethod to the public here method within
-- a table for simplicity.
return function(t: {})
	if getmetatable(t) then
		if getmetatable(t).__call then
			return t
		end
		getmetatable(t).__call = function(self, ...)
			return self:here(...)
		end

		return t
	else
		t.__call = function(self, ...)
			return self:here(...)
		end

		return setmetatable({}, t)
	end
end
