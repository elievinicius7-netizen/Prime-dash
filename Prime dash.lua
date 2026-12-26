lbl.Parent = card

tweenService:Create(lbl, TweenInfo.new(3.5, Enum.EasingStyle.Quad), { TextTransparency = 1 }):Play()
debris:AddItem(lbl, 4)
end

local busy = false
local function unlock()
if busy then return end
busy = true
validateBtn.Text = "CARREGANDO..."
notify("KEY: A", Color3.fromRGB(0, 255, 120))
task.wait(0.8)

local ok, err = loadMainScript()
if ok then
task.wait(0.6)
screenGui:Destroy()
else
warn(err)
notify("ERRO AO CARREGAR SCRIPT", Color3.fromRGB(255, 80, 80))
validateBtn.Text = "VALIDAR ACESSO (KEY: A)"
busy = false
end
end

buyBtn.MouseButton1Click:Connect(function()
if setclipboard then
setclipboard("A")
end
local prev = buyBtn.Text
buyBtn.Text = "KEY: A"
task.wait(1.5)
buyBtn.Text = prev
end)

validateBtn.MouseButton1Click:Connect(unlock)
keyBox.FocusLost:Connect(function(enterPressed)
if enterPressed then
unlock()
end
end)

notify("KEY: A", Color3.fromRGB(180, 180, 180))
