local ReplicatedStorage = game:GetService("ReplicatedStorage")
local userInputService = game:GetService("UserInputService")

local asteroidModule = require(ReplicatedStorage:WaitForChild("AsteroidModule"))

local gui = script.Parent
local mainMenu = gui:WaitForChild("MainMenu")
local playButton = mainMenu:WaitForChild("PlayButton")
local controlLabel = mainMenu:WaitForChild("ControlLabel")
local dialogueContainer = gui:WaitForChild("DialogueContainer")
local dialogueSprite = dialogueContainer:WaitForChild("DialogueSprite")
local dialogueText = dialogueContainer:WaitForChild("DialogueText")

local dialogue = {
	{
		text = "There are some asteroids heading our way.",
		sprite = "rbxassetid://121748684908079"
	},
	{
		text = "So we're gonna need you to take them down.",
		sprite = "rbxassetid://121748684908079"
	},
	{
		text = "Try not to get us killed, okay?",
		sprite = "rbxassetid://121748684908079"
	}
}

local function startDialogue()
	mainMenu.Visible = false
	dialogueContainer.Visible = true

	for _, line in ipairs(dialogue) do
		dialogueText.Text = line.text
		dialogueSprite.Image = line.sprite

		userInputService.InputBegan:Wait()
	end

	dialogueContainer.Visible = false
	asteroidModule.Main()
end

playButton.MouseButton1Click:Connect(function()
	playButton.Active = false
	startDialogue()
end)
