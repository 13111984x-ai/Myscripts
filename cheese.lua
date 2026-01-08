local P,R,L,lp=game:GetService("Players"),game:GetService("RunService"),game:GetService("Lighting"),game:GetService("Players").LocalPlayer
local c,dL={s=16,j=50,n=false,ei=false,em=false,fb=false},{A=L.Ambient,B=L.Brightness,C=L.ClockTime,O=L.OutdoorAmbient}
local sg=Instance.new("ScreenGui",gethui and gethui() or game:GetService("CoreGui"))sg.ResetOnSpawn=false
local m=Instance.new("Frame",sg)m.Size,m.Position,m.BackgroundColor3,m.Active,m.Draggable=UDim2.new(0,240,0,380),UDim2.new(0.5,-120,0.2,0),Color3.new(0,0,0),true,true Instance.new("UICorner",m)
local t=Instance.new("TextLabel",m)t.Size,t.BackgroundColor3,t.Text,t.TextColor3,t.Font,t.TextSize=UDim2.new(1,0,0,40),Color3.fromRGB(45,45,45),"AUTHOR: kad3al_zz",Color3.new(1,1,1),3,14 Instance.new("UICorner",t)
local tg=Instance.new("TextButton",sg)tg.Size,tg.Position,tg.Text,tg.BackgroundColor3,tg.TextColor3=UDim2.new(0,60,0,30),UDim2.new(0,10,0,10),"MENU",Color3.new(0,0,0),Color3.new(1,1,1)Instance.new("UICorner",tg)tg.MouseButton1Click:Connect(function()m.Visible=not m.Visible end)
local function btn(tx,y,v,cb)local b=Instance.new("TextButton",m)b.Size,b.Position,b.BackgroundColor3,b.Text,b.Font,b.TextSize=UDim2.new(0.9,0,0,35),UDim2.new(0.05,0,0,y),Color3.new(1,1,1),tx..": OFF",3,10 Instance.new("UICorner",b)
b.MouseButton1Click:Connect(function()c[v]=not c[v]b.Text,b.BackgroundColor3=tx..(c[v] and ": ON" or ": OFF"),c[v] and Color3.new(0.7,1,0.7) or Color3.new(1,1,1)if cb then cb()end end)end
local function inp(tx,y,v)local l=Instance.new("TextLabel",m)l.Size,l.Position,l.Text,l.TextColor3,l.BackgroundTransparency=UDim2.new(0.5,0,0,30),UDim2.new(0.05,0,0,y),tx,Color3.new(1,1,1),1
local i=Instance.new("TextBox",m)i.Size,i.Position,i.Text=UDim2.new(0.3,0,0,25),UDim2.new(0.6,0,0,y),c[v]i.FocusLost:Connect(function()local n=tonumber(i.Text)if n then c[v]=math.clamp(n,0,600)i.Text=c[v]end end)Instance.new("UICorner",i)end
local function uE()for _,v in pairs(workspace:GetDescendants())do local n=v.Name:lower()if c.ei and(v:IsA("ClickDetector")or v:IsA("ProximityPrompt"))and v.Parent and not n:find("door")then
local p=v.Parent if not p:FindFirstChild("Y")then local h=Instance.new("Highlight",p)h.Name,h.FillColor,h.DepthMode="Y",Color3.new(1,1,0),0 end
elseif c.em and v:IsA("Model")and v~=lp.Character and(n:find("mouse")or n:find("rat")or n:find("monster")or v:FindFirstChild("Humanoid"))then
if not v:FindFirstChild("Y")then local h=Instance.new("Highlight",v)h.Name,h.FillColor,h.DepthMode="Y",Color3.new(1,0,0),0 end end end end
btn("ESP ITEMS",45,"ei")btn("ESP MOUSE",85,"em")btn("NOCLIP",125,"n")btn("BRIGHT",165,"fb",function()if not c.fb then L.Ambient,L.OutdoorAmbient,L.Brightness,L.ClockTime=dL.A,dL.O,dL.B,dL.C end end)
inp("SPEED:",210,"s")inp("JUMP:",245,"j")R.Heartbeat:Connect(function()if lp.Character and lp.Character:FindFirstChild("Humanoid")then local h=lp.Character.Humanoid
if c.s>16 then h.WalkSpeed=c.s end if c.j>50 then h.JumpPower,h.UseJumpPower=c.j,true end if c.n then for _,v in pairs(lp.Character:GetDescendants())do if v:IsA("BasePart")then v.CanCollide=false end end end end
if c.fb then L.Ambient,L.OutdoorAmbient,L.Brightness,L.ClockTime=Color3.new(1,1,1),Color3.new(1,1,1),2,12 end end)
task.spawn(function()while task.wait(1)do if c.ei or c.em then uE()else for _,v in pairs(workspace:GetDescendants())do if v.Name=="Y"then v:Destroy()end end end end end)
