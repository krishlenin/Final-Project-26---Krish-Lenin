local module = {}

local players = game:GetService("Players")
local tweenService = game:GetService("TweenService")

local asteroidImage = {
	"rbxassetid://139420928794748",
	"rbxassetid://134130342779570",
	"rbxassetid://108426274762008"
}

function module.Main()
	local wave = 0 
	
	local player = players.LocalPlayer
	local gui = player.PlayerGui:WaitForChild("GameGui")
	local screenContainer = gui:WaitForChild("ScreenContainer")
	local victoryText = screenContainer:WaitForChild("VictoryLabel")
	local container = gui:WaitForChild("AsteroidContainer")
	local startTime = os.clock()
	local duration = 60
	local scoreLabel = gui:WaitForChild("ScoreLabel")
	local waveLabel = gui:WaitForChild("WaveLabel")
	
	while wave < 4 do
		wave += 1
		print("Starting Wave" .. wave)
		waveLabel.Text = "Wave " .. wave
		local asteroidNumber = 10 * wave
	
	while asteroidNumber > 0 and os.clock() - startTime < duration do
		asteroidNumber -= 1
		
		local asteroid = Instance.new("ImageLabel")
		asteroid.Name = "Asteroid"
		asteroid.Image = asteroidImage[math.random(1, #asteroidImage)]
		asteroid.BackgroundTransparency = 1
		asteroid.Size = UDim2.fromOffset(70, 70)
		asteroid.AnchorPoint = Vector2.new(0.5, 0.5)
		asteroid.Position = UDim2.new(
			math.random(5, 95) / 100,
			0,
			0,
			-50
		)
		asteroid.Parent = container
	
		
		local fallTime = math.random(2, 5) - (wave * 0.3)
		fallTime = math.max(fallTime, 1)
		local fallTween = tweenService:Create(asteroid, TweenInfo.new(fallTime, Enum.EasingStyle.Linear), {
			Position = UDim2.new(asteroid.Position.X.Scale, 0, 1.1, 50)
		}
		)
		
		fallTween:Play()
		fallTween.Completed:Connect(function()
			asteroid:Destroy()
		end)
		task.wait(math.random(1, 3))
	end
	repeat
			task.wait(0.5)
	until #container:GetChildren() == 0
	task.wait(3)
	end
	
	screenContainer.Visible = true
	victoryText.Visible = true
end

return module
