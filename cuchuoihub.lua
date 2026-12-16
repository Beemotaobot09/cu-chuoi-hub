-- Củ Chuối Hub v22
-- Owner: m53_
-- Premium Key: ANHEMA3K52NVX

local BG_ASSET_ID = ""
if getgenv().CCHCleanup then pcall(getgenv().CCHCleanup) end
getgenv().CCHCleanup = nil

local Players=game:GetService("Players")
local RS=game:GetService("ReplicatedStorage")
local WS=game:GetService("Workspace")
local VU=game:GetService("VirtualUser")
local HS=game:GetService("HttpService")
local TS=game:GetService("TeleportService")
local UIS=game:GetService("UserInputService")
local VIM=game:GetService("VirtualInputManager")
local TSvc=game:GetService("TweenService")
local LP=Players.LocalPlayer
local Remotes=RS:WaitForChild("Remotes")
local CommF=Remotes:WaitForChild("CommF_")
local CommE=Remotes:FindFirstChild("CommE")
local RFJobs=Remotes:FindFirstChild("RFJobsRemoteFunction")
local Redeem=Remotes:FindFirstChild("Redeem")
local PREMIUM_KEY="ANHEMA3K52NVX"

local ALL_MOBS={"Bandit","Monkey","Pirate","Soldier","Brute","Pirate Bombardier","Desert Bandit","Snow Bandit","Sky Bandit","Dark Master","Prisoner","Prison Guard","Marine Captain","Marine Lieutenant","Marine Officer","Jungle Pirate","Musketeer Pirate","Lava Pirate","Magma Ninja","Fishman Raider","Fishman Captain","Sea Soldier","Water Fighter","Factory Staff","Military Spy","God's Guard","Shanda","Royal Squad","Royal Soldier","Vampire","Mercenary","Ship Deckhand","Ship Engineer","Ship Steward","Ship Officer","Cursed Captain","Reborn Skeleton","Living Zombie","Posessed Mummy","Demonic Soul","Mythological Pirate","Pistol Billionaire","Dragon Crew Warrior","Dragon Crew Archer","Cocoa Warrior","Chocolate Bar Battler"}
local ALL_BOSSES={"Saber Expert","Mob Leader","Ice Admiral","Don Swan","Thunder God","Golem","Longma","Greybeard","Stone","Whitebeard","Cyborg","Ant King","Smoke Admiral","Katakuri","Cake Prince","Dough King","Kitsune","Leviathan","Tyrant of the Skies","Darkbeard","rip_indra True Form","Soul Reaper","Warden","Flame Admiral","Old Golem","Ancient One"}
local ALL_MELEE={"Black Leg","Electro","Fishman Karate","Superhuman","Death Step","Sharkman Karate","Electric Claw","Dragon Talon","Godhuman","Sanguine Art","Dragon Breath"}
local ALL_SWORD={"Cutlass","Katana","Saber","Pole","Bisento","Soul Guitar","Tushita","Yama","Cursed Dual Katana","True Triple Katana","Yoru","Dragon Trident","Midnight Blade","Black Spikey","Long Sword","Canvendish","Twin Hooks","Warden","Dark Blade","Saw","Rengoku"}
local ALL_GUN={"Pistol","Slingshot","Flintlock","Dual Flintlock","Cannon","Kabucha","Bazooka","Acidum Rifle","Serpent Bow"}
local FRUITS={"Rocket","Spin","Chop","Spring","Bomb","Smoke","Flame","Ice","Sand","Dark","Diamond","Light","Rubber","Barrier","Magma","Door","Quake","Buddha","Love","Spider","Sound","Phoenix","Portal","Rumble","Pain","Blizzard","Gravity","Mammoth","T-Rex","Kitsune","Leopard","Dragon","Venom","Control","Shadow","Dough"}

local State={AutoFarmLevel=false,AutoFarmChest=false,AutoBoss=false,AutoMaterial=false,AutoMobFarm=false,AutoBone=false,AutoElite=false,AutoKatakuri=false,AutoTyrant=false,AutoDarkbeard=false,AutoRipIndra=false,AutoSoulReaper=false,AutoSummonDB=false,AutoSummonRI=false,AutoSummonSR=false,AutoCollectBerry=false,AutoCollectEgg=false,AutoCollectBone=false,AutoPrayer=false,AutoDynamicBoss=false,AutoQuest=false,QuestLevel=1,AutoCakePrince=false,AutoDoughKing=false,AutoSummonCP=false,AutoFactoryRaid=false,AutoPirateRaid=false,AutoFullRaid=false,FastAttack=false,AutoHaki=false,AutoTrain=false,AttackDelay=0.12,AutoRaceV3=false,AutoRaceV4=false,AutoRaceV2V3=false,AutoRaceTrainV4=false,AutoRaceTrialV4=false,AutoKitsune=false,AutoMirage=false,AutoPrehistoric=false,AutoFrozen=false,AutoSeaBeast=false,AutoTerrorShark=false,AutoLeviathan=false,AutoSea2=false,AutoSea3=false,AutoFruitSniper=false,AutoStoreFruit=false,AutoAwakenFruit=false,AutoRandomFruit=false,AutoDropFruit=false,AutoFruitFinder=false,AutoPickupFruit=false,AutoFish=false,AutoSellFish=false,AutoHop=false,HopDelay=30,ESP=false,ESPPlayer=false,AutoSpawn=false,AutoAFK=true,AntiAdminHop=false,AutoBuyHaki=false,AutoBuyEnergy=false,AutoBuyFragments=false,AutoBuyHakiColor=false,AutoSwordBuy=false,AutoBoat=false,Noclip=false,AutoCDK=false,AutoTushita=false,AutoYama=false,AutoSaber=false,AutoPole=false,AutoSoulGuitar=false,AutoTTK=false,AutoYoruMini=false,AutoObsV2=false,AutoRainbowHaki=false,AutoBisento=false,AutoDojoHunter=false,AutoBuyGuns=false,AutoEcto=false,AutoFruitSkill=false,AutoEquipBestSword=false,AutoClick=false,AutoClickDetector=false,AutoPrompt=false,AutoEquipMelee=false,AutoEquipSword=false,AutoEquipGun=false,AutoEquipFruit=false,AutoStats=false,AutoStatsType="Melee",AutoStatsAmount=1,FPSBoost=false,RemoveHitVFX=false,SafeMode=false,WhiteScreen=false,BlackScreen=false,AutoRejoinDisconnect=false,AutoChat=false,ChatMessage="Củ Chuối Hub 🍌",KillAura=false,KillAuraRange=50,BringMob=false,SkillSpam=false,AutoDodge=false,WebhookURL="",WebhookEnabled=false,SelectedBoss="Bandit",SelectedDynamicBoss="Bandit",SelectedMob="Bandit",SelectedMaterial="Bandit",SelectedMelee="Black Leg",SelectedSword="Saber",SelectedGun="Pistol",SelectedEquipFruit="Rocket",SelectedFruit="Rocket",SelectedStoreFruit="Rocket",SelectedDropFruit="Rocket",SelectedPlayer="",SelectedTeam="Pirates",SelectedStat="Melee",StatAmount=1,Sea1Pick="Starter Island",Sea2Pick="Kingdom of Rose",Sea3Pick="Port Town"}
getgenv().CCHState=State

local function tw(o,t,p,e,dir) if not o or not o.Parent then return end; local i=TweenInfo.new(t or 0.15,e or Enum.EasingStyle.Quint,dir or Enum.EasingDirection.Out); local tn=TSvc:Create(o,i,p); tn:Play(); return tn end
local function addHover(btn,nml,hvr) btn.MouseEnter:Connect(function() tw(btn,0.12,{BackgroundColor3=hvr}) end); btn.MouseLeave:Connect(function() tw(btn,0.15,{BackgroundColor3=nml}) end) end

local LogLines,LogLabel={},nil
local function log(m) table.insert(LogLines,("[%s] %s"):format(os.date("%H:%M:%S"),tostring(m))); if #LogLines>14 then table.remove(LogLines,1) end; if LogLabel then pcall(function() LogLabel.Text=table.concat(LogLines,"\n") end) end; warn("[CCH] "..tostring(m)) end

local function getChar() local c=LP.Character; if c and c:FindFirstChild("HumanoidRootPart") and c:FindFirstChildOfClass("Humanoid") then return c end end
local function waitChar(t) t=t or 3; local s=0; while s<t do local c=getChar(); if c then return c end; task.wait(0.1); s=s+0.1 end end
local function getHRP() local c=getChar(); return c and c.HumanoidRootPart end
local function tp(cf) if not cf then return false end; local c=waitChar(3); if not c then return false end; local h=c:FindFirstChild("HumanoidRootPart"); if not h then return false end; pcall(function() h.CFrame=cf+Vector3.new(0,5,0) end); return true end
local function dist(p) local h=getHRP(); if not h then return math.huge end; return (p-h.Position).Magnitude end
local function invoke(n,...) if not CommF then return nil end; local ok,r=pcall(function() return CommF:InvokeServer(n,...) end); if not ok then log("Invoke "..n.." lỗi: "..tostring(r)); return nil end; return r end
local function getEnemies() local t={}; local f=WS:FindFirstChild("Enemies"); if f then for _,e in ipairs(f:GetChildren()) do local h=e:FindFirstChildOfClass("Humanoid"); local hr=e:FindFirstChild("HumanoidRootPart"); if h and hr and h.Health>0 then table.insert(t,e) end end end; return t end
local function nearest() local hr=getHRP(); if not hr then return end; local b,bd=nil,math.huge; for _,e in ipairs(getEnemies()) do local hr2=e:FindFirstChild("HumanoidRootPart"); if hr2 then local d=(hr2.Position-hr.Position).Magnitude; if d<bd then bd=d; b=e end end end; return b end
local function findName(n) if not n or n=="" then return end; local f=WS:FindFirstChild("Enemies"); if not f then return end; local nl=string.lower(n); for _,e in ipairs(f:GetChildren()) do if string.find(string.lower(e.Name),nl,1,true) then local h=e:FindFirstChildOfClass("Humanoid"); if h and h.Health>0 then return e end end end end
local function findMob(names) if type(names)=="string" then names={names} end; local f=WS:FindFirstChild("Enemies"); if not f then return end; for _,e in ipairs(f:GetChildren()) do local h=e:FindFirstChildOfClass("Humanoid"); if h and h.Health>0 then for _,n in ipairs(names) do if string.find(string.lower(e.Name),string.lower(n),1,true) then return e end end end end end
local function getSpawns(n) local t={}; local wo=WS:FindFirstChild("_WorldOrigin"); local es=wo and wo:FindFirstChild("EnemySpawns"); if es then for _,s in ipairs(es:GetChildren()) do if string.find(string.lower(s.Name),string.lower(n),1,true) then table.insert(t,s) end end end; return t end
local function island(n) local l=WS:FindFirstChild("_WorldOrigin"); if l then l=l:FindFirstChild("Locations") end; return l and l:FindFirstChild(n) end
local function findNPC(n) if not n then return end; for _,root in ipairs({WS:FindFirstChild("NPCs"),RS:FindFirstChild("NPCs")}) do if root then for _,npc in ipairs(root:GetChildren()) do if npc.Name==n then local h=npc:FindFirstChild("HumanoidRootPart"); if h then return npc end end end end end end

local lastTool=0
local function activateTool(t) if not t then return end; local dl=tonumber(State.AttackDelay) or 0.12; if tick()-lastTool>dl then lastTool=tick(); pcall(function() t:Activate() end); local vp=WS.CurrentCamera and WS.CurrentCamera.ViewportSize or Vector2.new(400,300); pcall(function() VU:ClickButton1(Vector2.new(vp.X/2,vp.Y/2)) end) end end
local function attack(t) if not t or not t.Parent then return end; local c=getChar(); if not c then return end; local eh=t:FindFirstChild("HumanoidRootPart"); if not eh then return end; local hr=c:FindFirstChild("HumanoidRootPart"); if not hr then return end; local d=(hr.Position-eh.Position).Magnitude; if d>30 then pcall(function() hr.CFrame=eh.CFrame*CFrame.new(0,5,5) end) elseif d>10 then pcall(function() hr.CFrame=eh.CFrame*CFrame.new(0,3,4) end) end; activateTool(c:FindFirstChildOfClass("Tool")) end
local function buyNPC(npcName,...) task.spawn(function() local n=findNPC(npcName); if not n then log("NPC: "..tostring(npcName)); return end; tp(n.HumanoidRootPart.CFrame*CFrame.new(0,4,4)); task.wait(1.2); local a={...}; invoke(a[1],a[2],a[3]); log("Mua tại "..npcName) end) end
local function pressK(k,du) pcall(function() VIM:SendKeyEvent(true,k,false,game); task.wait(du or 0.05); VIM:SendKeyEvent(false,k,false,game) end) end
local function equipByType(tt) local c=getChar(); if not c then return end; local h=c:FindFirstChildOfClass("Humanoid"); if not h then return end; for _,t in ipairs(LP.Backpack:GetChildren()) do if t:IsA("Tool") and (t.ToolTip==tt or string.find(string.lower(t.Name),string.lower(tt))) then pcall(function() h:EquipTool(t) end); return true end end end
local function findTool(n) if not n or n=="" then return end; for _,t in ipairs(LP.Backpack:GetChildren()) do if t:IsA("Tool") and string.find(string.lower(t.Name),string.lower(n),1,true) then return t end end; local c=getChar(); if c then for _,t in ipairs(c:GetChildren()) do if t:IsA("Tool") and string.find(string.lower(t.Name),string.lower(n),1,true) then return t end end end end
local function equipSel(n) local t=findTool(n); if t then local c=getChar(); if c then local h=c:FindFirstChildOfClass("Humanoid"); if h then pcall(function() h:EquipTool(t) end); return true end end end end

local lastWH={}
local function sendWH(k,c) if not State.WebhookEnabled or State.WebhookURL=="" then return end; local n=tick(); if lastWH[k] and n-lastWH[k]<60 then return end; lastWH[k]=n; pcall(function() local http=request or http_request or (syn and syn.request) or (fluxus and fluxus.request); if http then http({Url=State.WebhookURL,Method="POST",Headers={["Content-Type"]="application/json"},Body=HS:JSONEncode({username="Củ Chuối Hub",content="🍌 **Củ Chuối Hub** | "..tostring(c)})}) end end) end

