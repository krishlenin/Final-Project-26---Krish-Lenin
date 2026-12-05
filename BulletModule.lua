local module = {}

local bullets = {}

local bulletSpeed = 600
local bulletLife = 1

local player = game.Players.LocalPlayer
local gui = player.PlayerGui:WaitForChild("GameGui")
local scoreLabel = gui:WaitForChild("ScoreLabel")
scoreLabel.Text = 0

local asteroidContainer = gui:WaitForChild("AsteroidContainer")

function module.Create(position, direction)
	local bullet = Instance.new("ImageLabel")
	bullet.Name = "Bullet"
	bullet.Image = "rbxassetid://116967144699823"
	bullet.BackgroundTransparency = 1
	bullet.Size = UDim2.fromOffset(10, 10)
	bullet.AnchorPoint = Vector2.new(0.5, 0.5)
	
	bullet.Position = UDim2.fromOffset(position.X, position.Y)
	
	bullet.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("GameGui"):WaitForChild("GameBackground")
	
	table.insert(bullets, {
		object = bullet,
		position = position,
		direction = direction,
		age = 0
	})
end

function module.Update(DeltaTime)
	for i = #bullets, 1, -1 do
		local bullet = bullets[i]

		bullet.age += DeltaTime

		bullet.position += bullet.direction * bulletSpeed * DeltaTime

		bullet.object.Position = UDim2.fromOffset(bullet.position.X, bullet.position.Y)
		
		local hit = false
		
		for _, asteroid in ipairs(asteroidContainer:GetChildren()) do
			local bulletPosition = bullet.object.AbsolutePosition + bullet.object.AbsoluteSize / 2
			local asteroidPosition = asteroid.AbsolutePosition + asteroid.AbsoluteSize / 2
			
			local distanceX = math.abs(bulletPosition.X - asteroidPosition.X)
			local distanceY = math.abs(bulletPosition.Y - asteroidPosition.Y)
			
			local collisionX = (bullet.object.AbsoluteSize.X + asteroid.AbsoluteSize.X) / 2
			local collisionY = (bullet.object.AbsoluteSize.Y + asteroid.AbsoluteSize.Y) / 2
			
			if distanceX < collisionX and distanceY < collisionY then
				asteroid:Destroy()
				hit = true
				break
			end
		end

		if hit or bullet.age >= bulletLife then
			bullet.object:Destroy()
			table.remove(bullets, i)
			if hit then
				scoreLabel.Text += 10
			end
		end
	end
end

game:GetService("RunService").RenderStepped:Connect(function(DeltaTime)
	module.Update(DeltaTime)
end)

return module
