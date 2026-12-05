local userInputService = game:GetService("UserInputService")
local bulletModule = require(game.ReplicatedStorage:WaitForChild("BulletModule"))

local ship = script.Parent:WaitForChild("PlayerShip")

local cooldown = 0.2
local lastBullet = 0 

userInputService.InputBegan:Connect(function(input, processed)
	if processed then 
		return 
	end
	if input.KeyCode == Enum.KeyCode.Space then
		if os.clock() - lastBullet < cooldown then
			return
		end
		
		lastBullet = os.clock()
		
		local angle = math.rad(ship.Rotation)
		
		local direction = Vector2.new(math.sin(angle), -math.cos(angle))
		
		local background = script.Parent:WaitForChild("GameBackground")

		local position = ship.AbsolutePosition + ship.AbsoluteSize * 0.5 - background.AbsolutePosition
		
		bulletModule.Create(position, direction)
	end
end)
