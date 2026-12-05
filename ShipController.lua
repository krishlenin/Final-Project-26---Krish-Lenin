local runService = game:GetService("RunService")
local userInputService = game:GetService("UserInputService")

local ship = script.Parent:WaitForChild("PlayerShip")
local shipImage = "rbxassetid://126905642876065"
local background = script.Parent:WaitForChild("GameBackground")

local screenContainer = script.Parent:WaitForChild("ScreenContainer")
local failText = screenContainer:WaitForChild("GameOverLabel")

local asteroidContainer = script.Parent:WaitForChild("AsteroidContainer")
local scoreLabel = script.Parent:WaitForChild("ScoreLabel")

local rotationSpeed = 400
local acceleration = 200
local maxSpeed = 300
local health = 100

local velocity = Vector2.zero
local position = Vector2.new(400, 300)

runService.RenderStepped:Connect(function(DeltaTime)
	ship.Image = shipImage
	local rotation = 0
	local thrust = 0
	
	if userInputService:IsKeyDown(Enum.KeyCode.A) then
		rotation = -1
	end
	
	if userInputService:IsKeyDown(Enum.KeyCode.D) then
		rotation = 1
	end
	
	if userInputService:IsKeyDown(Enum.KeyCode.W) then
		thrust = 1
	end
	
	if userInputService:IsKeyDown(Enum.KeyCode.S) then
		thrust = -1
	end
	
	ship.Rotation += rotation * rotationSpeed * DeltaTime 
	
	local angle = math.rad(ship.Rotation)
	
	local direction = Vector2.new(math.sin(angle), -math.cos(angle))
	
	velocity += direction * acceleration * thrust * DeltaTime
	
	if thrust == 0 then
		velocity *= math.pow(0.1, DeltaTime)
	end
	
	if velocity.Magnitude > maxSpeed then
		velocity = velocity.Unit * maxSpeed
	end
	
	position += velocity * DeltaTime
	
	local screenSize = background.AbsoluteSize
	
	position = Vector2.new(position.X % screenSize.X, position.Y % screenSize.Y)
	
	ship.Position = UDim2.fromOffset(position.X, position.Y)
	
	for _, asteroid in ipairs(asteroidContainer:GetChildren()) do
		local shipPosition = ship.AbsolutePosition + ship.AbsoluteSize / 2
		local asteroidPosition = asteroid.AbsolutePosition + asteroid.AbsoluteSize / 2

		local distanceX = math.abs(shipPosition.X - asteroidPosition.X)
		local distanceY = math.abs(shipPosition.Y - asteroidPosition.Y)

		local collisionX = (ship.AbsoluteSize.X + asteroid.AbsoluteSize.X) / 2
		local collisionY = (ship.AbsoluteSize.Y + asteroid.AbsoluteSize.Y) / 2

		if distanceX < collisionX and distanceY < collisionY then
			health -= 20
			asteroid:Destroy()
			
			if health <= 0 then
				ship:Destroy()
				screenContainer.Visible = true
				failText.Visible = true
				return
			end
			break
		end
	end
end)