local SW_SCORE={["cursed dual katana"]=100,["true triple katana"]=95,["dark blade"]=92,["soul guitar"]=90,["yama"]=87,["tushita"]=86,["yoru"]=84,["bisento"]=80,["saber"]=76,["dragon trident"]=62,["shark saw"]=58,["warden"]=52,["pole"]=42,["flintlock"]=35,["cutlass"]=20}
local function swordScore(n) local l=string.lower(n or ""); for k,v in pairs(SW_SCORE) do if string.find(l,k,1,true) then return v end end; return 1 end
local function bestSword() local b,bv=nil,0; for _,t in ipairs(LP.Backpack:GetChildren()) do if t:IsA("Tool") and (t.ToolTip=="Sword" or string.find(string.lower(t.Name),"sword")) then local s=swordScore(t.Name); if s>bv then bv=s; b=t end end end; return b end

local GM,QS=nil,nil
pcall(function() GM=require(RS:WaitForChild("GuideModule")); QS=require(RS:WaitForChild("Quests")) end)
local function qMob() if not GM then return end; local ok,n=pcall(function() if GM.Data and GM.Data.QuestData and GM.Data.QuestData.Task then for k in pairs(GM.Data.QuestData.Task) do return tostring(k) end end end); return ok and n or nil end
local function qNPC() if not GM then return end; local ok,p=pcall(function() for _,v in pairs(GM.Data.NPCList) do if v.NPCName==GM.Data.LastClosestNPC then return CFrame.new(v.Position) end end end); if ok and p then return p end end
local function hasQ() local pg=LP:FindFirstChild("PlayerGui"); local m=pg and pg:FindFirstChild("Main"); local q=m and m:FindFirstChild("Quest"); return q and q.Visible or false end
local function findFruitBP(n) for _,t in ipairs(LP.Backpack:GetChildren()) do if t:IsA("Tool") then local o=t:GetAttribute("OriginalName") or ""; if string.find(string.lower(o),string.lower(n),1,true) or string.find(string.lower(t.Name),string.lower(n),1,true) or (t.ToolTip and string.find(string.lower(t.ToolTip),string.lower(n),1,true)) then return t end end end end

