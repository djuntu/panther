-- Import provides a more intuitive and sophisticated method for importing within libraries by sharing
-- dependencies within one blob based on a singleton initializer.
local Lib = script

local Callable = require(Lib.Callable)
local Options = require(Lib.Options)

--[[
    @interface Import
    @within Import

    @public
    @callable
]]
local import = {}
import.Paths = "$path"
import.__index = import

function import.new()
	local this = setmetatable({}, import)
	this.callable = Callable
	this.provideOptions = Options

	return this.callable(this)
end

--[[
    @method here
    @within Import
    This represents the format for Import().

    @public
    @param Requireable: ModuleScript | Folder & { ModuleScript }
    @returns {contentsOf<Requireable...>}
    @sourcef __call
]]
function import:here(requireable: ModuleScript | Folder)
	assert(
		requireable
			and typeof(requireable) == "Instance"
			and (requireable:IsA("ModuleScript") or requireable:IsA("Folder")),
		"Expected Folder or ModuleScript, got " .. typeof(requireable)
	)

	if requireable:IsA("ModuleScript") then
		return require(requireable)
	else
		local imported = {}
		for _, module in pairs(requireable:GetChildren()) do
			if module:IsA("ModuleScript") then
				imported[module.Name] = require(module)
			end
		end

		return imported
	end
end

return function()
	return import.new()
end
