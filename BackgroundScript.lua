
local tweenService = game:GetService("TweenService")

local frame = script.Parent
local space = frame:WaitForChild("Space")
local space2 = frame:WaitForChild("Space2")

local speed = 10

local width = frame.AbsoluteSize.X
local height = frame.AbsoluteSize.Y

frame.ClipsDescendants = true

space.Size = UDim2.fromOffset(width, height)
space2.Size = UDim2.fromOffset(width, height)

while true do
	space.Position = UDim2.fromOffset(0, 0)
	space2.Position = UDim2.fromOffset(width, 0)

	local info = TweenInfo.new(speed, Enum.EasingStyle.Linear)

	local tween1 = tweenService:Create(space, info, {Position = UDim2.fromOffset(-width, 0)})
	local tween2 = tweenService:Create(space2, info, {Position = UDim2.fromOffset(0, 0)})

	tween1:Play()
	tween2:Play()

	tween1.Completed:Wait()
end