task.spawn(function() while true do task.wait(tonumber(State.AttackDelay) or 0.12); if State.AutoFarmLevel then if hasQ() then local m=qMob(); if m then local e=findMob(m); if e then attack(e) else local s=getSpawns(m); if #s>0 then local hr=getHRP(); if hr then local b,bd=nil,math.huge; for _,sp in ipairs(s) do local d=(sp.Position-hr.Position).Magnitude; if d<bd then bd=d; b=sp end end; if b then pcall(function() hr.CFrame=b.CFrame*CFrame.new(0,30,0) end) end end end end else attack(nearest()) end else local np=qNPC(); if np then if dist(np.Position)>20 then tp(np) end; if dist(np.Position)<=20 then pcall(function() local lvl=LP:FindFirstChild("Data") and LP.Data.Level and LP.Data.Level.Value or 1; for k,q in pairs(QS or {}) do for _,qq in pairs(q) do if qq.LevelReq and qq.LevelReq<=lvl then invoke("StartQuest",tostring(k),1) end end end end) end else attack(nearest()) end end end end end)

task.spawn(function() while task.wait(0.35) do
if State.AutoBoss and State.SelectedBoss~="" then attack(findName(State.SelectedBoss)) end
if State.AutoDynamicBoss and State.SelectedDynamicBoss~="" then attack(findName(State.SelectedDynamicBoss)) end
if State.AutoMobFarm and State.SelectedMob~="" then local e=findName(State.SelectedMob); if e then attack(e) else local s=getSpawns(State.SelectedMob); if #s>0 then local hr=getHRP(); if hr then local b,bd=nil,math.huge; for _,sp in ipairs(s) do local d=(sp.Position-hr.Position).Magnitude; if d<bd then bd=d; b=sp end end; if b and bd>50 then tp(b.CFrame) end end end end end
if State.AutoMaterial then attack(findName(State.SelectedMaterial)) end
if State.AutoCakePrince then attack(findName("Cake Prince")) end
if State.AutoDoughKing then attack(findName("Dough King")) end
if State.AutoBone then attack(findName("Reborn Skeleton") or findName("Living Zombie") or findName("Demonic Soul")) end
if State.AutoElite then attack(findName("Diablo") or findName("Deandre") or findName("Urban")) end
if State.AutoKatakuri then attack(findName("Katakuri") or findName("Cake Prince") or findName("Dough King")) end
if State.AutoTyrant then attack(findName("Tyrant of the Skies")) end
if State.AutoDarkbeard then attack(findName("Darkbeard")) end
if State.AutoRipIndra then attack(findName("rip_indra True Form") or findName("rip_indra")) end
if State.AutoSoulReaper then attack(findName("Soul Reaper")) end
end end)

task.spawn(function() while task.wait(0.15) do if State.KillAura then local hr=getHRP(); if hr then for _,e in ipairs(getEnemies()) do local eh=e:FindFirstChild("HumanoidRootPart"); if eh and (eh.Position-hr.Position).Magnitude<=(tonumber(State.KillAuraRange) or 50) then local c=getChar(); if c then activateTool(c:FindFirstChildOfClass("Tool")) end; break end end end end end end)
task.spawn(function() while task.wait(0.3) do if State.BringMob then local hr=getHRP(); if hr then for _,e in ipairs(getEnemies()) do local eh=e:FindFirstChild("HumanoidRootPart"); local h=e:FindFirstChildOfClass("Humanoid"); if eh and h and (eh.Position-hr.Position).Magnitude<300 then pcall(function() eh.CFrame=hr.CFrame*CFrame.new(0,0,-3); h.WalkSpeed=0; h.JumpPower=0 end) end end end end end end)
task.spawn(function() while task.wait(0.5) do if State.SkillSpam then local c=getChar(); if c then equipByType("Melee"); pressK(Enum.KeyCode.Z,0.05); pressK(Enum.KeyCode.X,0.05); pressK(Enum.KeyCode.C,0.05); pressK(Enum.KeyCode.V,0.05); pressK(Enum.KeyCode.F,0.05) end end end end)
task.spawn(function() while task.wait(0.8) do if State.AutoFruitSkill then local c=getChar(); if c then for _,t in ipairs(c:GetChildren()) do if t:IsA("Tool") and (t:GetAttribute("OriginalName")~="" or t.ToolTip=="Blox Fruit") then pcall(function() t:Activate() end); pressK(Enum.KeyCode.Z,0.05); pressK(Enum.KeyCode.X,0.05); pressK(Enum.KeyCode.C,0.05); pressK(Enum.KeyCode.V,0.05); pressK(Enum.KeyCode.F,0.05); break end end end end end end)
task.spawn(function() while task.wait(0.1) do if State.AutoDodge then local c=getChar(); if c then local h=c:FindFirstChildOfClass("Humanoid"); local hr=c:FindFirstChild("HumanoidRootPart"); if h and hr and h.Health<h.MaxHealth*0.5 then pcall(function() hr.CFrame=hr.CFrame+Vector3.new(0,100,0) end) end end end end end)
task.spawn(function() while task.wait(0.6) do if State.AutoFarmChest then local hr=getHRP(); if hr then local l={}; for _,d in ipairs(WS:GetDescendants()) do if d:IsA("BasePart") and string.find(string.lower(d.Name),"chest",1,true) then table.insert(l,d) end end; if #l>0 then local p=hr.Position; table.sort(l,function(a,b) return (a.Position-p).Magnitude<(b.Position-p).Magnitude end); pcall(function() hr.CFrame=l[1].CFrame end) end end end end end)
local lq=0
task.spawn(function() while task.wait(1) do if State.AutoQuest and tick()-lq>3 then lq=tick(); invoke("StartQuest","Level",tonumber(State.QuestLevel) or 1) end end end)
task.spawn(function() while task.wait(0.15) do if State.FastAttack or State.AutoTrain then local c=getChar(); if c then local t=c:FindFirstChildOfClass("Tool"); if t then pcall(function() t:Activate() end) end end end end end)
task.spawn(function() while task.wait(2) do if State.AutoHaki then invoke("Buso"); invoke("Ken") end end end)
task.spawn(function() while task.wait(5) do if State.AutoSpawn then invoke("SetSpawnPoint") end end end)
task.spawn(function() while task.wait(3) do
if State.AutoRaceV3 then invoke("ActivateRaceAbility") end
if State.AutoRaceV4 or State.AutoRaceTrialV4 then invoke("RaceV4Progress","Check"); invoke("RaceV4Progress","StartTrial"); for _,n in ipairs({"RaceTemple","Temple","RaceTempleDoor","Trial"}) do local t=WS:FindFirstChild(n); if t and t:FindFirstChild("HumanoidRootPart") then tp(t.HumanoidRootPart.CFrame); break end end end
if State.AutoRaceV2V3 then invoke("UpgradeRace","Check") end
if State.AutoRaceTrainV4 then invoke("UpgradeRace","Check"); local te=findName("Trial") or findName("Trial Guard"); if te then attack(te) end end
end end)
task.spawn(function() while task.wait(3) do
if State.AutoSummonCP then invoke("CakePrinceSpawner") end
if State.AutoFactoryRaid then local c=getChar(); if c then for _,t in ipairs(c:GetChildren()) do if t:IsA("Tool") and (string.find(string.lower(t.Name),"microchip",1,true) or string.find(string.lower(t.Name),"raid",1,true)) then pcall(function() t:Activate() end) end end end end
if State.AutoPirateRaid then local c=getChar(); if c then for _,t in ipairs(c:GetChildren()) do if t:IsA("Tool") and (string.find(string.lower(t.Name),"castle",1,true) or string.find(string.lower(t.Name),"raid",1,true)) then pcall(function() t:Activate() end) end end end end
end end)
task.spawn(function() while task.wait(1) do if State.AutoFullRaid then local a=getEnemies(); if #a>0 then table.sort(a,function(x,y) local hx=x:FindFirstChild("Humanoid"); local hy=y:FindFirstChild("Humanoid"); return (hx and hx.Health or 0)<(hy and hy.Health or 0) end); attack(a[1]) end end end end)
task.spawn(function() while task.wait(3) do
if State.AutoKitsune then local m=WS:FindFirstChild("Map"); local k=m and m:FindFirstChild("KitsuneIsland"); if k and k:FindFirstChild("HumanoidRootPart") then tp(k.HumanoidRootPart.CFrame) end end
if State.AutoMirage then local m=island("Mirage Island"); if m then tp(m.CFrame) end end
if State.AutoPrehistoric then local p=island("Prehistoric Island"); if p then tp(p.CFrame) end end
if State.AutoFrozen then local f=island("Frozen Dimension"); if f then tp(f.CFrame) end end
end end)
task.spawn(function() while task.wait(1) do
if State.AutoSeaBeast then for _,n in ipairs({"Sea Beast","Terror Shark"}) do local s=findName(n); if s then attack(s) end end end
if State.AutoTerrorShark then attack(findName("Terror Shark")) end
if State.AutoLeviathan then attack(findName("Leviathan")) end
end end)
task.spawn(function() while task.wait(2) do
if State.AutoSummonDB then if dist(Vector3.new(3677,62,-3144))>30 then tp(CFrame.new(3677,62,-3144)) else invoke("BlackbeardReward","Refund","1") end end
if State.AutoSummonRI then if dist(Vector3.new(-5560,314,-2663))>30 then tp(CFrame.new(-5560,314,-2663)) else invoke("ActiveIndra","Active") end end
if State.AutoSummonSR then if dist(Vector3.new(-8930,144,6066))>30 then tp(CFrame.new(-8930,144,6066)) else invoke("HallowEssence","Summon") end end
end end)
task.spawn(function() while task.wait(2) do
if State.AutoSea2 then local ok,p=pcall(function() return invoke("DressrosaQuestProgress","Dressrosa") end); if p and p~=0 then local k=nil; for _,t in ipairs(LP.Backpack:GetChildren()) do if t.Name=="Key" then k=t break end end; if k and k:IsA("Tool") then local c=getChar(); if c then pcall(function() c.Humanoid:EquipTool(k) end) end; local m=WS:FindFirstChild("Map"); local ic=m and m:FindFirstChild("Ice"); local dr=ic and ic:FindFirstChild("Door"); if dr and dr.CanCollide then tp(dr.CFrame) end else if dist(Vector3.new(4852,5,718))>5 then tp(CFrame.new(4852,5,718)) else invoke("DressrosaQuestProgress","Detective") end end else invoke("TravelDressrosa") end end
if State.AutoSea3 then local ok,p=pcall(function() return invoke("ZQuestProgress","Check") end); if p and p==0 then local c=CFrame.new(-1926,12,1739); if dist(c.Position)>50 then tp(c) else invoke("ZQuestProgress","Begin") end else local e=findName("rip_indra"); if e then attack(e) end; local m=WS:FindFirstChild("Map"); local ind=m and m:FindFirstChild("IndraIsland"); if ind and ind:FindFirstChild("Part") and dist(ind.Part.Position)>1000 then invoke("TravelZou") end end end
end end)
task.spawn(function() while task.wait(3) do
if State.AutoFruitSniper then local st=invoke("GetFruits"); if type(st)=="table" then for _,f in ipairs(st) do if f.Name==State.SelectedFruit and CommE then pcall(function() CommE:FireServer("PurchaseRawFruit",f.Name) end) end end end end
if State.AutoStoreFruit then local inv=invoke("GetInventory"); if type(inv)=="table" and inv.Fruits then for _,f in ipairs(inv.Fruits) do if f.Name==State.SelectedStoreFruit then invoke("StoreFruit",f.Name) end end end end
end end)
task.spawn(function() while task.wait(2) do if State.AutoAwakenFruit then if tick()-(State._aw or 0)>30 then State._aw=tick(); invoke("Awakener","Check"); invoke("Awakener","Awaken") end end end end)
task.spawn(function() while task.wait(2) do if State.AutoRandomFruit then if tick()-(State._rf or 0)>60 then State._rf=tick(); invoke("Cousin","Buy") end end end end)
task.spawn(function() while task.wait(3) do if State.AutoDropFruit then local f=findFruitBP(State.SelectedDropFruit); if f then local o=f:GetAttribute("OriginalName") or State.SelectedDropFruit; pcall(function() invoke("DropFruit",o) end); log("Drop "..State.SelectedDropFruit); State.AutoDropFruit=false end end end end)
task.spawn(function() while task.wait(2) do if State.AutoFruitFinder then local hr=getHRP(); if hr then local b,bd=nil,500; for _,d in ipairs(WS:GetDescendants()) do if d:IsA("BasePart") or d:IsA("MeshPart") then local n=string.lower(d.Name); local ok=string.find(n,"blox fruit",1,true) or string.find(n,"bloxfruit",1,true); local bad=string.find(n,"dealer",1,true) or string.find(n,"shop",1,true) or string.find(n,"npc",1,true); if ok and not bad then local dd=(d.Position-hr.Position).Magnitude; if dd<bd then bd=dd; b=d end end end end; if b then pcall(function() hr.CFrame=b.CFrame end) end end end end end)
task.spawn(function() while task.wait(1) do if State.AutoPickupFruit then local hr=getHRP(); if hr then for _,d in ipairs(WS:GetDescendants()) do if d:IsA("BasePart") or d:IsA("MeshPart") then local n=string.lower(d.Name); if (string.find(n,"blox fruit",1,true) or string.find(n,"bloxfruit",1,true)) and not string.find(n,"dealer",1,true) and not string.find(n,"shop",1,true) then if (d.Position-hr.Position).Magnitude<100 then pcall(function() hr.CFrame=d.CFrame end); break end end end end end end end end)
task.spawn(function() while task.wait(6) do
if State.AutoSwordBuy then invoke("LegendarySwordDealer","1"); invoke("LegendarySwordDealer","2"); invoke("LegendarySwordDealer","3"); invoke("MysteriousMan","2") end
if State.AutoBisento then invoke("BuyItem","Bisento") end
if State.AutoBuyHakiColor then local n=findNPC("Haki Trainer") or findNPC("Colors Dealer") or findNPC("Haki Color"); if n then tp(n.HumanoidRootPart.CFrame*CFrame.new(0,4,4)); task.wait(1) end; invoke("ColorsDealer",2) end
end end)
task.spawn(function() while task.wait(3) do
if State.AutoBuyHaki then invoke("BuyHaki","Geppo") end
if State.AutoBuyEnergy then invoke("BuyHaki","Buso") end
if State.AutoBuyFragments then invoke("BlackbeardReward","Refund","1") end
end end)
task.spawn(function() while task.wait(5) do if State.AutoBoat then local c=getChar(); if c then local t=c:FindFirstChild("BoatSpawner"); if t then pcall(function() t:Activate() end) end end end end end)
task.spawn(function() while task.wait(1) do
if State.AutoFish then local c=getChar(); if c then for _,t in ipairs(c:GetChildren()) do if t:IsA("Tool") and string.find(string.lower(t.Name),"rod",1,true) then pcall(function() t:Activate() end) end end end end
if State.AutoSellFish and RFJobs then pcall(function() RFJobs:InvokeServer("FishingNPC","SellFish") end) end
end end)
task.spawn(function() while task.wait(0.1) do if State.Noclip then local c=getChar(); if c then for _,p in ipairs(c:GetDescendants()) do if p:IsA("BasePart") and p.CanCollide then p.CanCollide=false end end end end end end)
task.spawn(function() while task.wait(0.5) do
if State.AutoCollectBerry then local hr=getHRP(); if hr then local b,bd=nil,math.huge; for _,d in ipairs(WS:GetDescendants()) do if d:IsA("BasePart") and string.find(string.lower(d.Name),"berry",1,true) then local dd=(d.Position-hr.Position).Magnitude; if dd<bd then bd=dd; b=d end end end; if b then pcall(function() hr.CFrame=b.CFrame end) end end end
if State.AutoCollectEgg then local hr=getHRP(); if hr then local b,bd=nil,math.huge; for _,d in ipairs(WS:GetDescendants()) do if d:IsA("BasePart") and string.find(string.lower(d.Name),"egg",1,true) then local dd=(d.Position-hr.Position).Magnitude; if dd<bd then bd=dd; b=d end end end; if b then pcall(function() hr.CFrame=b.CFrame end) end end end
end end)
task.spawn(function() while task.wait(0.3) do if State.SafeMode then local c=getChar(); if c then local h=c:FindFirstChildOfClass("Humanoid"); if h and h.Health>0 and h.Health<h.MaxHealth*0.25 then pcall(function() c.HumanoidRootPart.CFrame=CFrame.new(0,500,0) end) end end end end end)
task.spawn(function() while task.wait(2) do if State.FPSBoost then for _,d in ipairs(WS:GetDescendants()) do if d:IsA("ParticleEmitter") or d:IsA("Trail") or d:IsA("Smoke") or d:IsA("Fire") or d:IsA("Sparkles") then pcall(function() d.Enabled=false end) end end end end end)
task.spawn(function() while task.wait(0.3) do if State.RemoveHitVFX then for _,d in ipairs(WS:GetDescendants()) do if d:IsA("Decal") and (string.find(string.lower(d.Name),"hit",1,true) or string.find(string.lower(d.Name),"damage",1,true)) then pcall(function() d:Destroy() end) end end end end end)
task.spawn(function() while task.wait(0.5) do if State.AutoEcto then local e=findName("Ship Deckhand") or findName("Ship Engineer") or findName("Ship Steward") or findName("Ship Officer") or findName("Cursed Captain"); if e then attack(e) else local s=getSpawns("Ship Deckhand"); if #s>0 then local hr=getHRP(); if hr then local b,bd=nil,math.huge; for _,sp in ipairs(s) do local dd=(sp.Position-hr.Position).Magnitude; if dd<bd then bd=dd; b=sp end end; if b and bd>50 then tp(b.CFrame) end end end end end end end)
task.spawn(function() while task.wait(1) do if State.AutoCollectBone then local e=findName("Reborn Skeleton") or findName("Living Zombie") or findName("Demonic Soul"); if e then attack(e) else local s=getSpawns("Reborn Skeleton"); if #s>0 then local hr=getHRP(); if hr then local b,bd=nil,math.huge; for _,sp in ipairs(s) do local dd=(sp.Position-hr.Position).Magnitude; if dd<bd then bd=dd; b=sp end end; if b and bd>50 then tp(b.CFrame) end end end end end end end)
task.spawn(function() while task.wait(3) do if State.AutoPrayer then if dist(Vector3.new(-10171,138,6008))>30 then tp(CFrame.new(-10171,138,6008)) else pcall(function() invoke("gravestoneEvent",2); invoke("gravestoneEvent",2,true) end) end end end end)
task.spawn(function() while task.wait(0.05) do if State.AutoClick then local vp=WS.CurrentCamera and WS.CurrentCamera.ViewportSize or Vector2.new(400,300); pcall(function() VU:ClickButton1(Vector2.new(vp.X/2,vp.Y/2)) end) end end end)
task.spawn(function() while task.wait(0.5) do if State.AutoClickDetector then local hr=getHRP(); if hr then for _,d in ipairs(WS:GetDescendants()) do if d:IsA("ClickDetector") and d.Parent and d.Parent:IsA("BasePart") and (d.Parent.Position-hr.Position).Magnitude<50 then pcall(function() if fireclickdetector then fireclickdetector(d) end end) end end end end end end)
task.spawn(function() while task.wait(0.5) do if State.AutoPrompt then for _,d in ipairs(WS:GetDescendants()) do if d:IsA("ProximityPrompt") and d.Enabled then pcall(function() if fireproximityprompt then fireproximityprompt(d) end end) end end end end end)
task.spawn(function() while task.wait(1.5) do
if State.AutoEquipMelee and State.SelectedMelee~="" then equipSel(State.SelectedMelee) end
if State.AutoEquipSword and State.SelectedSword~="" then equipSel(State.SelectedSword) end
if State.AutoEquipGun and State.SelectedGun~="" then equipSel(State.SelectedGun) end
if State.AutoEquipFruit and State.SelectedEquipFruit~="" then equipSel(State.SelectedEquipFruit) end
if State.AutoEquipBestSword then local b=bestSword(); if b then local c=getChar(); if c then local h=c:FindFirstChildOfClass("Humanoid"); if h then pcall(function() h:EquipTool(b) end) end end end end
end end)
task.spawn(function() while task.wait(2) do if State.AutoStats then if tick()-(State._st or 0)>3 then State._st=tick(); invoke("AddPoint",State.AutoStatsType or "Melee",tonumber(State.AutoStatsAmount) or 1) end end end end)
pcall(function() LP.OnTeleport:Connect(function(s) if s==Enum.TeleportState.Failed and State.AutoRejoinDisconnect then task.wait(3); pcall(function() TS:Teleport(game.PlaceId,LP) end) end end) end)
local lchat=0
task.spawn(function() while task.wait(2) do if State.AutoChat and tick()-lchat>90 then lchat=tick(); pcall(function() local ce=RS:FindFirstChild("DefaultChatSystemChatEvents"); if ce then local s=ce:FindFirstChild("SayMessageRequest"); if s then s:FireServer(State.ChatMessage or "Củ Chuối Hub","All") end end end) end end end)
task.spawn(function() while task.wait(8) do
if State.AutoSaber then local ok,p=pcall(function() return invoke("ProQuestProgress") end); if ok and type(p)=="table" then if not p.UsedRelic then if dist(Vector3.new(-1404,30,5))>10 then tp(CFrame.new(-1404,30,5)) end; invoke("ProQuestProgress","GetCup") elseif p.UsedRelic and findName("Saber Expert") then attack(findName("Saber Expert")) end else local e=findName("Saber Expert"); if e then attack(e) end end end
if State.AutoPole then invoke("BuyPole","1") end
if State.AutoTushita then local n=findNPC("Tushita"); if n then tp(n.HumanoidRootPart.CFrame*CFrame.new(0,4,4)); task.wait(1) end; invoke("BuyTushita","1") end
if State.AutoYama then local n=findNPC("Yama"); if n then tp(n.HumanoidRootPart.CFrame*CFrame.new(0,4,4)); task.wait(1) end; invoke("BuyYama","1") end
if State.AutoCDK then local n=findNPC("Cursed Dual Katana"); if n then tp(n.HumanoidRootPart.CFrame*CFrame.new(0,4,4)); task.wait(1) end; invoke("CDKProgress","Check"); invoke("BuyCDK","1") end
end end)
task.spawn(function() while task.wait(8) do
if State.AutoSoulGuitar then local ok,p=pcall(function() return invoke("GuitarPuzzleProgress","Check") end); if ok and p then if not p.Swamp then if dist(Vector3.new(-10171,138,6008))>30 then tp(CFrame.new(-10171,138,6008)) else local e=findName("Living Zombie"); if e then attack(e) end end elseif not p.Gravestones then invoke("GuitarPuzzleProgress","Gravestones") elseif not p.Ghost then invoke("GuitarPuzzleProgress","Ghost") elseif not p.Trophies then invoke("GuitarPuzzleProgress","Trophies") elseif not p.Pipes then invoke("GuitarPuzzleProgress","Pipes") else invoke("soulGuitarBuy",true); invoke("soulGuitarBuy") end else local n=findNPC("Soul Guitar"); if n then tp(n.HumanoidRootPart.CFrame*CFrame.new(0,4,4)); task.wait(1) end; invoke("GuitarPuzzleProgress","Check") end end
if State.AutoTTK then local n=findNPC("True Triple Katana"); if n then tp(n.HumanoidRootPart.CFrame*CFrame.new(0,4,4)); task.wait(1) end; invoke("BuyTTK") end
if State.AutoYoruMini then local n=findNPC("Yoru"); if n then tp(n.HumanoidRootPart.CFrame*CFrame.new(0,4,4)); task.wait(1) end; invoke("BuyYoru") end
end end)
task.spawn(function() while task.wait(6) do
if State.AutoObsV2 then local n=findNPC("Observation V2"); if n then tp(n.HumanoidRootPart.CFrame*CFrame.new(0,4,4)); task.wait(1) end; invoke("KenTalk","Buy") end
if State.AutoRainbowHaki then local n=findNPC("Rainbow Haki"); if n then tp(n.HumanoidRootPart.CFrame*CFrame.new(0,4,4)); task.wait(1) end; invoke("BuyRainbowHaki") end
if State.AutoDojoHunter then local ok=pcall(function() invoke("DragonHunter","Check") end); if ok then invoke("DragonHunter","RequestQuest") end end
end end)
task.spawn(function() while task.wait(2) do if State.AutoBuyGuns then local n=findNPC("Arms Dealer") or findNPC("Weapon Dealer") or findNPC("Sword Dealer"); if n then tp(n.HumanoidRootPart.CFrame*CFrame.new(0,4,4)); task.wait(1) end; pcall(function() invoke("BuyItem","Pistol"); task.wait(0.3); invoke("BuyItem","Slingshot"); task.wait(0.3); invoke("BuyItem","Flintlock") end); State.AutoBuyGuns=false; log("Mua guns xong") end end end)

local function hop() pcall(function() local r=game:HttpGet("https://games.roblox.com/v1/games/"..game.PlaceId.."/servers/Public?sortOrder=Asc&limit=100"); local d=HS:JSONDecode(r); if d and d.data then for _,s in ipairs(d.data) do if s.playing and s.maxPlayers and s.playing<s.maxPlayers and s.id~=game.JobId then TS:TeleportToPlaceInstance(game.PlaceId,s.id,LP); return end end end end) end
local function hopLow(mx) mx=mx or 5; local ok,r=pcall(function() return game:HttpGet("https://games.roblox.com/v1/games/"..game.PlaceId.."/servers/Public?sortOrder=Asc&limit=100") end); if not ok then log("Không lấy được server list"); return end; local d=HS:JSONDecode(r); if d and d.data then for _,s in ipairs(d.data) do if s.playing and s.playing<=mx and s.id~=game.JobId then TS:TeleportToPlaceInstance(game.PlaceId,s.id,LP); return end end end; log("Không có server <"..mx) end
task.spawn(function() while task.wait(1) do if State.AutoHop then task.wait(tonumber(State.HopDelay) or 30)*60; hop() end end end)
local function isAdmin(p) if p==LP then return false end; local ok,r=pcall(function() return p:GetAttribute("IsAdmin") or p:GetAttribute("Admin") end); if ok and r then return true end; return string.find(string.lower(p.Name or ""),"admin",1,true) or string.find(string.lower(p.DisplayName or ""),"admin",1,true) end
task.spawn(function() while task.wait(2) do if State.AntiAdminHop then for _,p in ipairs(Players:GetPlayers()) do if isAdmin(p) then hop(); break end end end end end)

local esp=Instance.new("Folder"); esp.Name="CCHESP"; esp.Parent=WS
local eMap,eTh,pMap={},{},{}
local function espOK() if not esp.Parent then esp=Instance.new("Folder"); esp.Name="CCHESP"; esp.Parent=WS end end
local function addESP(m) if eMap[m] then return end; local h=m:FindFirstChild("HumanoidRootPart"); if not h then return end; espOK(); local b=Instance.new("BillboardGui"); b.Adornee=h; b.Size=UDim2.new(4,0,2,0); b.AlwaysOnTop=true; b.Parent=esp; local t=Instance.new("TextLabel"); t.Size=UDim2.new(1,0,1,0); t.BackgroundTransparency=1; t.TextColor3=Color3.fromRGB(255,220,80); t.Font=Enum.Font.GothamBold; t.TextSize=13; t.Parent=b; eMap[m]=b; table.insert(eTh,task.spawn(function() while State.ESP and b.Parent and m.Parent do local hm=m:FindFirstChildOfClass("Humanoid"); if hm and hm.Health>0 then t.Text=("%s\n%d HP"):format(m.Name,math.floor(hm.Health)) else t.Text="" end; task.wait(0.25) end end)) end
local function addPESP(p) if pMap[p] then return end; local h=p.Character and p.Character:FindFirstChild("HumanoidRootPart"); if not h then return end; espOK(); local b=Instance.new("BillboardGui"); b.Adornee=h; b.Size=UDim2.new(4,0,2,0); b.AlwaysOnTop=true; b.Parent=esp; local t=Instance.new("TextLabel"); t.Size=UDim2.new(1,0,1,0); t.BackgroundTransparency=1; t.TextColor3=Color3.fromRGB(80,220,255); t.Font=Enum.Font.GothamBold; t.TextSize=13; t.Parent=b; pMap[p]=b; table.insert(eTh,task.spawn(function() while State.ESPPlayer and b.Parent do if not p.Character or not p.Character:FindFirstChild("HumanoidRootPart") then break end; local hm=p.Character:FindFirstChildOfClass("Humanoid"); if hm then t.Text=("[P] %s\n%d HP"):format(p.Name,math.floor(hm.Health)) end; task.wait(0.3) end end)) end
local function clearESP() for _,b in pairs(eMap) do pcall(function() b:Destroy() end) end; for _,b in pairs(pMap) do pcall(function() b:Destroy() end) end; for _,t in ipairs(eTh) do pcall(function() task.cancel(t) end) end; eMap,eTh,pMap={},{},{} end
task.spawn(function() while task.wait(1) do
if State.ESP then for _,e in ipairs(getEnemies()) do addESP(e) end; for m,b in pairs(eMap) do if not m.Parent then pcall(function() b:Destroy() end); eMap[m]=nil end end elseif next(eMap) then clearESP() end
if State.ESPPlayer then for _,p in ipairs(Players:GetPlayers()) do if p~=LP and p.Character then addPESP(p) end end end
end end)

local function svStatus() local s={}; local wo=WS:FindFirstChild("_WorldOrigin"); local l=wo and wo:FindFirstChild("Locations"); s.Mirage=l and l:FindFirstChild("Mirage Island") and "✅" or "❌"; s.Prehistoric=l and l:FindFirstChild("Prehistoric Island") and "✅" or "❌"; s.Frozen=l and l:FindFirstChild("Frozen Dimension") and "✅" or "❌"; local m=WS:FindFirstChild("Map"); s.Kitsune=m and m:FindFirstChild("KitsuneIsland") and "✅" or "❌"; s.Elite=(findName("Diablo") or findName("Deandre") or findName("Urban")) and "✅" or "❌"; s.CakePrince=(findName("Cake Prince") or findName("Dough King")) and "✅" or "❌"; local tm=math.floor(WS.DistributedGameTime+0.5); s.Time=("%02d:%02d:%02d"):format(math.floor(tm/3600)%24,math.floor(tm/60)%60,tm%60); local moon="?"; pcall(function() local sk=game.Lighting:FindFirstChildOfClass("Sky"); if sk then local mt=sk.MoonTextureId or ""; if string.find(mt,"9709149431") then moon="Full Moon 🌕" elseif string.find(mt,"9709149052") then moon="Next Night" elseif string.find(mt,"9709143733") then moon="3/5" elseif string.find(mt,"9709150401") then moon="2/5" elseif string.find(mt,"9709149680") then moon="1/5" else moon="0/5" end end end); s.Moon=moon; return s end

local function getSavedKey() local k=getgenv().CCHKey; if k then return k end; pcall(function() if isfile and isfile("CCH_key.txt") then k=readfile("CCH_key.txt"); if k and k~="" then getgenv().CCHKey=k end end end); return k end
local function saveKey(k) getgenv().CCHKey=k; pcall(function() if writefile then writefile("CCH_key.txt",k) end end) end

local function safePg(timeout)
    local pg = LP:FindFirstChild("PlayerGui")
    if pg then return pg end
    local ok, res = pcall(function() return LP:WaitForChild("PlayerGui", timeout or 5) end)
    if ok and res then return res end
    return nil
end

-- ===== BANANA DRAWER =====
local function drawBanana(parent, size, zIndex)
    zIndex=zIndex or 1; size=size or 100
    local B=Instance.new("Frame"); B.Size=UDim2.new(0,size,0,size); B.BackgroundTransparency=1; B.ZIndex=zIndex; B.Parent=parent
    local function mk(sz,pos,col,rot,cR,tr)
        local f=Instance.new("Frame"); f.Size=sz; f.Position=pos; f.AnchorPoint=Vector2.new(0.5,0.5); f.BackgroundColor3=col; f.BackgroundTransparency=tr or 0; f.BorderSizePixel=0; f.Rotation=rot or 0; f.ZIndex=zIndex; f.Parent=B; if cR then Instance.new("UICorner",f).CornerRadius=cR end; return f
    end
    mk(UDim2.new(0.72,0,0.18,0),UDim2.new(0.53,3,0.62,3),Color3.fromRGB(0,0,0),20,UDim.new(0.5,0),0.78)
    local body=mk(UDim2.new(0.76,0,0.28,0),UDim2.new(0.5,0,0.5,0),Color3.fromRGB(255,230,60),20,UDim.new(0.5,0))
    local grad=Instance.new("UIGradient"); grad.Color=ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.fromRGB(255,250,150)),ColorSequenceKeypoint.new(0.4,Color3.fromRGB(255,230,70)),ColorSequenceKeypoint.new(1,Color3.fromRGB(230,190,30))}; grad.Rotation=90; grad.Parent=body
    mk(UDim2.new(0.62,0,0.06,0),UDim2.new(0.5,0,0.36,0),Color3.fromRGB(255,255,220),20,UDim.new(0.5,0),0.45)
    mk(UDim2.new(0.15,0,0.10,0),UDim2.new(0.13,0,0.34,0),Color3.fromRGB(100,70,30),20,UDim.new(0.4,0))
    mk(UDim2.new(0.10,0,0.08,0),UDim2.new(0.87,0,0.65,0),Color3.fromRGB(80,50,20),20,UDim.new(0.4,0))
    mk(UDim2.new(0.13,0,0.07,0),UDim2.new(0.20,0,0.27,0),Color3.fromRGB(80,170,60),-30,UDim.new(0.5,0))
    mk(UDim2.new(0.06,0,0.03,0),UDim2.new(0.19,0,0.26,0),Color3.fromRGB(140,220,100),-30,UDim.new(0.5,0),0.3)
    return B
end

-- ===== KEY SCREEN =====
local function buildKeyScreen(onSuccess)
    local pg = safePg(5)
    if not pg then warn("[CCH] Key screen: PlayerGui không tồn tại, không tạo được key screen"); return end
    local SG=Instance.new("ScreenGui"); SG.Name="CCHKey"; SG.ResetOnSpawn=false; SG.IgnoreGuiInset=true; SG.DisplayOrder=999; SG.Parent=pg

    local bw=Instance.new("Frame"); bw.Size=UDim2.new(0,140,0,140); bw.Position=UDim2.new(0.5,-70,0.5,-290); bw.BackgroundTransparency=1; bw.ZIndex=50; bw.Parent=SG
    local glow=Instance.new("Frame"); glow.Size=UDim2.new(1.35,0,1.35,0); glow.Position=UDim2.new(0.5,0,0.5,0); glow.AnchorPoint=Vector2.new(0.5,0.5); glow.BackgroundColor3=Color3.fromRGB(255,240,100); glow.BackgroundTransparency=0.7; glow.BorderSizePixel=0; glow.ZIndex=50; glow.Parent=bw; Instance.new("UICorner",glow).CornerRadius=UDim.new(1,0)
    drawBanana(bw,140,51)

    task.spawn(function() while bw.Parent do tw(bw,1.2,{Position=UDim2.new(0.5,-70,0.5,-300)},Enum.EasingStyle.Sine,Enum.EasingDirection.InOut); task.wait(1.2); if not bw.Parent then break end; tw(bw,1.2,{Position=UDim2.new(0.5,-70,0.5,-280)},Enum.EasingStyle.Sine,Enum.EasingDirection.InOut); task.wait(1.2) end end)
    task.spawn(function() while glow.Parent do tw(glow,2,{BackgroundTransparency=0.45}); task.wait(2); if not glow.Parent then break end; tw(glow,2,{BackgroundTransparency=0.75}); task.wait(2) end end)
    for i=1,6 do
        local sp=Instance.new("TextLabel"); sp.Size=UDim2.new(0,20,0,20); sp.Position=UDim2.new(math.random(0,100)/100,-10,math.random(0,100)/100,-10); sp.BackgroundTransparency=1; sp.Text="✨"; sp.TextSize=14; sp.ZIndex=52; sp.Parent=bw
        task.spawn(function() while sp.Parent do tw(sp,0.6,{TextTransparency=1}); task.wait(0.6); if not sp.Parent then break end; tw(sp,0.6,{TextTransparency=0}); task.wait(0.6+math.random()*2) end end)
    end

    local F=Instance.new("Frame"); F.Size=UDim2.new(0,380,0,240); F.Position=UDim2.new(0.5,-190,0.5,100); F.BackgroundColor3=Color3.fromRGB(255,245,200); F.BorderSizePixel=0; F.Parent=SG; Instance.new("UICorner",F).CornerRadius=UDim.new(0,18)
    local g1=Instance.new("UIStroke",F); g1.Color=Color3.fromRGB(230,190,60); g1.Thickness=6; g1.Transparency=0.6
    local g2=Instance.new("UIStroke",F); g2.Color=Color3.fromRGB(200,150,40); g2.Thickness=2; g2.Transparency=0.2
    local gr=Instance.new("UIGradient"); gr.Color=ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.fromRGB(255,250,190)),ColorSequenceKeypoint.new(0.5,Color3.fromRGB(255,230,130)),ColorSequenceKeypoint.new(1,Color3.fromRGB(220,235,150))}; gr.Rotation=35; gr.Parent=F

    local title=Instance.new("TextLabel"); title.Size=UDim2.new(1,0,0,40); title.Position=UDim2.new(0,0,0,14); title.BackgroundTransparency=1; title.Text="Củ Chuối Hub"; title.TextColor3=Color3.fromRGB(60,48,18); title.Font=Enum.Font.GothamBold; title.TextSize=26; title.Parent=F
    local tg=Instance.new("UIGradient"); tg.Color=ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.fromRGB(90,70,30)),ColorSequenceKeypoint.new(0.5,Color3.fromRGB(160,120,40)),ColorSequenceKeypoint.new(1,Color3.fromRGB(90,70,30))}; tg.Parent=title
    task.spawn(function() while title.Parent do tg.Offset=Vector2.new(-1,0); tw(tg,2.5,{Offset=Vector2.new(1,0)},Enum.EasingStyle.Linear); task.wait(2.5) end end)

    local sub=Instance.new("TextLabel"); sub.Size=UDim2.new(1,0,0,22); sub.Position=UDim2.new(0,0,0,58); sub.BackgroundTransparency=1; sub.Text="Nhập key để mở khóa Premium"; sub.TextColor3=Color3.fromRGB(100,80,40); sub.Font=Enum.Font.Gotham; sub.TextSize=12; sub.Parent=F

    local box=Instance.new("TextBox"); box.Size=UDim2.new(1,-50,0,42); box.Position=UDim2.new(0,25,0,92); box.BackgroundColor3=Color3.fromRGB(245,230,180); box.TextColor3=Color3.fromRGB(60,48,18); box.PlaceholderText="Nhập key..."; box.PlaceholderColor3=Color3.fromRGB(160,140,100); box.Font=Enum.Font.GothamMedium; box.TextSize=14; box.Text=""; box.ClearTextOnFocus=false; box.Parent=F; Instance.new("UICorner",box).CornerRadius=UDim.new(0,10); local bs=Instance.new("UIStroke",box); bs.Color=Color3.fromRGB(180,150,70); bs.Thickness=1.5

    local btn=Instance.new("TextButton"); btn.Size=UDim2.new(1,-50,0,44); btn.Position=UDim2.new(0,25,0,144); btn.BackgroundColor3=Color3.fromRGB(190,150,50); btn.Text="XÁC NHẬN"; btn.TextColor3=Color3.fromRGB(30,22,8); btn.Font=Enum.Font.GothamBold; btn.TextSize=15; btn.Parent=F; Instance.new("UICorner",btn).CornerRadius=UDim.new(0,12)

    local err=Instance.new("TextLabel"); err.Size=UDim2.new(1,-50,0,22); err.Position=UDim2.new(0,25,0,196); err.BackgroundTransparency=1; err.Text=""; err.TextColor3=Color3.fromRGB(200,50,50); err.Font=Enum.Font.GothamMedium; err.TextSize=12; err.Parent=F

    task.wait(0.2)
    tw(F,0.55,{Position=UDim2.new(0.5,-190,0.5,-130)},Enum.EasingStyle.Back)

    local function shake() local ox=F.Position.X.Offset; for i=1,6 do local d=(i%2==0) and 10 or -10; tw(F,0.04,{Position=UDim2.new(0.5,ox+d,0.5,-130)}); task.wait(0.04) end; tw(F,0.08,{Position=UDim2.new(0.5,ox,0.5,-130)}) end

    local function tryConfirm()
        local k=box.Text:gsub("%s+","")
        if k==PREMIUM_KEY then
            saveKey(k); err.Text="✅ Key hợp lệ!"; err.TextColor3=Color3.fromRGB(60,160,60); tw(btn,0.15,{BackgroundColor3=Color3.fromRGB(100,180,80)})
            task.wait(0.5)
            tw(F,0.4,{BackgroundTransparency=1}); tw(g1,0.4,{Transparency=1}); tw(g2,0.4,{Transparency=1}); tw(bw,0.4,{Position=UDim2.new(0.5,-70,0.5,-360)})
            pcall(function() for _,c in ipairs(SG:GetDescendants()) do if c:IsA("TextLabel") then tw(c,0.4,{TextTransparency=1}) elseif c:IsA("TextBox") then tw(c,0.4,{TextTransparency=1,BackgroundTransparency=1}) elseif c:IsA("TextButton") then tw(c,0.4,{TextTransparency=1,BackgroundTransparency=1}) elseif c:IsA("Frame") and c~=bw and c~=F and c~=glow then tw(c,0.4,{BackgroundTransparency=1}) end end end)
            task.wait(0.45); SG:Destroy()
            local ok, err2 = pcall(onSuccess)
            if not ok then
                warn("[CCH] Main UI failed after key: " .. tostring(err2))
                pcall(function()
                    local pg2 = safePg(3)
                    if not pg2 then return end
                    local fb = Instance.new("ScreenGui"); fb.Name="CCHKeyFail"
                    fb.ResetOnSpawn=false; fb.IgnoreGuiInset=true; fb.DisplayOrder=1000
                    fb.Parent = pg2
                    local f2 = Instance.new("Frame")
                    f2.Size=UDim2.new(0,340,0,180); f2.Position=UDim2.new(0.5,-170,0.5,-90)
                    f2.BackgroundColor3=Color3.fromRGB(255,220,180); f2.Parent=fb
                    Instance.new("UICorner",f2).CornerRadius=UDim.new(0,10)
                    local t2=Instance.new("TextLabel")
                    t2.Size=UDim2.new(1,-20,1,-20); t2.Position=UDim2.new(0,10,0,10)
                    t2.BackgroundTransparency=1
                    t2.Text="🍌 Key OK nhưng menu lỗi!\n\n" .. tostring(err2):sub(1,200)
                    t2.TextColor3=Color3.fromRGB(60,30,30); t2.Font=Enum.Font.GothamBold
                    t2.TextSize=12; t2.TextWrapped=true; t2.Parent=f2
                end)
            end
        else
            err.Text="❌ Key không đúng"; err.TextColor3=Color3.fromRGB(200,50,50); shake(); tw(btn,0.1,{BackgroundColor3=Color3.fromRGB(220,80,80)}); task.wait(0.2); tw(btn,0.2,{BackgroundColor3=Color3.fromRGB(190,150,50)})
        end
    end
    btn.MouseEnter:Connect(function() tw(btn,0.12,{BackgroundColor3=Color3.fromRGB(220,175,60)}) end)
    btn.MouseLeave:Connect(function() tw(btn,0.15,{BackgroundColor3=Color3.fromRGB(190,150,50)}) end)
    btn.MouseButton1Click:Connect(tryConfirm)
    box.FocusLost:Connect(function(e) if e then tryConfirm() end end)
