local lplr = game.Players.LocalPlayer
local camera = workspace.CurrentCamera
local worldToViewportPoint = camera.worldToViewportPoint

local DrawESP = true   -- Toggle ESP on/off
local TeamCheck = false -- Toggle team check on/off

local HeadOff = Vector3.new(0, 0.5, 0)
local LegOff = Vector3.new(0,3,0)

-- Function to make Box ESP for a player
local function CreateESP(v)
    if v == lplr then return end

    -- Box ESP
    local BoxOutline = Drawing.new("Square")
    BoxOutline.Visible = false
    BoxOutline.Color = Color3.new(0,0,0)
    BoxOutline.Thickness = 3
    BoxOutline.Transparency = 1
    BoxOutline.Filled = false

    local Box = Drawing.new("Square")
    Box.Visible = false
    Box.Color = Color3.new(1,1,1)
    Box.Thickness = 1
    Box.Transparency = 1
    Box.Filled = false

    -- Update loop
    game:GetService("RunService").RenderStepped:Connect(function()
        if DrawESP then
            -- Team check
            if TeamCheck and lplr.Team == v.Team then
                BoxOutline.Visible = false
                Box.Visible = false
                return
            end

            if v.Character and v.Character:FindFirstChild("HumanoidRootPart") and v.Character:FindFirstChild("Head") and v.Character:FindFirstChild("Humanoid") and v.Character.Humanoid.Health > 0 then
                local RootPart = v.Character.HumanoidRootPart
                local RootPosition, OnScreen = worldToViewportPoint(camera, RootPart.Position)
                local HeadPosition = worldToViewportPoint(camera, v.Character.Head.Position + HeadOff)
                local LegPosition = worldToViewportPoint(camera, RootPart.Position - LegOff)

                if OnScreen then
                    local BoxHeight = HeadPosition.Y - LegPosition.Y
                    local BoxWidth = 2000 / RootPosition.Z

                    -- Box ESP
                    BoxOutline.Size = Vector2.new(BoxWidth, BoxHeight)
                    BoxOutline.Position = Vector2.new(RootPosition.X - BoxWidth / 2, RootPosition.Y - BoxHeight / 2)
                    BoxOutline.Visible = true

                    Box.Size = Vector2.new(BoxWidth, BoxHeight)
                    Box.Position = Vector2.new(RootPosition.X - BoxWidth / 2, RootPosition.Y - BoxHeight / 2)
                    Box.Visible = true
                else
                    BoxOutline.Visible = false
                    Box.Visible = false
                end
            else
                BoxOutline.Visible = false
                Box.Visible = false
            end
        else
            BoxOutline.Visible = false
            Box.Visible = false
        end
    end)
end

-- Apply ESP to all current players
for _,v in pairs(game.Players:GetPlayers()) do
    CreateESP(v)
end

-- Apply ESP to players who join later
game.Players.PlayerAdded:Connect(function(v)
    CreateESP(v)
end)
