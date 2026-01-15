--[[```lua */src/Pet
local Create, Decide = require(path.to.panther)('Create', 'Decide')

local Pet = Create.Living('Pet')
Pet.Props({
    Animal = Decide.Types.string(),
    Age = Decide.Types.number(),
})

function Pet.new(props...)
    local self = Create(Pet, props)

    return self
end

function Pet.public:sayAnimal()
    print(string.format('I am a %s.', self.Animal))
end

return Pet
```]]
--[[[```lua */src/Pet/Dog
local Decide = require(path.to.panther)('Decide')
local Pet = require(path.to.pet)

local Dog = Pet:extends()
Dog.Props({
    Breed = Decide.Types.string(),
    Animal = 'Dog'
})

function Dog.public:sayBreed()
    print(string.format('I am a %s.', self.Breed))
end

return Dog
```]]