end

-- ===== SERVER BROWSER =====
local function openSB()
    local pg = safePg(5)
    if not pg then return end
    local old=pg:FindFirstChild("CCHServerBrowser"); if old then old:Destroy() end
    local g=Instance.new("ScreenGui"); g.Name="CCHServerBrowser"; g.ResetOnSpawn=false; g.Parent=pg
    local f=Instance.new("Frame"); f.Size=UDim2.new(0,400,0,420); f.Position=UDim2.new(0.5,-200,0.5,-210); f.BackgroundColor3=Color3.fromRGB(255,245,200); f.BorderSizePixel=0; f.Parent=g; Instance.new("UICorner",f).CornerRadius=UDim.new(0,12); local s=Instance.new("UIStroke",f); s.Color=Color3.fromRGB(200,175,90); s.Thickness=2
    local t=Instance.new("TextLabel"); t.Size=UDim2.new(1,-80,0,32); t.Position=UDim2.new(0,10,0,6); t.BackgroundTransparency=1; t.Text="🍌 Server Browser"; t.TextColor3=Color3.fromRGB(60,48,18); t.Font=Enum.Font.GothamBold; t.TextSize=15; t.TextXAlignment=Enum.TextXAlignment.Left; t.Parent=f
    local rb=Instance.new("TextButton"); rb.Size=UDim2.new(0,60,0,26); rb.Position=UDim2.new(1,-96,0,8); rb.BackgroundColor3=Color3.fromRGB(180,140,40); rb.Text="Refresh"; rb.TextColor3=Color3.fromRGB(30,22,8); rb.Font=Enum.Font.GothamBold; rb.TextSize=11; rb.Parent=f; Instance.new("UICorner",rb).CornerRadius=UDim.new(0,6)
    local cb=Instance.new("TextButton"); cb.Size=UDim2.new(0,30,0,26); cb.Position=UDim2.new(1,-34,0,8); cb.BackgroundColor3=Color3.fromRGB(180,60,60); cb.Text="×"; cb.TextColor3=Color3.fromRGB(255,255,255); cb.Font=Enum.Font.GothamBold; cb.TextSize=16; cb.Parent=f; Instance.new("UICorner",cb).CornerRadius=UDim.new(0,6); cb.MouseButton1Click:Connect(function() g:Destroy() end)
    local sl=Instance.new("TextLabel"); sl.Size=UDim2.new(1,-20,0,20); sl.Position=UDim2.new(0,10,0,38); sl.BackgroundTransparency=1; sl.Text="Đang lấy..."; sl.TextColor3=Color3.fromRGB(120,100,50); sl.Font=Enum.Font.Gotham; sl.TextSize=11; sl.TextXAlignment=Enum.TextXAlignment.Left; sl.Parent=f
    local sc=Instance.new("ScrollingFrame"); sc.Size=UDim2.new(1,-20,1,-80); sc.Position=UDim2.new(0,10,0,62); sc.BackgroundColor3=Color3.fromRGB(70,55,20); sc.BackgroundTransparency=0.5; sc.BorderSizePixel=0; sc.CanvasSize=UDim2.new(); sc.AutomaticCanvasSize=Enum.AutomaticSize.Y; sc.ScrollBarThickness=3; sc.Parent=f; Instance.new("UICorner",sc).CornerRadius=UDim.new(0,8); local lay=Instance.new("UIListLayout",sc); lay.Padding=UDim.new(0,4); lay.SortOrder=Enum.SortOrder.LayoutOrder
    local function load()
        for _,c in ipairs(sc:GetChildren()) do if c:IsA("TextButton") then c:Destroy() end end
        sl.Text="Đang tải..."
        task.spawn(function()
            local ok,r=pcall(function() return game:HttpGet("https://games.roblox.com/v1/games/"..game.PlaceId.."/servers/Public?sortOrder=Asc&limit=100") end)
            if not ok then sl.Text="Lỗi server list"; return end
            local ok2,d=pcall(function() return HS:JSONDecode(r) end)
            if not ok2 or not d or not d.data then sl.Text="Parse lỗi"; return end
            local cnt=0
            for _,srv in ipairs(d.data) do
                if srv.id and srv.id~=game.JobId then
                    cnt=cnt+1
                    local row=Instance.new("TextButton"); row.Size=UDim2.new(1,-8,0,40); row.BackgroundColor3=Color3.fromRGB(180,140,40); row.Text=""; row.Parent=sc; Instance.new("UICorner",row).CornerRadius=UDim.new(0,6)
                    local inf=Instance.new("TextLabel"); inf.Size=UDim2.new(1,-10,1,0); inf.Position=UDim2.new(0,5,0,0); inf.BackgroundTransparency=1; inf.Text=("JobId: %s\n👥 %d/%d  📶 %dms"):format(string.sub(tostring(srv.id),1,12),srv.playing or 0,srv.maxPlayers or 0,srv.ping or 0); inf.TextColor3=Color3.fromRGB(30,22,8); inf.Font=Enum.Font.Gotham; inf.TextSize=11; inf.TextXAlignment=Enum.TextXAlignment.Left; inf.TextYAlignment=Enum.TextYAlignment.Center; inf.Parent=row
                    row.MouseButton1Click:Connect(function() pcall(function() TS:TeleportToPlaceInstance(game.PlaceId,srv.id,LP) end) end)
                end
            end
            sl.Text=("Đã tải %d server"):format(cnt)
        end)
    end
    rb.MouseButton1Click:Connect(load); load()
