local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local LocalPlayer = Players.LocalPlayer or Players.PlayerAdded:Wait()

local message = "You have been permanently banned."
local targetText = "You were kicked from this experience: " .. message .. "\n(Error Code: 267)"

local promptGui = CoreGui:FindFirstChild("RobloxPromptGui")
if promptGui then
    local function replacePromptText(obj)
        if obj:IsA("TextLabel") and obj.Text ~= targetText then
            if obj.Text:find("Moderation message") or obj.Text:find("kicked by this experience") then
                obj.Text = targetText
            end
        end
    end

    promptGui.DescendantAdded:Connect(function(desc)
        if desc:IsA("TextLabel") then
            desc:GetPropertyChangedSignal("Text"):Connect(function()
                replacePromptText(desc)
            end)
            replacePromptText(desc)
        end
    end)

    for _, desc in ipairs(promptGui:GetDescendants()) do
        if desc:IsA("TextLabel") then
            desc:GetPropertyChangedSignal("Text"):Connect(function()
                replacePromptText(desc)
            end)
        end
    end
end

LocalPlayer:Kick(message)
