-- Provides an entity which has no lifecycle hooks.
local Lib = require(script.Parent.Parent)
local Decide = Lib("Decide")

local NonLiving = {
	prototype = {},
}
NonLiving.__index = NonLiving.prototype
NonLiving = setmetatable({}, NonLiving)

function NonLiving._new(name: string)
	local self = setmetatable({}, NonLiving)
	self._className = name

	return self
end

export type NonLivingProps = {}

function NonLiving.prototype:_props(props: NonLivingProps)
	self._props = {}

	for propertyName, undecidedEvaluator in pairs(props) do
		self._props[propertyName] = Decide.decideBestProperties(undecidedEvaluator)
	end
end

local createNonLivingEntity = function(name: string)
	local entity = NonLiving._new(name)

	return entity
end
return createNonLivingEntity