end

-- ===== MAIN UI =====
local function buildMainUI()
    local uiOK,uiErr=pcall(function()
        local pg=safePg(5)
        if not pg then warn("[CCH] Main UI: PlayerGui không tồn tại"); return end
        local SG=Instance.new("ScreenGui"); SG.Name="CCHubGUI"; SG.ResetOnSpawn=false; SG.IgnoreGuiInset=true; SG.ZIndexBehavior=Enum.ZIndexBehavior.Sibling; SG.Parent=pg; getgenv().CCHGui=SG
        local M=Instance.new("Frame"); M.Size=UDim2.new(0.88,0,0.82,0); M.Position=UDim2.new(0.06,0,-0.9,0); M.BackgroundColor3=Color3.fromRGB(255,245,200); M.BackgroundTransparency=1; M.BorderSizePixel=0; M.ClipsDescendants=true; M.Parent=SG; Instance.new("UICorner",M).CornerRadius=UDim.new(0,16); local ms=Instance.new("UIStroke",M); ms.Color=Color3.fromRGB(200,175,90); ms.Thickness=2
        if BG_ASSET_ID~="" then local b=Instance.new("ImageLabel"); b.Size=UDim2.new(1,0,1,0); b.BackgroundTransparency=1; b.Image="rbxassetid://"..BG_ASSET_ID; b.ScaleType=Enum.ScaleType.Crop; b.ZIndex=1; b.Parent=M
        else local b=Instance.new("Frame"); b.Size=UDim2.new(1,0,1,0); b.BorderSizePixel=0; b.ZIndex=1; b.Parent=M; local gr=Instance.new("UIGradient"); gr.Color=ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.fromRGB(255,250,180)),ColorSequenceKeypoint.new(0.55,Color3.fromRGB(255,225,100)),ColorSequenceKeypoint.new(1,Color3.fromRGB(180,230,150))}; gr.Rotation=45; gr.Parent=b; for i=1,5 do local cl=Instance.new("Frame"); cl.Size=UDim2.new(0.18+i*0.02,0,0.08,0); cl.Position=UDim2.new(0.1+i*0.15,0,0.05+(i%2)*0.12,0); cl.BackgroundColor3=Color3.fromRGB(255,255,255); cl.BackgroundTransparency=0.25; cl.BorderSizePixel=0; cl.ZIndex=2; cl.Parent=b; Instance.new("UICorner",cl).CornerRadius=UDim.new(1,0) end end

        local Gl=Instance.new("Frame"); Gl.Size=UDim2.new(1,0,1,0); Gl.BackgroundColor3=Color3.fromRGB(25,22,12); Gl.BackgroundTransparency=1; Gl.BorderSizePixel=0; Gl.ZIndex=5; Gl.Parent=M
        local WSf=Instance.new("Frame"); WSf.Size=UDim2.new(1,0,1,0); WSf.BackgroundColor3=Color3.fromRGB(255,255,255); WSf.BackgroundTransparency=1; WSf.BorderSizePixel=0; WSf.ZIndex=8; WSf.Visible=false; WSf.Parent=M
        local BSf=Instance.new("Frame"); BSf.Size=UDim2.new(1,0,1,0); BSf.BackgroundColor3=Color3.fromRGB(0,0,0); BSf.BackgroundTransparency=1; BSf.BorderSizePixel=0; BSf.ZIndex=9; BSf.Visible=false; BSf.Parent=M

        local TH,SW=44,128
        local TB=Instance.new("Frame"); TB.Size=UDim2.new(1,0,0,TH); TB.BackgroundColor3=Color3.fromRGB(60,48,18); TB.BackgroundTransparency=0.15; TB.BorderSizePixel=0; TB.ZIndex=10; TB.Parent=M
        local bnT=drawBanana(TB,36,11); bnT.Position=UDim2.new(0,4,0,4)
        local Ti=Instance.new("TextLabel"); Ti.Size=UDim2.new(1,-130,1,0); Ti.Position=UDim2.new(0,46,0,0); Ti.BackgroundTransparency=1; Ti.Text="Củ Chuối Hub v22 | m53_"; Ti.TextColor3=Color3.fromRGB(255,240,170); Ti.Font=Enum.Font.GothamBold; Ti.TextSize=15; Ti.TextXAlignment=Enum.TextXAlignment.Left; Ti.Active=false; Ti.ZIndex=11; Ti.Parent=TB
        local tg2=Instance.new("UIGradient"); tg2.Color=ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.fromRGB(255,240,170)),ColorSequenceKeypoint.new(0.5,Color3.fromRGB(200,180,100)),ColorSequenceKeypoint.new(1,Color3.fromRGB(255,240,170))}; tg2.Parent=Ti
        task.spawn(function() while Ti.Parent do tg2.Offset=Vector2.new(-1,0); tw(tg2,3,{Offset=Vector2.new(1,0)},Enum.EasingStyle.Linear); task.wait(3) end end)
        local Mn=Instance.new("TextButton"); Mn.Size=UDim2.new(0,34,0,34); Mn.Position=UDim2.new(1,-80,0,5); Mn.BackgroundColor3=Color3.fromRGB(120,100,30); Mn.Text="—"; Mn.TextColor3=Color3.fromRGB(255,245,190); Mn.Font=Enum.Font.GothamBold; Mn.TextSize=18; Mn.ZIndex=12; Mn.Parent=TB; Instance.new("UICorner",Mn).CornerRadius=UDim.new(0,8); addHover(Mn,Color3.fromRGB(120,100,30),Color3.fromRGB(160,130,45))
        local Cb=Instance.new("TextButton"); Cb.Size=UDim2.new(0,34,0,34); Cb.Position=UDim2.new(1,-40,0,5); Cb.BackgroundColor3=Color3.fromRGB(180,60,60); Cb.Text="×"; Cb.TextColor3=Color3.fromRGB(255,255,255); Cb.Font=Enum.Font.GothamBold; Cb.TextSize=20; Cb.ZIndex=12; Cb.Parent=TB; Instance.new("UICorner",Cb).CornerRadius=UDim.new(0,8); addHover(Cb,Color3.fromRGB(180,60,60),Color3.fromRGB(220,80,80))

        local dr,di,ds,sp
        TB.InputBegan:Connect(function(inp) if inp.UserInputType==Enum.UserInputType.MouseButton1 or inp.UserInputType==Enum.UserInputType.Touch then dr=true; ds=inp.Position; sp=M.Position; inp.Changed:Connect(function() if inp.UserInputState==Enum.UserInputState.End then dr=false end end) end end)
        TB.InputChanged:Connect(function(inp) if inp.UserInputType==Enum.UserInputType.MouseMovement or inp.UserInputType==Enum.UserInputType.Touch then di=inp end end)
        UIS.InputChanged:Connect(function(inp) if dr and inp==di then local d=inp.Position-ds; M.Position=UDim2.new(sp.X.Scale,sp.X.Offset+d.X,sp.Y.Scale,sp.Y.Offset+d.Y) end end)

        local orig,mn=M.Size,false
        Mn.MouseButton1Click:Connect(function() mn=not mn; tw(M,0.25,mn and {Size=UDim2.new(0,260,0,TH)} or {Size=orig},Enum.EasingStyle.Back) end)

        local Sb=Instance.new("ScrollingFrame"); Sb.Size=UDim2.new(0,SW,1,-TH); Sb.Position=UDim2.new(0,0,0,TH); Sb.BackgroundColor3=Color3.fromRGB(35,28,10); Sb.BackgroundTransparency=0.25; Sb.BorderSizePixel=0; Sb.ScrollBarThickness=2; Sb.AutomaticCanvasSize=Enum.AutomaticSize.Y; Sb.CanvasSize=UDim2.new(); Sb.ZIndex=10; Sb.Parent=M; local sll=Instance.new("UIListLayout",Sb); sll.Padding=UDim.new(0,4); sll.SortOrder=Enum.SortOrder.LayoutOrder; local spp=Instance.new("UIPadding",Sb); spp.PaddingTop=UDim.new(0,8); spp.PaddingLeft=UDim.new(0,8); spp.PaddingRight=UDim.new(0,8)
        local Ct=Instance.new("ScrollingFrame"); Ct.Size=UDim2.new(1,-SW-8,1,-TH-10); Ct.Position=UDim2.new(0,SW+6,0,TH+6); Ct.BackgroundTransparency=1; Ct.BorderSizePixel=0; Ct.ScrollBarThickness=3; Ct.AutomaticCanvasSize=Enum.AutomaticSize.Y; Ct.CanvasSize=UDim2.new(); Ct.ZIndex=10; Ct.Parent=M; local ctl=Instance.new("UIListLayout",Ct); ctl.Padding=UDim.new(0,8); ctl.SortOrder=Enum.SortOrder.LayoutOrder

        local Pg,PB,switching={},{},false
        local function openTab(n)
            if switching then return end; switching=true
            task.spawn(function()
                local ov=Instance.new("Frame"); ov.Size=UDim2.new(1,-SW-14,1,-TH-16); ov.Position=UDim2.new(0,SW+6,0,TH+6); ov.BackgroundColor3=Color3.fromRGB(25,22,12); ov.BackgroundTransparency=1; ov.BorderSizePixel=0; ov.ZIndex=100; ov.Parent=M
                tw(ov,0.08,{BackgroundTransparency=0}); task.wait(0.08)
                for k,p in pairs(Pg) do p.Visible=(k==n) end
                for k,b in pairs(PB) do tw(b,0.15,{BackgroundColor3=(k==n) and Color3.fromRGB(230,190,60) or Color3.fromRGB(60,48,18)}) end
                Ct.CanvasPosition=Vector2.new(0,0)
                tw(ov,0.18,{BackgroundTransparency=1}); task.wait(0.22); ov:Destroy(); switching=false
            end)
        end

        local function page(n)
            local b=Instance.new("TextButton"); b.Size=UDim2.new(1,0,0,22); b.BackgroundColor3=Color3.fromRGB(60,48,18); b.Text=n; b.TextColor3=Color3.fromRGB(255,245,200); b.Font=Enum.Font.GothamMedium; b.TextSize=10; b.TextXAlignment=Enum.TextXAlignment.Left; b.Parent=Sb; Instance.new("UICorner",b).CornerRadius=UDim.new(0,8); local pp=Instance.new("UIPadding",b); pp.PaddingLeft=UDim.new(0,8)
            local p=Instance.new("Frame"); p.Size=UDim2.new(1,-6,0,0); p.AutomaticSize=Enum.AutomaticSize.Y; p.BackgroundTransparency=1; p.Visible=false; p.Parent=Ct; local ll=Instance.new("UIListLayout",p); ll.Padding=UDim.new(0,6); ll.SortOrder=Enum.SortOrder.LayoutOrder
            Pg[n]=p; PB[n]=b
            b.MouseButton1Click:Connect(function() openTab(n) end)
            b.MouseEnter:Connect(function() if not Pg[n].Visible then tw(b,0.12,{BackgroundColor3=Color3.fromRGB(85,65,25)}) end end)
            b.MouseLeave:Connect(function() tw(b,0.15,{BackgroundColor3=Pg[n].Visible and Color3.fromRGB(230,190,60) or Color3.fromRGB(60,48,18)}) end)
            return p
        end

        local function sec(p,t)
            local c=Instance.new("Frame"); c.Size=UDim2.new(1,0,0,0); c.AutomaticSize=Enum.AutomaticSize.Y; c.BackgroundColor3=Color3.fromRGB(45,35,12); c.BackgroundTransparency=0.15; c.Parent=p; Instance.new("UICorner",c).CornerRadius=UDim.new(0,10); local s=Instance.new("UIStroke",c); s.Color=Color3.fromRGB(230,190,60); s.Transparency=0.5; local pad=Instance.new("UIPadding",c); pad.PaddingTop=UDim.new(0,6); pad.PaddingBottom=UDim.new(0,6); pad.PaddingLeft=UDim.new(0,10); pad.PaddingRight=UDim.new(0,10); local ll=Instance.new("UIListLayout",c); ll.Padding=UDim.new(0,4); ll.SortOrder=Enum.SortOrder.LayoutOrder
            local h=Instance.new("TextLabel"); h.Size=UDim2.new(1,0,0,20); h.BackgroundTransparency=1; h.Text="🍌 "..t; h.TextColor3=Color3.fromRGB(255,225,110); h.Font=Enum.Font.GothamBold; h.TextSize=13; h.TextXAlignment=Enum.TextXAlignment.Left; h.Active=false; h.Parent=c; return c
        end

        local function tgl(c,l,k)
            local r=Instance.new("TextButton"); r.Size=UDim2.new(1,0,0,20); r.BackgroundTransparency=1; r.Text=""; r.AutoButtonColor=false; r.Parent=c
            local lb=Instance.new("TextLabel"); lb.Size=UDim2.new(1,-56,1,0); lb.BackgroundTransparency=1; lb.Text=l; lb.TextColor3=Color3.fromRGB(255,248,215); lb.Font=Enum.Font.Gotham; lb.TextSize=10; lb.TextXAlignment=Enum.TextXAlignment.Left; lb.Active=false; lb.Parent=r
            local sw=Instance.new("Frame"); sw.Size=UDim2.new(0,40,0,20); sw.Position=UDim2.new(1,-42,0.5,-10); sw.BackgroundColor3=State[k] and Color3.fromRGB(230,190,60) or Color3.fromRGB(80,68,40); sw.Parent=r; Instance.new("UICorner",sw).CornerRadius=UDim.new(1,0)
            local kn=Instance.new("Frame"); kn.Size=UDim2.new(0,16,0,16); kn.Position=State[k] and UDim2.new(1,-18,0.5,-8) or UDim2.new(0,3,0.5,-8); kn.BackgroundColor3=Color3.fromRGB(255,255,255); kn.Parent=sw; Instance.new("UICorner",kn).CornerRadius=UDim.new(1,0)
            r.MouseButton1Click:Connect(function() State[k]=not State[k]; tw(kn,0.15,{Position=State[k] and UDim2.new(1,-18,0.5,-8) or UDim2.new(0,3,0.5,-8)}); tw(sw,0.15,{BackgroundColor3=State[k] and Color3.fromRGB(230,190,60) or Color3.fromRGB(80,68,40)}); log(l..": "..(State[k] and "ON" or "OFF")) end)
            r.MouseEnter:Connect(function() tw(sw,0.1,{BackgroundColor3=State[k] and Color3.fromRGB(255,210,80) or Color3.fromRGB(100,85,50)}) end)
            r.MouseLeave:Connect(function() tw(sw,0.15,{BackgroundColor3=State[k] and Color3.fromRGB(230,190,60) or Color3.fromRGB(80,68,40)}) end)
        end

        local function cyc(c,l,vs,k,fmt)
            local i=1; local cur=State[k]; for j,v in ipairs(vs) do if type(v)=="number" and type(cur)=="number" then if math.abs(v-cur)<0.0001 then i=j break end elseif tostring(v)==tostring(cur) then i=j break end end end; State[k]=vs[i]
            local r=Instance.new("Frame"); r.Size=UDim2.new(1,0,0,20); r.BackgroundTransparency=1; r.Parent=c
            local lb=Instance.new("TextLabel"); lb.Size=UDim2.new(0.5,0,1,0); lb.BackgroundTransparency=1; lb.Text=l; lb.TextColor3=Color3.fromRGB(255,248,215); lb.Font=Enum.Font.Gotham; lb.TextSize=10; lb.TextXAlignment=Enum.TextXAlignment.Left; lb.Active=false; lb.Parent=r
            local vb=Instance.new("TextButton"); vb.Size=UDim2.new(0.48,0,0,18); vb.Position=UDim2.new(0.52,0,0,1); vb.BackgroundColor3=Color3.fromRGB(70,55,20); vb.TextColor3=Color3.fromRGB(255,225,120); vb.Font=Enum.Font.GothamMedium; vb.TextSize=10; vb.Text=fmt and fmt(State[k]) or tostring(State[k]); vb.Parent=r; Instance.new("UICorner",vb).CornerRadius=UDim.new(0,6)
            addHover(vb,Color3.fromRGB(70,55,20),Color3.fromRGB(110,85,35))
            vb.MouseButton1Click:Connect(function() i=i%#vs+1; State[k]=vs[i]; tw(vb,0.1,{TextTransparency=0.5}); task.wait(0.05); vb.Text=fmt and fmt(State[k]) or tostring(State[k]); tw(vb,0.15,{TextTransparency=0}); log(l.." = "..tostring(State[k])) end)
        end

        local function btn(c,l,fn) local b=Instance.new("TextButton"); b.Size=UDim2.new(1,0,0,20); b.BackgroundColor3=Color3.fromRGB(180,140,40); b.Text=l; b.TextColor3=Color3.fromRGB(30,22,8); b.Font=Enum.Font.GothamBold; b.TextSize=10; b.Parent=c; Instance.new("UICorner",b).CornerRadius=UDim.new(0,8); addHover(b,Color3.fromRGB(180,140,40),Color3.fromRGB(210,170,55)); b.MouseButton1Click:Connect(function() local ok,e=pcall(fn); if not ok then log("Button "..l.." lỗi: "..tostring(e)) end end) end
        local function txt(c,ph,k) local b=Instance.new("TextBox"); b.Size=UDim2.new(1,0,0,18); b.BackgroundColor3=Color3.fromRGB(70,55,20); b.TextColor3=Color3.fromRGB(255,225,120); b.Text=State[k] or ""; b.PlaceholderText=ph; b.PlaceholderColor3=Color3.fromRGB(150,130,80); b.Font=Enum.Font.Gotham; b.TextSize=10; b.Parent=c; Instance.new("UICorner",b).CornerRadius=UDim.new(0,6); b.FocusLost:Connect(function() State[k]=b.Text end) end

        local pF=page("Farming")
        local sF=sec(pF,"Auto Farm"); tgl(sF,"Auto Farm Level","AutoFarmLevel"); tgl(sF,"Auto Collect Chest","AutoFarmChest"); tgl(sF,"Auto Farm Boss","AutoBoss"); cyc(sF,"Select Boss",ALL_BOSSES,"SelectedBoss")
        local sFM=sec(pF,"Mob Farm"); cyc(sFM,"Select Mob",ALL_MOBS,"SelectedMob"); tgl(sFM,"Auto Farm Selected Mob","AutoMobFarm")
        local sMat=sec(pF,"Material & Bone"); tgl(sMat,"Auto Farm Material","AutoMaterial"); cyc(sMat,"Select Material",ALL_MOBS,"SelectedMaterial"); tgl(sMat,"Auto Farm Bone","AutoBone"); tgl(sMat,"Auto Collect Bone (TP)","AutoCollectBone"); tgl(sMat,"Auto Elite Hunter","AutoElite"); tgl(sMat,"Auto Katakuri","AutoKatakuri"); tgl(sMat,"Auto Tyrant","AutoTyrant"); tgl(sMat,"Auto Ectoplasm (Sea 3)","AutoEcto")
        local sCl=sec(pF,"Collect & Sea"); tgl(sCl,"Auto Collect Berry","AutoCollectBerry"); tgl(sCl,"Auto Collect Egg","AutoCollectEgg"); tgl(sCl,"Auto Prayer Gravestone","AutoPrayer"); tgl(sCl,"Auto Sea 2 (Dressrosa)","AutoSea2"); tgl(sCl,"Auto Sea 3 (Zou)","AutoSea3")

        local pB=page("Bosses")
        local sB1=sec(pB,"Dynamic Boss"); cyc(sB1,"Select Any Boss",ALL_BOSSES,"SelectedDynamicBoss"); tgl(sB1,"Auto Attack Selected Boss","AutoDynamicBoss")
        local sB2=sec(pB,"Boss Summon + Attack"); tgl(sB2,"Auto Darkbeard (Attack)","AutoDarkbeard"); tgl(sB2,"Auto Summon Darkbeard","AutoSummonDB"); tgl(sB2,"Auto Rip Indra (Attack)","AutoRipIndra"); tgl(sB2,"Auto Summon Rip Indra","AutoSummonRI"); tgl(sB2,"Auto Soul Reaper (Attack)","AutoSoulReaper"); tgl(sB2,"Auto Summon Soul Reaper","AutoSummonSR")

        local pS=page("Status")
        local stS=sec(pS,"Server Status")
        local statusLabel=Instance.new("TextLabel"); statusLabel.Size=UDim2.new(1,0,0,200); statusLabel.BackgroundColor3=Color3.fromRGB(25,20,8); statusLabel.BackgroundTransparency=0.3; statusLabel.Text="Loading..."; statusLabel.TextColor3=Color3.fromRGB(200,255,180); statusLabel.Font=Enum.Font.Code; statusLabel.TextSize=11; statusLabel.TextWrapped=true; statusLabel.TextXAlignment=Enum.TextXAlignment.Left; statusLabel.TextYAlignment=Enum.TextYAlignment.Top; statusLabel.Active=false; statusLabel.Parent=stS; Instance.new("UICorner",statusLabel).CornerRadius=UDim.new(0,6)
        task.spawn(function() while task.wait(3) do pcall(function() local s=svStatus(); statusLabel.Text=("⏱ %s\n🌕 %s\n🏝 Mirage: %s\n🦖 Prehistoric: %s\n❄ Frozen: %s\n🦊 Kitsune: %s\n👹 Elite: %s\n🎂 Cake Prince: %s\n👥 Players: %d\n📶 Ping: %dms"):format(s.Time,s.Moon,s.Mirage,s.Prehistoric,s.Frozen,s.Kitsune,s.Elite,s.CakePrince,#Players:GetPlayers(),math.floor(LP:GetNetworkPing()*1000)) end) end end)

        local pA=page("Aura")
        local sA=sec(pA,"Kill Aura"); tgl(sA,"Kill Aura","KillAura"); cyc(sA,"Range",{20,30,50,80,120,200},"KillAuraRange"); tgl(sA,"Bring Mob","BringMob"); tgl(sA,"Skill Spam (Melee)","SkillSpam"); tgl(sA,"Fruit Skill Spam","AutoFruitSkill"); tgl(sA,"Auto Dodge","AutoDodge"); tgl(sA,"Auto Equip Best Sword","AutoEquipBestSword")

        local pQ=page("Quests")
        local sQ=sec(pQ,"Quest Automation"); tgl(sQ,"Auto Accept Quest","AutoQuest"); cyc(sQ,"Quest Level",{1,15,30,60,90,120,150,200,300,600,900,1200},"QuestLevel"); btn(sQ,"Force Accept Now",function() invoke("StartQuest","Level",tonumber(State.QuestLevel) or 1); log("StartQuest gửi đi") end)
        local sQ2=sec(pQ,"Redeem Codes"); btn(sQ2,"Redeem All Codes",function() local cs={"EASTEREXP","BANEXPLOIT","NOMOREHACKS","WildDares","BossBuild","GetPranked","EARN_FRUITS","Sub2UncleKizaru","FIGHT4FRUIT","kittgaming","TRIPLEABUSE","Sub2CaptainMaui","Sub2Fer999","Enyu_is_Pro","Magicbus","JCWK","Starcodeheo","Bluxxy","SUB2GAMERROBOT_EXP1","Sub2NoobMaster123","Sub2Daigrock","Axiore","TantaiGaming","StrawHatMaine","Sub2OfficialNoobie","TheGreatAce","SEATROLLIN","24NOADMIN","ADMIN_TROLL","NEWTROLL","SECRET_ADMIN","staffbattle","NOEXPLOIT","NOOB2ADMIN","CODESLIDE","fruitconcepts"}; for _,c in ipairs(cs) do pcall(function() Redeem:InvokeServer(c) end); task.wait(0.3) end; log("Đã redeem "..#cs) end)

        local pC=page("Combat")
        local sC=sec(pC,"Combat"); tgl(sC,"Fast Attack","FastAttack"); tgl(sC,"Auto Haki (Buso + Ken)","AutoHaki"); tgl(sC,"Auto Train","AutoTrain"); cyc(sC,"Attack Delay",{0.05,0.08,0.1,0.12,0.15,0.2,0.3,0.5},"AttackDelay",function(v) return tostring(v).."s" end)
        local sC2=sec(pC,"Survival"); tgl(sC2,"Safe Mode (TP khi HP thấp)","SafeMode"); tgl(sC2,"Anti AFK","AutoAFK")
        local sC3=sec(pC,"Auto Stats"); tgl(sC3,"Auto Allocate Stats","AutoStats"); cyc(sC3,"Stat Type",{"Melee","Defense","Sword","Gun","Demon Fruit"},"AutoStatsType"); cyc(sC3,"Points per call",{1,2,5,10,20},"AutoStatsAmount")

        local pE=page("Equipment")
        local sE1=sec(pE,"Auto Equip Melee"); cyc(sE1,"Select Melee",ALL_MELEE,"SelectedMelee"); tgl(sE1,"Auto Equip Selected Melee","AutoEquipMelee")
        local sE2=sec(pE,"Auto Equip Sword"); cyc(sE2,"Select Sword",ALL_SWORD,"SelectedSword"); tgl(sE2,"Auto Equip Selected Sword","AutoEquipSword")
        local sE3=sec(pE,"Auto Equip Gun"); cyc(sE3,"Select Gun",ALL_GUN,"SelectedGun"); tgl(sE3,"Auto Equip Selected Gun","AutoEquipGun")
        local sE4=sec(pE,"Auto Equip Fruit"); cyc(sE4,"Select Fruit",FRUITS,"SelectedEquipFruit"); tgl(sE4,"Auto Equip Selected Fruit","AutoEquipFruit")

        local pEv=page("Events")
        local sEv=sec(pEv,"World Events"); tgl(sEv,"Auto Kitsune Island","AutoKitsune"); tgl(sEv,"Auto Mirage Island","AutoMirage"); tgl(sEv,"Auto Prehistoric Island","AutoPrehistoric"); tgl(sEv,"Auto Frozen Dimension","AutoFrozen")
        local sEv2=sec(pEv,"Boss Events"); tgl(sEv2,"Auto Farm Cake Prince","AutoCakePrince"); tgl(sEv2,"Auto Summon Cake Prince","AutoSummonCP"); tgl(sEv2,"Auto Farm Dough King","AutoDoughKing")

        local pSe=page("Sea Events")
        local sSe=sec(pSe,"Sea Events"); tgl(sSe,"Auto Sea Beast + Terror Shark","AutoSeaBeast"); tgl(sSe,"Auto Terror Shark","AutoTerrorShark"); tgl(sSe,"Auto Leviathan","AutoLeviathan")

        local pR=page("Raids")
        local sR=sec(pR,"Raids"); tgl(sR,"Auto Factory Raid","AutoFactoryRaid"); tgl(sR,"Auto Pirate Raid","AutoPirateRaid"); tgl(sR,"Auto Full Raid","AutoFullRaid"); btn(sR,"Force Start Raid",function() invoke("RaidsNpc","Start"); log("RaidsNpc Start") end)

        local pRa=page("Race")
        local sRa=sec(pRa,"Race V3/V4"); tgl(sRa,"Auto Race V3 (Ability)","AutoRaceV3"); tgl(sRa,"Auto Race V4 (Trial)","AutoRaceV4"); tgl(sRa,"Auto Upgrade V2-V3","AutoRaceV2V3"); tgl(sRa,"Auto Train V4","AutoRaceTrainV4"); tgl(sRa,"Auto Trial V4","AutoRaceTrialV4"); btn(sRa,"Force Race V4 Trial",function() invoke("RaceV4Progress","StartTrial"); log("RaceV4 StartTrial") end); btn(sRa,"Check Race Upgrade",function() invoke("UpgradeRace","Check"); log("UpgradeRace Check") end)

        local pFr=page("Fruit")
        local sFr=sec(pFr,"Fruit Sniper"); tgl(sFr,"Auto Fruit Sniper","AutoFruitSniper"); cyc(sFr,"Target Fruit",FRUITS,"SelectedFruit")
        local sFr2=sec(pFr,"Inventory Actions"); tgl(sFr2,"Auto Store Fruit (selected)","AutoStoreFruit"); cyc(sFr2,"Fruit to Store / Equip / Eat / Drop",FRUITS,"SelectedStoreFruit"); btn(sFr2,"Equip Selected Fruit",function() local f=findFruitBP(State.SelectedStoreFruit); if f then local c=getChar(); if c then local h=c:FindFirstChildOfClass("Humanoid"); if h then pcall(function() h:EquipTool(f) end); log("Equip "..f.Name) end end else log("Không tìm thấy") end end); btn(sFr2,"Eat Selected Fruit",function() local f=findFruitBP(State.SelectedStoreFruit); if f then local c=getChar(); if c then local h=c:FindFirstChildOfClass("Humanoid"); if h then pcall(function() h:EquipTool(f) end); task.wait(0.5); pcall(function() f:Activate() end); log("Eat "..f.Name) end end else log("Không tìm thấy") end end); btn(sFr2,"Store All Fruits",function() local n=0; for _,t in ipairs(LP.Backpack:GetChildren()) do if t:IsA("Tool") then local o=t:GetAttribute("OriginalName"); if o and o~="" then pcall(function() invoke("StoreFruit",o) end); n=n+1; task.wait(0.3) end end end; log("Store "..n.." fruit") end); tgl(sFr2,"Auto Drop Fruit","AutoDropFruit"); tgl(sFr2,"Auto Awaken Fruit (30s)","AutoAwakenFruit"); tgl(sFr2,"Auto Random Fruit (60s)","AutoRandomFruit")
        local sFr3=sec(pFr,"Fruit Finder"); tgl(sFr3,"Auto Fruit Finder (far)","AutoFruitFinder"); tgl(sFr3,"Auto Pickup Nearby Fruit (near)","AutoPickupFruit")
        local sFr4=sec(pFr,"Fruit Shop UI"); btn(sFr4,"Open Fruit Shop",function() pcall(function() require(RS.Controllers.UI.FruitShop):Open() end) end); btn(sFr4,"Open Mirage Shop",function() pcall(function() require(RS.Controllers.UI.FruitShop):Open("AdvancedFruitDealer") end) end); btn(sFr4,"Open Inventory",function() pcall(function() require(RS.Controllers.UI.Inventory):Open() end) end)

        local pFi=page("Fishing")
        local sFi=sec(pFi,"Fishing"); tgl(sFi,"Auto Fish","AutoFish"); tgl(sFi,"Auto Sell Fish","AutoSellFish")

        local pT=page("Teleport")
        local S1={["Starter Island"]=CFrame.new(1059,19,-1421),["Marine Fortress"]=CFrame.new(-5039,21,-5156),["Middle Town"]=CFrame.new(-648,140,-1670),["Jungle"]=CFrame.new(-1444,47,-2023),["Pirate Village"]=CFrame.new(-1178,87,-3130),["Desert"]=CFrame.new(-221,152,-3480),["Frozen Village"]=CFrame.new(1147,6,-2965),["Marine Ford"]=CFrame.new(-4824,195,-695),["Skylands"]=CFrame.new(-3881,185,-3522),["Prison"]=CFrame.new(4856,5,728),["Colosseum"]=CFrame.new(-1547,7,-3007),["Magma Village"]=CFrame.new(-5254,44,-1053),["Underwater City"]=CFrame.new(6113,12,-1816),["Fountain City"]=CFrame.new(5429,37,-4660)}
        local S2={["Kingdom of Rose"]=CFrame.new(-427,139,-1904),["Green Zone"]=CFrame.new(-78,79,-2513),["Cafe"]=CFrame.new(-400,138,-1905),["Graveyard"]=CFrame.new(-3056,168,-2775),["Snow Mountain"]=CFrame.new(383,24,-2975),["Hot and Cold"]=CFrame.new(-192,30,-3450),["Cursed Ship"]=CFrame.new(-6120,30,1800),["Ice Castle"]=CFrame.new(736,24,-2980),["Forgotten Island"]=CFrame.new(1059,26,-3450),["Factory"]=CFrame.new(430,30,-2590),["Remote Island"]=CFrame.new(-2400,20,-3850),["Mansion"]=CFrame.new(-2751,216,-4638)}
        local S3={["Port Town"]=CFrame.new(-275,20,3700),["Hydra Island"]=CFrame.new(5663,970,-3562),["Great Tree"]=CFrame.new(2176,89,-6678),["Floating Turtle"]=CFrame.new(-20064,401,-8034),["Cake Land"]=CFrame.new(-19619,16,-4232),["Tiki Outpost"]=CFrame.new(-16323,10,-97),["Castle on the Sea"]=CFrame.new(-5069,315,-3325),["Haunted Castle"]=CFrame.new(-9464,567,5976)}
        local function keys(t) local k={}; for n in pairs(t) do table.insert(k,n) end; table.sort(k); return k end
        local st1=sec(pT,"Sea 1"); cyc(st1,"Island",keys(S1),"Sea1Pick"); btn(st1,"Teleport Sea 1",function() log("TP Sea1 -> "..State.Sea1Pick); tp(S1[State.Sea1Pick]) end)
        local st2=sec(pT,"Sea 2"); cyc(st2,"Island",keys(S2),"Sea2Pick"); btn(st2,"Teleport Sea 2",function() log("TP Sea2 -> "..State.Sea2Pick); tp(S2[State.Sea2Pick]) end)
        local st3=sec(pT,"Sea 3"); cyc(st3,"Island",keys(S3),"Sea3Pick"); btn(st3,"Teleport Sea 3",function() log("TP Sea3 -> "..State.Sea3Pick); tp(S3[State.Sea3Pick]) end)

        local pSh=page("Shops")
        local ss1=sec(pSh,"Abilities"); btn(ss1,"Buy All Haki",function() invoke("BuyHaki","Geppo"); task.wait(0.4); invoke("BuyHaki","Buso"); task.wait(0.4); invoke("BuyHaki","Soru"); task.wait(0.4); invoke("KenTalk","Buy") end); btn(ss1,"Buy Geppo",function() invoke("BuyHaki","Geppo") end); btn(ss1,"Buy Buso",function() invoke("BuyHaki","Buso") end); btn(ss1,"Buy Soru",function() invoke("BuyHaki","Soru") end); btn(ss1,"Buy Observation",function() invoke("KenTalk","Buy") end); btn(ss1,"Buy Haki Color",function() invoke("ColorsDealer",2) end); btn(ss1,"Reroll Race",function() invoke("BlackbeardReward","Reroll","2") end); btn(ss1,"Reset Stats",function() invoke("BlackbeardReward","Refund","1"); invoke("BlackbeardReward","Refund","2") end); btn(ss1,"Buy Race Cyborg",function() invoke("CyborgTrainer","Buy") end); btn(ss1,"Buy Race Ghoul",function() invoke("Ectoplasm","BuyCheck",4); invoke("Ectoplasm","Change",4) end); btn(ss1,"Buy Dual Flintlock",function() invoke("BuyItem","Dual Flintlock") end); btn(ss1,"Buy Cannon",function() invoke("BuyItem","Cannon") end); tgl(ss1,"Auto Buy Guns","AutoBuyGuns")
        local ss2=sec(pSh,"Fighting Styles"); btn(ss2,"Black Leg",function() buyNPC("Dark Step Teacher","BuyBlackLeg") end); btn(ss2,"Fishman Karate",function() buyNPC("Water Kung-fu Teacher","BuyFishmanKarate") end); btn(ss2,"Electro",function() buyNPC("Mad Scientist","BuyElectro") end); btn(ss2,"Superhuman",function() buyNPC("Martial Arts Master","BuySuperhuman") end); btn(ss2,"Death Step",function() buyNPC("Phoeyu, the Reformed","BuyDeathStep") end); btn(ss2,"Sharkman Karate",function() buyNPC("Sharkman Teacher","BuySharkmanKarate") end); btn(ss2,"Electric Claw",function() buyNPC("Previous Hero","BuyElectricClaw") end); btn(ss2,"Dragon Talon",function() buyNPC("Uzoth","BuyDragonTalon") end); btn(ss2,"Godhuman",function() buyNPC("Ancient Monk","BuyGodhuman") end); btn(ss2,"Sanguine Art",function() buyNPC("Shafi","BuySanguineArt") end)

        local pSw=page("Swords")
        local sSw=sec(pSw,"Auto Swords"); tgl(sSw,"Auto Saber","AutoSaber"); tgl(sSw,"Auto Pole","AutoPole"); tgl(sSw,"Auto Tushita","AutoTushita"); tgl(sSw,"Auto Yama","AutoYama"); tgl(sSw,"Auto CDK","AutoCDK"); tgl(sSw,"Auto Soul Guitar","AutoSoulGuitar"); tgl(sSw,"Auto TTK","AutoTTK"); tgl(sSw,"Auto Yoru Mini","AutoYoruMini"); tgl(sSw,"Auto Bisento","AutoBisento"); tgl(sSw,"Auto Observation V2","AutoObsV2"); tgl(sSw,"Auto Rainbow Haki","AutoRainbowHaki"); tgl(sSw,"Auto Dojo Hunter","AutoDojoHunter")

        local pSt=page("Stats")
        local sSt=sec(pSt,"Stat Allocation"); cyc(sSt,"Stat",{"Melee","Defense","Sword","Gun","Demon Fruit"},"SelectedStat"); cyc(sSt,"Points per call",{1,2,5,10,20},"StatAmount"); btn(sSt,"Allocate Now",function() invoke("AddPoint",State.SelectedStat,State.StatAmount); log("AddPoint "..State.SelectedStat) end)

        local pSv=page("Server")
        local sSv=sec(pSv,"Server Browser"); btn(sSv,"🔍 Open Server Browser",function() openSB() end); btn(sSv,"Hop Random",function() hop(); log("Hop random") end); btn(sSv,"Hop <5 players",function() hopLow(5) end); btn(sSv,"Hop <10 players",function() hopLow(10) end); btn(sSv,"Hop <3 players",function() hopLow(3) end); btn(sSv,"Copy JobId",function() pcall(function() toclipboard(tostring(game.JobId)) end); log("Copy JobId") end); btn(sSv,"Rejoin Server",function() pcall(function() TS:Teleport(game.PlaceId,LP) end) end)
        local sSv2=sec(pSv,"Auto Hop"); tgl(sSv2,"Auto Server Hop","AutoHop"); cyc(sSv2,"Hop Delay (min)",{5,10,15,30,45,60,90,120},"HopDelay"); tgl(sSv2,"Anti-Admin Hop","AntiAdminHop")

        local pW=page("Webhook")
        local sW=sec(pW,"Discord Webhook"); tgl(sW,"Enable Webhook Notify","WebhookEnabled"); txt(sW,"Discord webhook URL...","WebhookURL"); btn(sW,"Test Webhook",function() lastWH["test"]=nil; sendWH("test","Test webhook từ Củ Chuối Hub!"); log("Đã gửi test webhook") end)

        local pM=page("Misc")
        local sM1=sec(pM,"Visual"); tgl(sM1,"Enemy ESP","ESP"); tgl(sM1,"Player ESP","ESPPlayer"); tgl(sM1,"FPS Boost","FPSBoost"); tgl(sM1,"Remove Hit VFX","RemoveHitVFX"); tgl(sM1,"Noclip","Noclip"); tgl(sM1,"White Screen","WhiteScreen"); tgl(sM1,"Black Screen","BlackScreen"); btn(sM1,"No Fog",function() game.Lighting.FogEnd=100000; for _,d in ipairs(game.Lighting:GetDescendants()) do if d:IsA("Atmosphere") then pcall(function() d:Destroy() end) end end end); btn(sM1,"Remove Notification",function() pcall(function() LP.PlayerGui.Notifications.Enabled=false end) end)
        local sM2=sec(pM,"Utility"); tgl(sM2,"Auto Click (M1)","AutoClick"); tgl(sM2,"Auto Interact ClickDetectors","AutoClickDetector"); tgl(sM2,"Auto Interact ProximityPrompts","AutoPrompt")
        local sM3=sec(pM,"Buy & Chat"); tgl(sM3,"Auto Buy Geppo","AutoBuyHaki"); tgl(sM3,"Auto Buy Buso","AutoBuyEnergy"); tgl(sM3,"Auto Buy Fragments","AutoBuyFragments"); tgl(sM3,"Auto Buy Haki Color","AutoBuyHakiColor"); tgl(sM3,"Auto Buy Legendary Swords","AutoSwordBuy"); tgl(sM3,"Auto Spawn Boat","AutoBoat"); tgl(sM3,"Auto Rejoin on Disconnect","AutoRejoinDisconnect"); tgl(sM3,"Auto Chat","AutoChat"); txt(sM3,"Chat message...","ChatMessage")
        local sM4=sec(pM,"Team & Player"); cyc(sM4,"Select Team",{"Pirates","Marines"},"SelectedTeam"); btn(sM4,"Change Team",function() invoke("SetTeam",State.SelectedTeam or "Pirates"); log("Change team") end)
        local pll={}; for _,p in ipairs(Players:GetPlayers()) do if p~=LP then table.insert(pll,p.Name) end end; if #pll==0 then pll={"(no players)"} end
        cyc(sM4,"Select Player",pll,"SelectedPlayer"); btn(sM4,"TP to Player",function() local t=Players:FindFirstChild(State.SelectedPlayer or ""); if t and t.Character and t.Character:FindFirstChild("HumanoidRootPart") then tp(t.Character.HumanoidRootPart.CFrame); log("TP to "..t.Name) else log("Không tìm thấy") end end)

        local pSe2=page("Settings")
        local sSe2=sec(pSe2,"Gameplay"); tgl(sSe2,"Auto Set Spawn","AutoSpawn")
        local sDbg=sec(pSe2,"Debug"); btn(sDbg,"Test CommF",function() local r=invoke("StartQuest","Level",1); log("Test StartQuest -> "..tostring(r)) end); btn(sDbg,"Test GetFruits",function() local r=invoke("GetFruits"); log("GetFruits: "..(type(r)=="table" and (#r.." fruit") or tostring(r))) end)
        LogLabel=Instance.new("TextLabel"); LogLabel.Size=UDim2.new(1,0,0,150); LogLabel.BackgroundColor3=Color3.fromRGB(25,20,8); LogLabel.BackgroundTransparency=0.3; LogLabel.Text="(chưa có log)"; LogLabel.TextColor3=Color3.fromRGB(200,255,180); LogLabel.Font=Enum.Font.Code; LogLabel.TextSize=11; LogLabel.TextWrapped=true; LogLabel.TextXAlignment=Enum.TextXAlignment.Left; LogLabel.TextYAlignment=Enum.TextYAlignment.Top; LogLabel.Active=false; LogLabel.Parent=sDbg; Instance.new("UICorner",LogLabel).CornerRadius=UDim.new(0,6)
        local sAbt=sec(pSe2,"About"); local aL=Instance.new("TextLabel"); aL.Size=UDim2.new(1,0,0,40); aL.BackgroundTransparency=1; aL.Text="🍌 Củ Chuối Hub v22 | Owner: m53_\n🔐 Premium Key Active"; aL.TextColor3=Color3.fromRGB(255,240,190); aL.Font=Enum.Font.Gotham; aL.TextSize=12; aL.TextWrapped=true; aL.Parent=sAbt

        task.spawn(function() while task.wait(0.3) do WSf.Visible=State.WhiteScreen; WSf.BackgroundTransparency=State.WhiteScreen and 0 or 1; BSf.Visible=State.BlackScreen; BSf.BackgroundTransparency=State.BlackScreen and 0 or 1 end end)
        openTab("Farming")
        Cb.MouseButton1Click:Connect(function() if getgenv().CCHCleanup then pcall(getgenv().CCHCleanup) end end)
        task.spawn(function() task.wait(0.15); tw(M,0.55,{Position=UDim2.new(0.06,0,0.09,0),BackgroundTransparency=0.05},Enum.EasingStyle.Back); tw(Gl,0.45,{BackgroundTransparency=0.55}) end)
    end)
    if not uiOK then
        warn("[CCH] UI build failed: "..tostring(uiErr))
        pcall(function()
            local pg2 = safePg(3)
            if not pg2 then return end
            local fb=Instance.new("ScreenGui"); fb.Name="CCHFallback"; fb.ResetOnSpawn=false; fb.IgnoreGuiInset=true; fb.Parent=pg2
            local fr=Instance.new("Frame"); fr.Size=UDim2.new(0,340,0,140); fr.Position=UDim2.new(0.5,-170,0.1,0); fr.BackgroundColor3=Color3.fromRGB(255,245,200); fr.Parent=fb; Instance.new("UICorner",fr).CornerRadius=UDim.new(0,10)
            local lb=Instance.new("TextLabel"); lb.Size=UDim2.new(1,-20,1,-20); lb.Position=UDim2.new(0,10,0,10); lb.BackgroundTransparency=1; lb.Text="🍌 Củ Chuối Hub v22\nUI chính bị lỗi.\nF9 xem [CCH].\n\n"..tostring(uiErr):sub(1,150); lb.TextColor3=Color3.fromRGB(30,22,8); lb.Font=Enum.Font.GothamBold; lb.TextSize=12; lb.TextWrapped=true; lb.Parent=fr
            getgenv().CCHGui=fb
        end)
    end
end

LP.Idled:Connect(function() if State.AutoAFK then task.spawn(function() pcall(function() VU:Button2Down(Vector2.new(0,0),WS.CurrentCamera.CFrame); task.wait(1); VU:Button2Up(Vector2.new(0,0),WS.CurrentCamera.CFrame) end) end) end end)

getgenv().CCHCleanup=function() pcall(clearESP); pcall(function() if esp and esp.Parent then esp:Destroy() end end); pcall(function() local gui=getgenv().CCHGui; if gui and gui.Parent then gui:Destroy() end end); local pg=LP:FindFirstChild("PlayerGui"); if pg then local oldSB=pg:FindFirstChild("CCHServerBrowser"); if oldSB then pcall(function() oldSB:Destroy() end) end; local oldK=pg:FindFirstChild("CCHKey"); if oldK then pcall(function() oldK:Destroy() end) end; local oldF=pg:FindFirstChild("CCHKeyFail"); if oldF then pcall(function() oldF:Destroy() end) end end; getgenv().CCHLoaded=nil; getgenv().CCHGui=nil end

-- ===== DIAGNOSTIC INIT =====
getgenv().CCHLoaded=true
print("[CCH-STAGE] Script loaded, checking key...")
print("[CCH-STAGE] PlayerGui:", LP:FindFirstChild("PlayerGui") and "OK" or "NIL")
print("[CCH-STAGE] CCHKey file exists:", tostring(pcall(function() return isfile and isfile("CCH_key.txt") end)))
local sk = getSavedKey()
print("[CCH-STAGE] getSavedKey returned:", tostring(sk), "type:", type(sk))
print("[CCH-STAGE] Match PREMIUM_KEY:", tostring(sk == PREMIUM_KEY))
if sk == PREMIUM_KEY then
    print("[CCH-STAGE] → Opening main menu")
    local ok, err = pcall(buildMainUI)
    print("[CCH-STAGE] buildMainUI ok:", ok, "err:", tostring(err))
else
    print("[CCH-STAGE] → Opening key screen")
    local ok, err = pcall(buildKeyScreen, buildMainUI)
    print("[CCH-STAGE] buildKeyScreen ok:", ok, "err:", tostring(err))
end
