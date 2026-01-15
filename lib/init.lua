-- Life-cycle entity state-control management library for Roblox instances.
local Panther = script
local Import = require(Panther.Import)()

Import.Decisions = Import(Panther.Decisions)
Import.Functions = Import(Panther.Functions)
Import.Hooks = Import(Panther.Hooks)
Import.Lifecycle = Import(Panther.Lifecycle)
Import.Manifests = Import(Panther.Manifests)

export type Create = {}
export type Decide = {}

return Import.callable(Import.provideOptions({
	Create = Import(Panther.Create),
	Decide = Import(Panther.Decide),

	[Import.Paths] = {
		Decisions = Import.Decisions,
		Functions = Import.Functions,
		Hooks = Import.Hooks,
		Lifecycle = Import.Lifecycle,
		Manifests = Import.Manifests,
	},
}))
