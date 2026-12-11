-- HALOWIN BETA - GROUP 2 UPDATE
-- Based on Halloween Hub v20 Group 1.
-- Group 2: improve Double Attack cadence, Dungeon card UI selection, and Dojo Trainer interaction.
-- Dungeon/Dojo automation uses visible UI and nearby NPC prompts; game-version dependent behavior is best-effort.
-- HALLOWEEN HUB v20 - GROUP 1 UPDATE (Bring Mob + ESP)
-- Group 1 contains bounded Bring Mob controls and clearer configurable ESP labels.
-- HALLOWEEN HUB - MERGED SCRIPT
-- Gộp cấu hình + loading screen + menu vào một file.
-- Thứ tự chạy: cấu hình/loading trước, giao diện menu sau.

local ENV = (type(getgenv) == "function" and getgenv()) or _G
ENV.Halloween = {

	-- ========== SETTING ==========
	Setting = {
		["Language"] = "Tiếng Việt", -- Options: "Tiếng Việt" | "English"
		["Auto Translate"] = true,
		["Auto Load Script"] = false, -- tự chạy lại script sau khi đổi server / teleport
		["Script URL"] = "", -- link raw của script (loadstring); để trống nếu dùng file
		["Script File"] = "Halloween_betaMenu_v5.lua", -- tên file trong thư mục workspace của executor
		["Auto rejoin Disconnect"] = false,
		["Auto Reset Character"] = false,
		["Boost Fps"] = false, -- đồ họa nhẹ hơn: vật liệu đơn giản, bỏ decal/texture
		["Fix Lag"] = false, -- bỏ hiệu ứng (particle, trail, beam), tắt bóng đổ, giảm chất lượng đồ họa
		["White Screen"] = false,
		["Black Screen"] = false,
		["Clear Map"] = false, -- ẩn đá / tảng đá trên map (chỉ ẩn hình, va chạm giữ nguyên)
		["Remove Notifications"] = false,
		["Item Notifications"] = true, -- thông báo khi nhận vật phẩm mới
		["Event Notifications"] = true, -- thông báo khi có đảo / boss / sự kiện xuất hiện
		["Fist Timer Minutes"] = 30, -- chu kỳ (phút) để ước tính Fist of Darkness / God's Chalice theo giờ server (số giả định, tự chỉnh)
		["Noti Profile"] = false,
		["Full Bright"] = false,
		["No Fog"] = false, -- bỏ sương mù (Lighting + Atmosphere), game tự đặt lại thì script đặt lại liên tục
		["Clear Map Labels"] = true, -- giữ nhãn ESP dễ đọc, không xoá địa hình/va chạm
		["Interface Theme"] = "Halloween",
		["Menu Keybind"] = "LeftControl",
	},

	-- ========== CUSTOMIZE (vị trí menu / logo) ==========
	Customize = {
		["Menu Position"] = "Center", -- Center | Top Left | Top | Top Right | Bottom Left | Bottom | Bottom Right
		["Menu Offset X"] = 0,
		["Menu Offset Y"] = 0,
		["Menu Scale"] = 100, -- % (50 - 130)
		["Logo Position"] = "Left", -- Left | Right | Top | Bottom
		["Logo Size"] = 44,
		["Logo Draggable"] = true,
		["Logo Spin"] = true,
		["Logo Glow"] = true,
	},

	-- ========== FARM ==========
	Farm = {
		["Select Method Farm"] = "Level Farm", -- chọn 1 kiểu: Level Farm | Farm Bones | Farm Katakuri | Farm Tyrant of the Skies | Aura Farm
		["Start Farm"] = false, -- bật để chạy đúng kiểu đã chọn (mỗi lúc chỉ chạy 1 kiểu)
		["Auto Accept Quest Level"] = true, -- tự nhận nhiệm vụ theo cấp (Level / Mastery; công tắc chính, các công tắc nhiệm vụ khác cần nó bật)
		["Auto Quest (Katakuri/Bone/Tyrant)"] = true, -- Farm Bones / Katakuri / Tyrant: có nhận nhiệm vụ của đảo đó không (cần cả "Auto Accept Quest Level")
		["Ignore Summon and Attack Katakuri"] = false, -- bật = không cày quái Cake để gọi Katakuri, chỉ đánh khi Cake Prince đã xuất hiện
		["Ignore Summon and Attack Tyrant of the sky"] = false, -- bật = chỉ đánh Tyrant khi đã xuất hiện, không cày quái chờ
		["Bring Mob"] = true,
		["Bring Mob Count"] = 6,
		["Farm At One Spot"] = true, -- đứng yên 1 điểm, gom quái về điểm đó rồi đánh (cần bật Bring Mob); tắt = đuổi theo từng con
		["Auto Collect Berry"] = false,
		["Auto Farm Ken"] = false,
		["Hop Server When No Mob"] = false,
		["Farm Level Quest Fly"] = true,
		["Auto Travel Sea By Level"] = false, -- tự qua Sea 2 (Lv700+) / Sea 3 (Lv1500+) bằng cổng Sea (server từ chối nếu chưa xong nhiệm vụ mở sea)
		["Auto Farm Portal Sea 3"] = true, -- Sea 3: quãng đường xa thì dùng cổng dịch chuyển / Home Teleport thay vì bay
		-- Tab riêng trong tab Farm: Nguyên liệu + Thông thạo (mỗi cái có công tắc bật riêng; "Start Farm" ở tab chính được ưu tiên trước)
		["Select Material"] = "Magma Ore", -- danh sách nguyên liệu theo sea đang đứng
		["Start Farm Material"] = false,
		["Select Mastery Weapon"] = "Blox Fruit", -- Blox Fruit (trái) | Gun (súng)
		["Mastery Health %"] = 40, -- máu người chơi thấp hơn mức này thì bay lên cao hồi máu
		["Start Farm Mastery"] = false,
	},

	-- Các loại vũ khí được chọn để đánh (chọn nhiều loại thì xoay vòng) — hiện ở đầu tab Setting Farm
	WeaponSet = { ["Melee"] = false, ["Sword"] = false, ["Gun"] = false, ["Blox Fruit"] = true },

	-- ========== SETTING FARM ==========
	["Setting Farm"] = {
		["Select Weapon"] = "Blox Fruit", -- Melee | Blox Fruit | Sword | Gun (bấm để đổi)
		["Auto Equip Selected Weapon"] = true, -- tự cầm loại vũ khí đã chọn
		["Auto Click"] = true,
		["Attack No Animation"] = true, -- tắt hoạt ảnh khi đánh (nhân vật đứng yên, không múa)
		["Use Skills + M1"] = false,
		["Use skill fast dont hold"] = false,
		["Auto Dodge Skill Mobs"] = true, -- né đòn quái và boss: thấy ra đòn / mất máu đột ngột thì lách sang bên rồi quay lại điểm đánh
		["Auto Dodge During Skill Cast"] = true, -- tăng ưu tiên né khi mục tiêu đang phát hoạt ảnh kỹ năng
		["Dodge No CD"] = false, -- bật = né gần như liên tục (rủi ro)
		["Dodge Cooldown"] = 1.2, -- giây nghỉ giữa 2 lần né
		["Dodge Range"] = 60, -- quái / boss trong tầm này mới được theo dõi
		["Dodge Distance"] = 25, -- khoảng lách ra (stud)
		["Fast Attack"] = true, -- đánh nhanh
		["Fast Attack Delay"] = 0.03, -- giây giữa 2 nhịp đánh (nhỏ = nhanh, tối thiểu 0.01); chỉ dùng khi "Attack Speed" = Custom
		["Attack Speed"] = "Custom", -- bấm để đổi: Custom (theo ô Fast Attack Delay) | Slow 0.15s | Normal 0.08s | Fast 0.03s | Max 0.01s
		["Skill Delay"] = 0, -- giây nghỉ giữa 2 kỹ năng khi bật "Use Skills + M1" (0 = tự động theo Fast Attack)
		["Kill Aura With DragonStorm"] = false,
		["Kill Aura Only Raid And Volcano"] = false,
		["Distance Farm Aura"] = 300,
		["Time Delay Kill"] = 5,
		["Health %"] = 40,
		["Attack By DragonStorm"] = false,
		["Attack By Soul Guitar"] = false,
		["Attack M1 Fruits"] = true,
		["Double Attack"] = true,
		["Double Attack Gap"] = 0.04, -- khoảng nghỉ giữa 2 lần kích hoạt, tránh gọi dồn cùng một frame
		["Distance X"] = -100,
		["Distance Y"] = 15,
		["Distance Z"] = 0,
		["Kill At"] = 25,
	},

	-- ========== PVP ==========
	PvP = {
		["Auto Aimbot"] = false,
		["Auto Aimbot Gun"] = false,
		["Aim Soru Body"] = false,
		["Use Skill when Kill Player"] = false,
		["Just Use Skill when Player Active Ken"] = false,
		["Kill players When complete Trial"] = false,
		["% Health Player"] = 40,
		["Aimbot Skill"] = false,
		["Allow Attack Players"] = true,
		["Auto Kill Player V4"] = false,
		["Auto Turn On PvP"] = false,
	},

	-- ========== MELEE STYLE ==========
	Melee = {
		["Auto Death Step"] = false,
		["Auto Dragon Talon"] = false,
		["Auto Electric Claw"] = false,
		["Auto Godhuman"] = false,
		["Auto Superhuman"] = false,
		["Auto Sharkman Karate"] = false,
	},

	-- ========== ESCAPE ==========
	Escape = {
		["Escape Dungeon Skills"] = true,
		["Escape Rough Sea"] = true,
		["Escape Sea Beast"] = true,
		["Escape Terror Shark"] = false,
		["Escape Tyrant Skills"] = true,
	},

	-- ========== SKILLS ==========
	Skills = {
		["Select Skills Blox Fruit"] = {
			["X"] = true,
			["C"] = true,
			["Z"] = true,
			["V"] = false,
			["F"] = true
		},
		["Select Skills Melee"] = {
			["X"] = true,
			["C"] = true,
			["Z"] = true
		},
		["Select Skills Sword"] = {
			["Z"] = true,
			["X"] = true
		},
		["Select Skills Gun"] = {
			["Z"] = true,
			["X"] = true
		},
		["Hold Z"] = 0,
		["Hold X"] = 0,
		["Hold C"] = 0,
		["Hold V"] = 0,
		["Holding Skill"] = false,
	},

	-- ========== STATS ==========
	Stats = {
		["Auto Stats"] = true,
		["Stat Melee"] = false, ["Stat Defense"] = true, ["Stat Sword"] = false, ["Stat Gun"] = false, ["Stat Fruit"] = false,
		["Select Stats"] = {
			["Defense"] = true
		},
	},

	-- ========== PLAYER ==========
	Player = {
		["Change WalkSpeed"] = false,
		["Input WalkSpeed"] = 200,
		["Change JumpPower"] = false,
		["Input JumpPower"] = 200,
		["Walk On Water "] = true,
		["Noclip"] = false,
		["Fly"] = false,
		["Inf Geppo"] = false,
		["Inf Soru"] = false,
	},

	-- ========== TELEPORT / MOVEMENT ==========
	Movement = {
		["Use Portal Teleport"] = true,
		["Use Home Teleport"] = true,
		["Use Method Teleport"] = false,
		["Teleport Player"] = false,
		["Teleport Y"] = false,
		["Distance Teleport Y"] = 800,
		["Teleport Acient Clock"] = false,
		["Teleport Frozen Dimension"] = false,
		["Tween Safe if have Items"] = true,
		["FastTween (risk)"] = false,
		["FastTween Speed"] = 350,
		["Protect Height"] = 200,
		["Protect Boat"] = false,
		["Boat Protection Health %"] = 35, -- ngưỡng cảnh báo/sửa thuyền nếu game có repair prompt hợp lệ
		["Allow Fast Teleport"] = true,
		["Auto Tween Speed"] = true,
		["Home Teleport Auto Set Spawn"] = true, -- tự đặt điểm hồi sinh (SetSpawnPoint) tại chỗ đang farm để Home Teleport có đích
	},

	-- ========== QUEST ==========
	Quest = {
		["Auto Accept Boss Quest"] = false, -- đang đánh boss thì tự nhận nhiệm vụ theo cấp (không cần "Auto Accept Quest Level")
		["Auto Quest Dragon Hunter"] = false,
		["Auto Quest Dojo Trainer"] = false,
		["Auto Secret Quest"] = false,
		["Auto Secret Quest Boss"] = false,
		["Auto Secret Quest Side"] = false,
		["Auto Sharkman Master"] = false,
		["Auto Eat Fruit To Do Quest"] = false,
		["Auto Bartilo Quest"] = false,
		["Auto Citizen Quest"] = false,
		["Auto Dressrosa Quest"] = false,
		["Auto Zou Quest"] = false,
	},

	-- ========== BOSS ==========
	Boss = {
		["Kill Boss"] = false,
		["Kill All Boss"] = false,
		["Auto Elite Hunter"] = false,
		["Summon Dough King"] = false,
		["Attack Dough King"] = false,
		["Summon Darkbeard"] = false,
		["Attack Darkbeard"] = false,
		["Summon Soul Reaper"] = false,
		["Attack Soul Reaper"] = false,
		["Auto Summon Rip Indra"] = false,
		["Attack Rip Indra"] = false,
		["Auto Summon Soul Ember"] = false,
		["Max Missing Tyrant Eyes"] = 0,
		["Auto Awakened Bosses"] = false,
		["Awakened Boss Hop"] = false,
		["Awakened Boss Mode"] = "Farm Repeatedly",
		["Auto Farm Law Boss"] = false,
		["Farm Elite Indra"] = false,
	},

	-- ========== FRUIT ==========
	Fruit = {
		["Teleport To Fruit"] = false,
		["Teleport To Fruit Natural Only"] = false,
		["Teleport To Fruit [ Hop Server ]"] = false,
		["Instant Collect Fruit (RISK)"] = false,
		["Auto Store Fruit"] = false,
		["Drop Fruit When Inv Full"] = false,
		["Auto Awake Fruit"] = false,
		["Random Devil Fruit"] = false,
		["Buy Blox Fruit Sniper Shop"] = false,
		["Get Fruit In Inventory Low Beli"] = false,
		["Auto Find Fruit"] = false,
		["Auto Unstore Fruit"] = false,
		["Fruit Price"] = "",
	},

	-- ========== SWORD ==========
	Sword = {
		["Auto Saber"] = false,
		["Auto Yama"] = false,
		["Auto Tushita"] = false,
		["Auto CDK"] = false,
		["Auto TTK"] = false,
		["Auto Soul Guitar"] = false,
		["Auto Dark Blade V3"] = false,
		["Auto Yoru Mini"] = false,
		["Auto Yoru Mini (Hop Server)"] = false,
		["Auto Buy Legendary Sword"] = false,
		["Auto Dark Blade V2"] = false,
		["Auto Midnight Blade"] = false,
		["Auto Rengoku"] = false,
		["Auto SGT"] = false,
	},

	-- ========== INVENTORY ==========
	Inventory = {
		["Auto Upgrade Sword Inventory"] = false,
		["Auto Upgrade Gun Inventory"] = false,
	},

	-- ========== HAKI ==========
	Haki = {
		["Auto Get Rainbow Haki"] = false,
		["Auto Touch Pad Haki"] = false,
		["Auto Buy Haki Color"] = false,
		["Start Craft Haki Skin"] = false,
		["Craft All Haki Skins"] = false,
	},

	-- ========== OBSERVATION ==========
	Observation = {
		["Auto Turn On Observation"] = true, -- tự bật Haki Quan sát (Ken) khi vào game / hồi sinh
		["Observation Haki Display"] = true, -- hiển thị trạng thái Ken trên HUD
		["Auto UP Observation V2"] = false,
		["Farm Observation [ Hop Server ]"] = false,
		["Farm Observation Hop Delay"] = 3,
	},

	-- ========== RACE ==========
	Race = {
		["Auto Turn On V3"] = false,
		["Auto Turn On V3 Near Door"] = false,
		["Auto Turn On V4"] = true,
		["Select Gear V4"] = "Omega",
		["Auto Choose Gears"] = false,
		["Auto Buy Gear"] = false,
		["Auto Upgrade Race V2-V3"] = false,
		["Auto Pull Lever"] = false,
		["Auto Trial"] = false,
		["Multi Trial"] = false,
		["Stack Train With Trial Race"] = false,
		["Auto Finish Train Quest"] = false,
		["Auto Get Ghoul"] = false,
		["Auto Get Cyborg"] = false,
		["Auto Get Fully Cyborg"] = false,
		["Auto Get Cyborg Hop Collect Chest"] = false,
		["Auto Active Race With Host"] = false,
		["Auto Teleport To Door"] = false,
	},

	-- ========== DRACO ==========
	Draco = {
		["Auto Trial Draco"] = false,
		["Fully Trial Draco"] = false,
		["Auto Upgrade Race V2-V3 Draco"] = false,
		["Auto Buy Gear Draco"] = false,
		["Auto Finish Train Draco Quest"] = false,
		["Auto Choose Gear Draco"] = false,
		["Draco Train Mode"] = "",
		["Draco V3 Terror Skill"] = "C,X,Z",
		["Draco V3 Terror Weapon"] = "Melee",
	},

	-- ========== RAID ==========
	Raid = {
		["Auto Raid"] = false,
		["Raid Chip"] = "Flame", -- gõ tên chip: Flame, Ice, Quake, Light, Dark, String, Rumble, Magma, Human: Buddha, Sand, Bird: Phoenix, Dough
		["Auto Multi Raid"] = false,
		["Auto Pirate Raid"] = false,
		["Account Buy Chip"] = false,
		["Account Pick Slot Raid"] = false,
		["Auto Buy Chip and Attack Law"] = false,
		["InstantKill Island 4-5 Raid"] = false,
		["Ignore Ship Raid Sea 2"] = true,
		["Auto Castle Raid"] = false,
		["Auto Start Raid"] = false,
	},

	-- ========== DUNGEON ==========
	Dungeon = {
		["Auto Join Dungeon"] = false,
		["Auto Attack Dungeon"] = false,
		["Auto Pick Card Dungeon"] = false,
		["Account Start Dungeon"] = false,
		["Min Player Join Dungeon"] = 2,
		["Spam Join"] = false,
		["Instant Kill Boss Dungeon (RISK)"] = false,
		["Auto Reconnect Dungeon"] = false,
		["Instant Teleport To Hub After Result"] = false,
		["Party Dungeon Enabled"] = false,
		["Party Dungeon Host"] = "",
		["Party Dungeon Members"] = "",
	},

	-- ========== BOAT ==========
	Boat = {
		["Auto Buy Boat Beast Hunter"] = false,
		["Use Your Boat Beast Hunter"] = false,
		["Reset Character Buy Boat"] = false,
		["Auto Repair Ur Ship"] = false,
		["Change Speed Boat"] = false,
		["Value Speed Boat"] = 200,
		["Speed Boat Auto Drive"] = 300,
		["Fly Boat"] = false,
		["Value Speed Fly Boat"] = 250,
		["Fly Height"] = 100,
		["FastTweenBoat (risk)"] = false,
		["FastTweenBoat Speed"] = 330,
		["Drive Boat To Hydra"] = false,
		["Drive Boat To Tiki"] = false,
		["Tween Boat To Frozen Dimension"] = false,
		["Teleport Boat Other CFrame if Rough Sea"] = false,
		["Will Back When over 10km"] = false,
		["Boat Repair Health"] = 50,
		["Boat Repair No Sea Event"] = true,
		["Dojo Continuous Sailing"] = true,
	},

	-- ========== SEA EVENT ==========
	SeaEvent = {
		["Auto Sea Event"] = false,
		["Select Sea Level"] = "1", -- 1 đến 6 (bấm để đổi)
		["Select Boat"] = "Beast Hunter", -- bấm để đổi thuyền
		["Auto Buy Selected Boat"] = false, -- chưa có thuyền thì mua thuyền đã chọn
		["Auto Enter Sea Event"] = false, -- lái thuyền ra tới biển cấp đã chọn
		["Sea Level Distance"] = 2000, -- khoảng cách (stud) cho mỗi cấp biển; tự chỉnh nếu game khác
		["Auto Sea Event With Friend"] = false,
		["Select Sea Events"] = {
			["Only Farm Ship Brigade"] = true
		},
		["Tween Until Have Sea Event"] = false,
		["Use Dragonstorm For Sea Event"] = false,
		["Dragonstorm Sea Event Range"] = 900,
		["Use Click M1 Fruit For Sea Event"] = false,
		["Use Click M1 Skull Guitar For Sea Event"] = false,
		["Auto Change Dragonstorm When Kill Boat"] = false,
		["Auto Change Dragonstorm With Skull Guitar"] = false,
	},

	-- ========== LEVIATHAN ==========
	Leviathan = {
		["Auto Find Leviathan"] = false,
		["Multi Find Leviathan"] = false,
		["Auto Start Leviathan"] = false,
		["Auto Attack Leviathan"] = false,
		["Attack Multi Segments Leviathan"] = false,
		["Value Damage Multi Segments"] = 30000,
		["Auto Fire Shoot Heart Leviathan"] = false,
		["Use DragonStorm Leviathan"] = false,
		["Webhook Heart"] = false,
		["Webhook Scroll"] = false,
		["Leviathan Dragonstorm Range"] = 1200,
		["Use Click M1 Fruit Leviathan"] = false,
		["Use Click M1 Skull Guitar Leviathan"] = false,
		["Auto Deliver Leviathan Heart"] = false,
		["Leviathan Heart Destination"] = "Tiki",
		["Auto Find Leviathan Gate"] = false,
		["Auto Open Leviathan Gate"] = false,
		["Levi Find Direction"] = "Left",
	},

	-- ========== MIRAGE ==========
	Mirage = {
		["Auto Find Mirage"] = false,
	},

	-- ========== KITSUNE ISLAND ==========
	Kitsune = {
		["Auto Spawn Kitsune Island"] = false,
		["Teleport To Kitsune Island"] = false,
		["Hop Server Kitsune Island"] = false,
		["Auto Find Kitsune Island"] = false,
		["Auto Kitsune Statue"] = false,
	},

	-- ========== PREHISTORIC ISLAND ==========
	Prehistoric = {
		["Auto Find Prehistoric Island"] = false,
		["Auto Event Prehistoric Island"] = false,
		["Fully Event Prehistoric Island"] = false,
		["Destroy Rocks"] = false,
		["Auto Crafting Volcanic Magnet"] = false,
		["Ignore Craft Volcanic Magnet"] = false,
		["Ignore Craft Volcanic Magnet Draco"] = false,
	},

	-- ========== FISHING ==========
	Fishing = {
		["Auto Fishing"] = false,
		["Auto Accept Quest Fishing"] = false, -- tự bay tới NPC Angler nhận nhiệm vụ câu cá khi chưa có nhiệm vụ
		["Auto Sell Fishing"] = false,
		["Auto Tween To Event Fishing Spot"] = false,
		["Auto Craft Rod"] = false,
		["Select Fishing Rod to Craft"] = "Gold Rod",
		["No Fishing Animations"] = false,
		["Change Size Reel"] = false,
		["Auto Buy Bait"] = false,
		["Auto Complete Angler Quest"] = false,
		["Auto Fish Slap Minigame"] = false,
		["Auto Use Rod Skill"] = false,
	},

	-- ========== CHEST ==========
	Chest = {
		["Auto Chest"] = false,
		["Chest Fly Speed"] = 300,
		["Auto Chest Hop"] = false,
		["Value Collect Chest to Hop"] = 20,
		["Collect Chest When Server Spawn God's Chalice or Fist of Darkness"] = false,
		["Find Chest Farm Darkbeard"] = false,
	},

	-- ========== ITEMS / TRADE ==========
	Items = {
		["Auto Trade Bone"] = false,
		["Auto Trade Azure Ember"] = false,
		["Values Azure Ember"] = 10,
		["Auto Collect Soul Ember"] = false,
		["Auto Craft Item Shark Anchor"] = false,
		["Auto Collect Azure Ember"] = false,
		["Auto Craft Potions"] = false,
		["Auto Craft Rings"] = false,
		["Auto Random Bone"] = false,
		["Auto Random Rings"] = false,
		["Auto Trade Spy"] = false,
		["Auto Use Potions"] = false,
	},


	-- ========== HOP SERVER ==========
	Hop = {
		["Time Hop Server"] = 10,
		["Hop Server Region"] = "Any",
		["Random Hop No Web"] = false,
		["Hop Sever Raid"] = false,
		["Hop Server Elite Hunter"] = false,
		["Hop Server Find Boss"] = false,
		["Hop Server Get Ghoul"] = false,
		["Hop Server [Trial Or Pull Lever]"] = false,
		["Hop Server [ Haki color or Legendary Sword]"] = false,
		["Hop Find Darkbeard"] = false,
		["Hop Find Dough King"] = false,
		["Hop Find Berry"] = false,
		["Hop Find Less Eyes for Tyrant"] = false,
		["Hop Farm Elite Indra"] = false,
		["Hop Farm Soul Reaper"] = false,
		["Job Id"] = "",
	},

	-- ========== ESP ==========
	ESP = {
		["ESP Fruit"] = true,
		["ESP Island"] = false,
		["ESP Berry"] = false,
		["ESP Cursed Seed"] = false,
		["ESP Gear"] = false,
		["ESP Player"] = false, -- người chơi khác: tên, khoảng cách, thanh máu
		["ESP Monster"] = false, -- quái trong bán kính 500, tối đa 30 con gần nhất
		["ESP Sea"] = false, -- Sea Beast, Leviathan, Terror Shark, thuyền
		["ESP Chest"] = false,
		["ESP Show Distance"] = true,
		["ESP Show Health"] = true,
		["ESP Max Distance"] = 1500,
	},

	-- ========== WEBHOOK ==========
	Webhook = {
		["Ping Discord"] = true,
		["Webhook Find Leviathan"] = false,
		["Webhook Find Mirage"] = false,
		["Webhook Find Prehistoric Island"] = false,
		["Webhook Fishing Catch"] = false,
		["Webhook Store Fruit"] = false,
		["Webhook Destroy IDK"] = false,
		["Webhook Find Fruit"] = false,
		["Webhook Random Fruit"] = false,
		["Fruit Webhook URL"] = "",
	},

	-- ========== MISC ==========
	Misc = {
		["Auto Slap Battle"] = false,
		["Auto Destroy IDK"] = false,
		["Auto Buy Spy"] = false,
		["Use Cannon to Break Vases"] = true,
		["No Frog"] = true,
		["Auto Ignite Hydra Torches"] = false,
		["Auto Relic Event"] = false,
		["Auto Select Buff"] = false,
		["Instant Kill Relic Golem"] = false,
	},
}

-- ========== LOAD SAVED CONFIG ==========
if type(readfile) == "function" and type(isfile) == "function" then
    pcall(function()
        if not isfile("Halloween_Hub_Config.json") then
            return
        end
        local saved = readfile("Halloween_Hub_Config.json")

        if not saved or saved == "" then
            return
        end

        local decoded = game:GetService("HttpService"):JSONDecode(saved)

        if type(decoded) ~= "table" then
            return
        end

        if decoded.General and not decoded.Setting then
            decoded.Setting = decoded.General -- tương thích file config cũ
        end

        for sectionName, sectionData in pairs(decoded) do
            if type(sectionData) == "table"
                and type(ENV.Halloween[sectionName]) == "table"
            then
                for key, value in pairs(sectionData) do
                    if ENV.Halloween[sectionName][key] ~= nil then
                        ENV.Halloween[sectionName][key] = value
                    end
                end
            end
        end
    end)
end


-- ========== LOADING SCREEN ==========
local loadingDone = false
local loaderGui -- giữ tham chiếu để luôn dọn được màn loading, kể cả khi lỗi
task.spawn(function()
	local okLoad, errLoad = pcall(function()
	local TweenService = game:GetService("TweenService")
	local Players = game:GetService("Players")
	local player = Players.LocalPlayer
	local gui = Instance.new("ScreenGui")
	gui.Name = "HalloweenLoader"
	gui.DisplayOrder = 10
	gui.ResetOnSpawn = false
	gui.IgnoreGuiInset = true
	gui.Parent = player:WaitForChild("PlayerGui")
	loaderGui = gui

	local ORANGE = Color3.fromRGB(255, 140, 20)
	local function round(obj, r) local c = Instance.new("UICorner") c.CornerRadius = UDim.new(0, r) c.Parent = obj end
	local function stroke(obj, col, t) local s = Instance.new("UIStroke") s.Color = col s.Thickness = t s.Parent = obj end
	local function label(parent, text, size, pos, sz, col, bold)
		local l = Instance.new("TextLabel")
		l.BackgroundTransparency = 1
		l.Text = text
		l.TextSize = size
		l.Font = bold and Enum.Font.GothamBold or Enum.Font.Gotham
		l.TextColor3 = col or Color3.new(1, 1, 1)
		l.TextXAlignment = Enum.TextXAlignment.Left
		l.Position = pos
		l.Size = sz
		l.Parent = parent
		return l
	end

	local main = Instance.new("Frame")
	main.AnchorPoint = Vector2.new(0.5, 0.5)
	main.Position = UDim2.fromScale(0.5, 0.5)
	main.Size = UDim2.fromOffset(520, 340)
	main.BackgroundColor3 = Color3.fromRGB(8, 8, 12)
	main.Parent = gui
	round(main, 24)
	stroke(main, Color3.fromRGB(255, 110, 20), 2.5)

	local icon = Instance.new("ImageLabel")
	icon.Name = "HubLogo"
	icon.Position = UDim2.fromOffset(24, 22)
	icon.Size = UDim2.fromOffset(52, 52)
	icon.BackgroundColor3 = ORANGE
	icon.Image = "rbxassetid://105974078675706"
	icon.ScaleType = Enum.ScaleType.Fit
	icon.Parent = main
	round(icon, 12)
	stroke(icon, Color3.fromRGB(255, 190, 50), 1.5)

	label(main, "Halloween Scripts", 24, UDim2.fromOffset(90, 22), UDim2.fromOffset(240, 30), nil, true)
	label(main, "LOADING  /  V1.0", 13, UDim2.fromOffset(90, 54), UDim2.fromOffset(240, 20), Color3.fromRGB(160, 165, 180), true)

	local close = Instance.new("TextButton")
	close.Position = UDim2.new(1, -64, 0, 28)
	close.Size = UDim2.fromOffset(40, 40)
	close.BackgroundColor3 = Color3.fromRGB(30, 30, 36)
	close.Text = "X"
	close.TextColor3 = Color3.new(1, 1, 1)
	close.Font = Enum.Font.GothamBold
	close.TextSize = 16
	close.Parent = main
	round(close, 20)
	close.MouseButton1Click:Connect(function() gui:Destroy() end)

	local badge = Instance.new("Frame")
	badge.Position = UDim2.new(1, -196, 0, 30)
	badge.Size = UDim2.fromOffset(120, 36)
	badge.BackgroundColor3 = Color3.fromRGB(10, 38, 34)
	badge.Parent = main
	round(badge, 18)
	stroke(badge, Color3.fromRGB(30, 110, 90), 1.5)
	local badgeText = label(badge, "READY", 13, UDim2.fromScale(0, 0), UDim2.fromScale(1, 1), Color3.fromRGB(60, 220, 150), true)
	badgeText.TextXAlignment = Enum.TextXAlignment.Center

	local status = label(main, "Starting...", 17, UDim2.fromOffset(24, 100), UDim2.fromOffset(300, 24), nil, true)
	local percent = label(main, "0%", 17, UDim2.new(1, -84, 0, 100), UDim2.fromOffset(60, 24), Color3.fromRGB(255, 190, 60), true)
	percent.TextXAlignment = Enum.TextXAlignment.Right

	local barBg = Instance.new("Frame")
	barBg.Position = UDim2.fromOffset(24, 134)
	barBg.Size = UDim2.new(1, -48, 0, 14)
	barBg.BackgroundColor3 = Color3.fromRGB(30, 30, 34)
	barBg.Parent = main
	round(barBg, 4)
	local fill = Instance.new("Frame")
	fill.Size = UDim2.fromScale(0, 1)
	fill.BackgroundColor3 = ORANGE
	fill.Parent = barBg
	round(fill, 4)
	local grad = Instance.new("UIGradient")
	grad.Color = ColorSequence.new(Color3.fromRGB(255, 110, 20), Color3.fromRGB(255, 200, 50))
	grad.Parent = fill

	local logBox = Instance.new("Frame")
	logBox.Position = UDim2.fromOffset(24, 160)
	logBox.Size = UDim2.new(1, -48, 0, 130)
	logBox.BackgroundColor3 = Color3.fromRGB(10, 10, 16)
	logBox.Parent = main
	round(logBox, 14)
	stroke(logBox, Color3.fromRGB(40, 40, 50), 1)
	label(logBox, "LIVE ACTIVITY", 11, UDim2.fromOffset(16, 10), UDim2.fromOffset(200, 16), Color3.fromRGB(160, 165, 180), true)

	local list = Instance.new("Frame")
	list.BackgroundTransparency = 1
	list.Position = UDim2.fromOffset(16, 34)
	list.Size = UDim2.new(1, -110, 1, -44)
	list.Parent = logBox

	local cornerIcon = Instance.new("Frame")
	cornerIcon.Position = UDim2.new(1, -76, 1, -76)
	cornerIcon.Size = UDim2.fromOffset(60, 60)
	cornerIcon.BackgroundColor3 = Color3.fromRGB(14, 18, 36)
	cornerIcon.Parent = logBox
	round(cornerIcon, 14)
	stroke(cornerIcon, ORANGE, 2)
	local cornerText = label(cornerIcon, "🎃", 30, UDim2.fromScale(0, 0), UDim2.fromScale(1, 1), Color3.new(1, 1, 1), true)
	cornerText.TextXAlignment = Enum.TextXAlignment.Center
	local layout = Instance.new("UIListLayout")
	layout.Padding = UDim.new(0, 4)
	layout.VerticalAlignment = Enum.VerticalAlignment.Bottom
	layout.Parent = list

	local function addLog(text)
		local row = Instance.new("Frame")
		row.BackgroundTransparency = 1
		row.Size = UDim2.new(1, 0, 0, 18)
		row.Parent = list
		local dot = Instance.new("Frame")
		dot.Position = UDim2.fromOffset(0, 5)
		dot.Size = UDim2.fromOffset(8, 8)
		dot.BackgroundColor3 = Color3.fromRGB(255, 190, 60)
		dot.Parent = row
		round(dot, 4)
		label(row, text, 13, UDim2.fromOffset(18, 0), UDim2.new(1, -18, 1, 0), Color3.fromRGB(220, 225, 235))
	end

	label(main, "Ready to run", 13, UDim2.fromOffset(48, 302), UDim2.fromOffset(300, 22), Color3.fromRGB(160, 165, 180))
	local footDot = Instance.new("Frame")
	footDot.Position = UDim2.fromOffset(26, 309)
	footDot.Size = UDim2.fromOffset(10, 10)
	footDot.BackgroundColor3 = Color3.fromRGB(60, 220, 150)
	footDot.Parent = main
	round(footDot, 5)

	local steps = {
		{ 15, "Halloween starting..." },
		{ 45, "Loading config..." },
		{ 75, "Loading features..." },
		{ 100, "Done" },
	}
	for _, step in ipairs(steps) do
		status.Text = step[2]
		addLog(step[2])
		TweenService:Create(fill, TweenInfo.new(0.6), { Size = UDim2.fromScale(step[1] / 100, 1) }):Play()
		percent.Text = step[1] .. "%"
		task.wait(0.8)
	end
	task.wait(0.4)
	gui:Destroy()
	end)
	if not okLoad then warn("[Halloween] Loading error: " .. tostring(errLoad)) end
	if loaderGui then pcall(function() loaderGui:Destroy() end) end -- không để loading che menu
	loadingDone = true -- báo hiệu loading xong
end)

-- Chờ loading chạy xong rồi mới dựng và hiện menu
do
	local waited = 0
	repeat task.wait(0.05); waited = waited + 0.05 until loadingDone or waited > 15 -- chống kẹt
end
if loaderGui then pcall(function() loaderGui:Destroy() end) end

-- ========== HALLOWEEN MENU ==========
-- Halloween_Menu.lua
-- Giao diện menu Halloween (chỉ là UI). Các công tắc ghi giá trị vào getgenv().Halloween.
-- Chạy sau file Halloween.lua.

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")

local cfg = ENV.Halloween or {}
cfg.Setting = cfg.Setting or {}
cfg.Customize = cfg.Customize or {
	["Menu Position"] = "Center", ["Menu Offset X"] = 0, ["Menu Offset Y"] = 0, ["Menu Scale"] = 100,
	["Logo Position"] = "Left", ["Logo Size"] = 44, ["Logo Draggable"] = true, ["Logo Spin"] = true, ["Logo Glow"] = true,
}
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local C = {
	bg = Color3.fromRGB(14, 9, 8),
	panel = Color3.fromRGB(26, 15, 10),
	card = Color3.fromRGB(34, 20, 12),
	orange = Color3.fromRGB(255, 140, 20),
	border = Color3.fromRGB(255, 94, 10), -- màu viền chung (cam đỏ như ảnh)
	border2 = Color3.fromRGB(255, 130, 30),
	yellow = Color3.fromRGB(255, 200, 50),
	text = Color3.fromRGB(245, 235, 225),
	sub = Color3.fromRGB(170, 150, 135),
	off = Color3.fromRGB(80, 68, 64),
}

local function new(class, props, parent)
	local o = Instance.new(class)
	for k, v in pairs(props) do o[k] = v end
	o.Parent = parent
	return o
end
local function corner(o, r) new("UICorner", { CornerRadius = UDim.new(0, r) }, o) end
local function stroke(o, col, t) return new("UIStroke", { Color = col, Thickness = t }, o) end
local function fireStroke(o, t)
	return stroke(o, C.border, t)
end
local function label(parent, text, size, pos, sz, col, bold)
	return new("TextLabel", {
		BackgroundTransparency = 1, Text = text, TextSize = size,
		Font = bold and Enum.Font.GothamBold or Enum.Font.Gotham,
		TextColor3 = col or C.text, TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd, Position = pos, Size = sz,
	}, parent)
end

-- Dọn menu cũ (nếu chạy lại script) để không bị trùng GUI / phím tắt
if type(ENV.HalloweenMenuCleanup) == "function" then pcall(ENV.HalloweenMenuCleanup) end
local old = playerGui:FindFirstChild("HalloweenMenu")
if old then old:Destroy() end

local connections = {}
local function track(conn) connections[#connections + 1] = conn; return conn end

local gui = new("ScreenGui", { Name = "HalloweenMenu", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 1 }, playerGui)

-- ===== Khung chính =====
local main = new("Frame", {
	AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
	Size = UDim2.fromOffset(700, 500), BackgroundColor3 = C.bg,
}, gui)
corner(main, 16)
local menuScale = new("UIScale", { Scale = 1 }, main)
local userScale = 1
local function fitMenuToScreen()
    local camera = workspace.CurrentCamera
    if not camera then return end
    local viewport = camera.ViewportSize
    menuScale.Scale = math.clamp(math.min((viewport.X - 16) / 700, (viewport.Y - 16) / 500), 0.45, 1) * userScale
end
fitMenuToScreen()
if workspace.CurrentCamera then
    track(workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(fitMenuToScreen))
end
fireStroke(main, 3)
-- Viền thứ 2 (vòng ngoài mảnh) tạo hiệu ứng viền đôi giống ảnh
do
	local ring = new("Frame", {
		Name = "OuterRing", BackgroundTransparency = 1, ZIndex = 0,
		Position = UDim2.fromOffset(-7, -7), Size = UDim2.new(1, 14, 1, 14),
	}, main)
	corner(ring, 22)
	stroke(ring, C.border2, 1.5)
end
new("UIGradient", {
	Color = ColorSequence.new(Color3.fromRGB(34, 12, 6), Color3.fromRGB(10, 6, 6)), Rotation = 90,
}, main)
local function pumpkin(pos, anchor)
	local l = new("TextLabel", {
		BackgroundTransparency = 1, Text = "🎃", TextSize = 46, ZIndex = 20,
		AnchorPoint = anchor, Position = pos, Size = UDim2.fromOffset(52, 52),
	}, main)
	return l
end
pumpkin(UDim2.new(0, 6, 0, 8), Vector2.new(0.5, 0.5))
pumpkin(UDim2.new(1, -6, 1, -8), Vector2.new(0.5, 0.5))
-- Bí ngô trang trí thêm ở viền trên/dưới menu
local function pumpkinDecoration(text, pos, size, rotation)
	local p = new("TextLabel", {
		BackgroundTransparency = 1, Text = text, TextSize = size,
		Rotation = rotation or 0, ZIndex = 5,
		AnchorPoint = Vector2.new(0.5, 0.5), Position = pos,
		Size = UDim2.fromOffset(size + 12, size + 12),
	}, main)
	return p
end
pumpkinDecoration("🎃", UDim2.new(0, 178, 0, 6), 28, -12)
pumpkinDecoration("🦇", UDim2.new(0.5, 0, 0, 5), 24, 0)
pumpkinDecoration("🎃", UDim2.new(1, -178, 1, -5), 30, 12)
pumpkinDecoration("🕸️", UDim2.new(0, 8, 1, -58), 26, 0)

-- ===== Sidebar =====
local side, content, pageHolder -- dùng chung với phần thu gọn bên dưới
side = new("Frame", {
	Position = UDim2.fromOffset(10, 10), Size = UDim2.fromOffset(174, 480), BackgroundColor3 = C.panel,
}, main)
corner(side, 12)
fireStroke(side, 2)

label(side, "🎃 Halloween", 20, UDim2.fromOffset(12, 8), UDim2.new(1, -24, 0, 26), C.orange, true)
label(side, "Blox Fruits  v1.0", 12, UDim2.fromOffset(14, 34), UDim2.new(1, -24, 0, 16), C.sub)

local tabList = new("ScrollingFrame", {
	BackgroundTransparency = 1, Position = UDim2.fromOffset(8, 62), Size = UDim2.new(1, -16, 1, -134),
	ScrollBarThickness = 3, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, BorderSizePixel = 0,
}, side)
new("UIListLayout", { Padding = UDim.new(0, 4) }, tabList)

-- ===== Hồ sơ người chơi (dưới sidebar) =====
do
	local prof = new("Frame", {
		Position = UDim2.new(0, 8, 1, -58), Size = UDim2.new(1, -16, 0, 50), BackgroundColor3 = C.bg,
	}, side)
	corner(prof, 10)
	fireStroke(prof, 1.5)
	local av = new("ImageLabel", {
		Position = UDim2.fromOffset(8, 7), Size = UDim2.fromOffset(36, 36), BackgroundColor3 = C.card,
	}, prof)
	corner(av, 18)
	task.spawn(function()
		local ok, img = pcall(Players.GetUserThumbnailAsync, Players, player.UserId,
			Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
		if ok then av.Image = img end
	end)
	label(prof, player.DisplayName, 13, UDim2.fromOffset(52, 8), UDim2.new(1, -58, 0, 18), C.text, true)
	label(prof, "Blox Fruits", 11, UDim2.fromOffset(52, 27), UDim2.new(1, -58, 0, 14), C.sub)
end

-- ===== Nội dung =====
content = new("Frame", {
	Position = UDim2.fromOffset(192, 10), Size = UDim2.fromOffset(498, 480), BackgroundTransparency = 1,
}, main)

local header = new("Frame", { Size = UDim2.new(1, 0, 0, 44), BackgroundColor3 = C.panel }, content)
corner(header, 12)
fireStroke(header, 2)
local title = label(header, "Setting", 17, UDim2.fromOffset(14, 0), UDim2.new(0, 150, 1, 0), C.text, true)
local headerLogo = new("ImageLabel", {
	Name = "HubLogo", BackgroundTransparency = 1,
	Position = UDim2.fromOffset(10, 11), Size = UDim2.fromOffset(22, 22),
	Image = "rbxassetid://105974078675706", ScaleType = Enum.ScaleType.Fit,
}, header)
title.Position = UDim2.fromOffset(38, 0)
title.Size = UDim2.new(0, 125, 1, 0)

local search = new("TextBox", {
	Position = UDim2.new(1, -250, 0.5, -15), Size = UDim2.fromOffset(150, 30), BackgroundColor3 = C.bg,
	PlaceholderText = "Search", PlaceholderColor3 = C.sub, Text = "", TextColor3 = C.text,
	Font = Enum.Font.Gotham, TextSize = 13, ClearTextOnFocus = false,
}, header)
corner(search, 8)
stroke(search, C.border, 1)

local function headerButton(text, x)
	local b = new("TextButton", {
		Position = UDim2.new(1, x, 0.5, -15), Size = UDim2.fromOffset(34, 30), BackgroundColor3 = C.bg,
		Text = text, TextColor3 = C.orange, Font = Enum.Font.GothamBold, TextSize = 16,
	}, header)
	corner(b, 8)
	stroke(b, C.border, 1)
	return b
end
local minBtn = headerButton("-", -84)
local closeBtn = headerButton("X", -44)
local toggleButton
local collapsed = false

-- Nút "-": thu gọn menu (chỉ còn thanh tiêu đề), khi thu gọn nút đổi thành "+" để mở lại.
local expandedPos, expandedAnchor -- vị trí menu trước khi thu nhỏ
local function setCollapsed(v)
	if v and not collapsed then expandedPos, expandedAnchor = main.Position, main.AnchorPoint end
	collapsed = v
	minBtn.Text = v and "+" or "-"
	side.Visible = not v
	pageHolder.Visible = not v
	for _, c in ipairs(main:GetChildren()) do
		if c:IsA("TextLabel") then c.Visible = not v end -- bí ngô/dơi trang trí
	end
	main.Size = v and UDim2.fromOffset(700, 64) or UDim2.fromOffset(700, 500)
	content.Position = v and UDim2.fromOffset(101, 10) or UDim2.fromOffset(192, 10)
	if v then
		-- thanh thu nhỏ: giữa, sát phía trên màn hình (như ảnh), không nằm giữa màn hình
		main.AnchorPoint = Vector2.new(0.5, 0)
		main.Position = UDim2.new(0.5, 0, 0, 26)
	elseif expandedPos then
		main.AnchorPoint, main.Position = expandedAnchor, expandedPos
	end
end
minBtn.MouseButton1Click:Connect(function() setCollapsed(not collapsed) end)

-- Nút "X": xóa hoàn toàn menu (hủy GUI và ngắt mọi kết nối).
local restoreNotifications
local function destroyMenu()
	if restoreNotifications then pcall(restoreNotifications) end
	for _, c in ipairs(connections) do pcall(function() c:Disconnect() end) end
	table.clear(connections)
	ENV.HalloweenMenuCleanup = nil
	gui:Destroy()
end
ENV.HalloweenMenuCleanup = destroyMenu
local showDeleteConfirm -- gán sau khi có hàm ngôn ngữ
closeBtn.MouseButton1Click:Connect(function()
	if showDeleteConfirm then showDeleteConfirm() end -- không tự đóng, phải xác nhận
end)

-- Nút logo nổi: luôn hiện, bấm để đóng/mở menu (không cần bấm X). Dùng được cả chuột và cảm ứng.
local LOGO_ORANGE = Color3.fromRGB(255, 120, 10)
local logoGlow = new("Frame", {
	Name = "HalloweenLogoGlow", AnchorPoint = Vector2.new(0.5, 0.5), BackgroundColor3 = LOGO_ORANGE,
	BackgroundTransparency = 0.65, ZIndex = 49, Active = false,
}, gui)
new("UICorner", { CornerRadius = UDim.new(0.5, 0) }, logoGlow)
toggleButton = new("ImageButton", {
	Name = "HalloweenToggleButton", AnchorPoint = Vector2.new(0.5, 0.5),
	Size = UDim2.fromOffset(44, 44), Position = UDim2.new(0, 34, 0.5, 0),
	BackgroundColor3 = LOGO_ORANGE,
	Image = "rbxassetid://105974078675706", ScaleType = Enum.ScaleType.Fit,
	AutoButtonColor = true, ZIndex = 50,
}, gui)
new("UICorner", { CornerRadius = UDim.new(0.5, 0) }, toggleButton)
stroke(toggleButton, Color3.fromRGB(255, 200, 70), 3)

-- Bấm logo = ẩn/hiện menu; kéo logo = di chuyển (nếu bật Logo Draggable)
-- Nhấn giữ logo (~0.5s) = hiện danh sách các chức năng đang bật (code panel nằm ở cuối file)
local wasDragged = false
local holdTriggered = false
local HOLD_TIME = 0.5
local activePanel, showActivePanel, hideActivePanel -- gán ở phần "Danh sách chức năng đang bật"
toggleButton.MouseButton1Click:Connect(function()
	if holdTriggered then holdTriggered = false return end -- vừa giữ lâu để xem danh sách, không đóng/mở menu
	if wasDragged then wasDragged = false return end
	if activePanel and activePanel.Visible then hideActivePanel() return end -- bấm logo khi đang hiện danh sách = đóng danh sách
	main.Visible = not main.Visible
end)
do
	local dragging, moved, startMouse, startPos = false, false, nil, nil
	local holding, pressId = false, 0
	toggleButton.InputBegan:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			wasDragged = false
			holdTriggered = false
			moved = false
			holding = true
			pressId = pressId + 1
			local myId = pressId
			if cfg.Customize["Logo Draggable"] then
				dragging, moved, startMouse, startPos = true, false, i.Position, toggleButton.Position
			end
			task.delay(HOLD_TIME, function()
				if holding and pressId == myId and not moved and showActivePanel then
					holdTriggered = true
					showActivePanel()
				end
			end)
		end
	end)
	track(UIS.InputChanged:Connect(function(i)
		if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
			local d = i.Position - startMouse
			if d.Magnitude > 6 then moved = true end
			if moved then
				toggleButton.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
			end
		end
	end))
	track(UIS.InputEnded:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			if dragging then wasDragged = moved end
			dragging = false
			holding = false
		end
	end))
end

-- Logo quay + phát sáng (nhịp thở)
track(RunService.Heartbeat:Connect(function(dt)
	if cfg.Customize["Logo Spin"] then
		toggleButton.Rotation = (toggleButton.Rotation + dt * 90) % 360
	elseif toggleButton.Rotation ~= 0 then
		toggleButton.Rotation = 0
	end
	local glow = cfg.Customize["Logo Glow"]
	logoGlow.Visible = glow and toggleButton.Visible
	if glow then
		local pulse = (math.sin(os.clock() * 3) + 1) / 2
		local sz = toggleButton.Size.X.Offset + 10 + pulse * 10
		logoGlow.Size = UDim2.fromOffset(sz, sz)
		logoGlow.Position = toggleButton.Position
		logoGlow.BackgroundTransparency = 0.8 - pulse * 0.25
	end
end))

pageHolder = new("Frame", {
	Position = UDim2.fromOffset(0, 52), Size = UDim2.new(1, 0, 1, -52), BackgroundTransparency = 1,
}, content)

-- ===== Kéo menu bằng header =====
do
	local dragging, startPos, startMouse
	header.InputBegan:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			dragging, startPos, startMouse = true, main.Position, i.Position
		end
	end)
	track(UIS.InputChanged:Connect(function(i)
		if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
			local d = i.Position - startMouse
			main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
		end
	end))
	track(UIS.InputEnded:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			dragging = false
		end
	end))
end

-- ===== Ngôn ngữ =====
local LANGS = { "Tiếng Việt", "English" }
local LANG_SHORT = { ["Tiếng Việt"] = "VI", ["English"] = "EN" }
local TAB_VI = {
	Farm = "Cày", Mastery = "Thông thạo", Material = "Nguyên liệu", ["Setting Farm"] = "Cài đặt cày", PvP = "PvP", Melee = "Võ",
	Escape = "Né tránh", Skills = "Kỹ năng", Stats = "Chỉ số", Player = "Người chơi", Movement = "Di chuyển",
	Quest = "Nhiệm vụ", Boss = "Boss", Fruit = "Trái ác quỷ", Sword = "Kiếm",
	Inventory = "Kho đồ", Haki = "Haki", Observation = "Quan sát", Race = "Chủng tộc", Draco = "Draco",
	Raid = "Raid", Dungeon = "Hầm ngục", Boat = "Thuyền", SeaEvent = "Sự kiện biển", Leviathan = "Leviathan",
	Mirage = "Đảo ảo ảnh", Kitsune = "Kitsune", Prehistoric = "Tiền sử", Fishing = "Câu cá", Chest = "Rương",
	Items = "Lấy vật phẩm", Hop = "Đổi server", ESP = "ESP", Webhook = "Webhook", Setting = "Cài đặt", Customize = "Tùy chỉnh", Misc = "Khác",
}
local function isVI() return cfg.Setting and cfg.Setting["Language"] ~= "English" end
local function tabName(section)
	if isVI() then return TAB_VI[section] or section end
	return section
end
local applyLanguage -- gán sau khi tạo xong các tab
local langRefreshers = {} -- hàm cập nhật chữ cho các control tự dựng khi đổi ngôn ngữ

-- ===== Dòng điều khiển =====
local Hooks = {} -- hàm áp dụng ngay khi đổi cài đặt (gán ở cuối file)
local DISPLAY = { -- tên hiển thị khác với tên khoá cấu hình
	["Auto Farm Portal Sea 3"] = "Auto Farm dùng cổng dịch chuyển (Sea 3)",
	["Auto Travel Sea By Level"] = "Tự qua Sea theo level (cổng Sea)",
	["Home Teleport Auto Set Spawn"] = "Home Teleport: tự đặt điểm nhà",
	["Auto Accept Quest Level"] = "Nhận nhiệm vụ (Accept Quest)",
	["Start Farm"] = "Bắt đầu farm (Start Farm)",
	["No Fog"] = "Không sương mù (No Fog)",
	["Observation Haki Display"] = "Hiển thị Haki Quan Sát",
	["Auto Dodge During Skill Cast"] = "Né khi quái thi triển kỹ năng",
	["Boat Protection Health %"] = "Ngưỡng bảo vệ thuyền (%)",
	["Dragonstorm Sea Event Range"] = "Tầm dùng Dragonstorm (Sea Event)",
	["Webhook Heart"] = "Webhook Heart",
	["Webhook Scroll"] = "Webhook Scroll",
	["Mastery Health %"] = "% Máu hồi (Mastery Health %)",
	["Attack Speed"] = "Tốc độ đánh (Attack Speed)",
	["Fast Attack Delay"] = "Nghỉ giữa 2 nhịp đánh - Custom (giây)",
	["Double Attack Gap"] = "Khoảng nghỉ giữa 2 đòn (giây)",
	["Skill Delay"] = "Nghỉ giữa 2 kỹ năng (giây, 0 = tự động)",
	["Start Farm Material"] = "Bắt đầu farm nguyên liệu",
	["Start Farm Mastery"] = "Bắt đầu farm thông thạo",
}
-- Nguyên liệu theo từng sea (ghi theo trí nhớ về game, sai thì sửa ở đây). Không nhận ra sea thì hiện đủ hết.
local MATERIALS_BY_SEA = {
	[2753915549] = { "Magma Ore", "Fish Tail", "Scrap Metal", "Leather", "Angel Wings" }, -- Sea 1
	[4442272183] = { "Scrap Metal", "Leather", "Magma Ore", "Radioactive Material", "Mystic Droplet", "Vampire Fangs" }, -- Sea 2
	[7449423635] = { "Scrap Metal", "Leather", "Fish Tail", "Conjured Cocoa", "Dragon Scale", "Gunpowder", "Mini Tusk", "Demonic Wisp" }, -- Sea 3
}
local MATERIALS_ALL = { "Magma Ore", "Fish Tail", "Scrap Metal", "Leather", "Angel Wings", "Mystic Droplet", "Radioactive Material",
	"Vampire Fangs", "Demonic Wisp", "Conjured Cocoa", "Dragon Scale", "Gunpowder", "Mini Tusk" }
local OPTION_VI = { ["Blox Fruit"] = "Trái (Blox Fruit)", Gun = "Súng (Gun)" } -- chữ hiển thị tiếng Việt cho ô chọn vũ khí Mastery
local OPTIONS = {
	["Select Method Farm"] = { "Level Farm", "Farm Bones", "Farm Katakuri", "Farm Tyrant of the Skies", "Aura Farm" },
	["Select Material"] = MATERIALS_BY_SEA[game.PlaceId] or MATERIALS_ALL, -- chỉ liệt kê nguyên liệu có ở sea đang đứng
	["Select Mastery Weapon"] = { "Blox Fruit", "Gun" },
	["Attack Speed"] = { "Custom", "Slow", "Normal", "Fast", "Max" },
	["Menu Position"] = { "Center", "Top Left", "Top", "Top Right", "Bottom Left", "Bottom", "Bottom Right" },
	["Logo Position"] = { "Left", "Right", "Top", "Bottom" },
	["Select Weapon"] = { "Melee", "Blox Fruit", "Sword", "Gun" },
	["Select Sea Level"] = { "1", "2", "3", "4", "5", "6" },
	["Select Boat"] = { "Dinghy", "Sloop", "Beast Hunter", "Guardian", "Pirate Brigade", "Pirate Grand Brigade", "Marine Brigade", "Marine Grand Brigade" },
}
local UNIMPL = { -- tính năng chưa có code chạy: menu ghi chú "[chưa có]" để không bấm nhầm
	["Account Buy Chip"] = true,
	["Account Pick Slot Raid"] = true,
	["Account Start Dungeon"] = true,
	["Attack By DragonStorm"] = true,
	["Attack By Soul Guitar"] = true,
	["Attack Multi Segments Leviathan"] = true,
	["Auto Active Race With Host"] = true,
	["Auto Attack Dungeon"] = true,
	["Auto Attack Leviathan"] = true,
	["Auto Awake Fruit"] = true,
	["Auto Awakened Bosses"] = true,
	["Auto Bartilo Quest"] = true,
	["Auto Buy Bait"] = true,
	["Auto Buy Chip and Attack Law"] = true,
	["Auto Buy Gear"] = true,
	["Auto Buy Gear Draco"] = true,
	["Auto Buy Spy"] = true,
	["Auto CDK"] = true,
	["Auto Change Dragonstorm When Kill Boat"] = true,
	["Auto Change Dragonstorm With Skull Guitar"] = true,
	["Auto Choose Gear Draco"] = true,
	["Auto Choose Gears"] = true,
	["Auto Citizen Quest"] = true,
	["Auto Collect Azure Ember"] = true,
	["Auto Collect Soul Ember"] = true,
	["Auto Complete Angler Quest"] = true,
	["Auto Craft Item Shark Anchor"] = true,
	["Auto Craft Potions"] = true,
	["Auto Craft Rings"] = true,
	["Auto Craft Rod"] = true,
	["Auto Crafting Volcanic Magnet"] = true,
	["Auto Dark Blade V2"] = true,
	["Auto Dark Blade V3"] = true,
	["Auto Deliver Leviathan Heart"] = true,
	["Auto Destroy IDK"] = true,
	["Auto Dressrosa Quest"] = true,
	["Auto Eat Fruit To Do Quest"] = true,
	["Auto Event Prehistoric Island"] = true,
	["Auto Farm Law Boss"] = true,
	["Auto Find Leviathan"] = true,
	["Auto Find Leviathan Gate"] = true,
	["Auto Finish Train Draco Quest"] = true,
	["Auto Finish Train Quest"] = true,
	["Auto Fire Shoot Heart Leviathan"] = true,
	["Auto Fish Slap Minigame"] = true,
	["Auto Fishing"] = true,
	["Auto Get Cyborg Hop Collect Chest"] = true,
	["Auto Get Fully Cyborg"] = true,
	["Auto Get Rainbow Haki"] = true,
	["Auto Ignite Hydra Torches"] = true,
	["Auto Join Dungeon"] = true,
	["Auto Kitsune Statue"] = true,
	["Auto Midnight Blade"] = true,
	["Auto Open Leviathan Gate"] = true,
	["Auto Pirate Raid"] = true,
	["Auto Pull Lever"] = true,
	["Auto Quest Dragon Hunter"] = true,
	["Auto Random Rings"] = true,
	["Auto Reconnect Dungeon"] = true,
	["Auto Relic Event"] = true,
	["Auto Rengoku"] = true,
	["Auto Repair Ur Ship"] = true,
	["Auto Reset Character"] = true,
	["Auto SGT"] = true,
	["Auto Saber"] = true,
	["Auto Sea Event"] = true,
	["Auto Sea Event With Friend"] = true,
	["Auto Secret Quest"] = true,
	["Auto Secret Quest Boss"] = true,
	["Auto Secret Quest Side"] = true,
	["Auto Select Buff"] = true,
	["Auto Sell Fishing"] = true,
	["Auto Sharkman Master"] = true,
	["Auto Slap Battle"] = true,
	["Auto Soul Guitar"] = true,
	["Auto Spawn Kitsune Island"] = true,
	["Auto Start Leviathan"] = true,
	["Auto Summon Soul Ember"] = true,
	["Auto TTK"] = true,
	["Auto Teleport To Door"] = true,
	["Auto Touch Pad Haki"] = true,
	["Auto Trade Azure Ember"] = true,
	["Auto Trade Bone"] = true,
	["Auto Trade Spy"] = true,
	["Auto Translate"] = true,
	["Auto Trial"] = true,
	["Auto Trial Draco"] = true,
	["Auto Turn On V3 Near Door"] = true,
	["Auto Tushita"] = true,
	["Auto Tween Speed"] = true,
	["Auto Tween To Event Fishing Spot"] = true,
	["Auto UP Observation V2"] = true,
	["Auto Upgrade Gun Inventory"] = true,
	["Auto Upgrade Race V2-V3"] = true,
	["Auto Upgrade Race V2-V3 Draco"] = true,
	["Auto Upgrade Sword Inventory"] = true,
	["Auto Use Potions"] = true,
	["Auto Use Rod Skill"] = true,
	["Auto Yama"] = true,
	["Auto Yoru Mini"] = true,
	["Auto Yoru Mini (Hop Server)"] = true,
	["Auto Zou Quest"] = true,
	["Awakened Boss Hop"] = true,
	["Awakened Boss Mode"] = true,
	["Boat Repair Health"] = true,
	["Boat Repair No Sea Event"] = true,
	["Change Size Reel"] = true,
	["Collect Chest When Server Spawn God's Chalice or Fist of Darkness"] = true,
	["Craft All Haki Skins"] = true,
	["Destroy Rocks"] = true,
	["Distance X"] = true,
	["Distance Z"] = true,
	["Dojo Continuous Sailing"] = true,
	["Draco Train Mode"] = true,
	["Draco V3 Terror Skill"] = true,
	["Draco V3 Terror Weapon"] = true,
	["Drive Boat To Hydra"] = true,
	["Drive Boat To Tiki"] = true,
	["Drop Fruit When Inv Full"] = true,
	["Escape Dungeon Skills"] = true,
	["Escape Rough Sea"] = true,
	["Escape Sea Beast"] = true,
	["Escape Terror Shark"] = true,
	["Escape Tyrant Skills"] = true,
	["Farm Elite Indra"] = true,
	["Farm Observation Hop Delay"] = true,
	["Farm Observation [ Hop Server ]"] = true,
	["FastTweenBoat (risk)"] = true,
	["FastTweenBoat Speed"] = true,
	["Find Chest Farm Darkbeard"] = true,
	["Fully Event Prehistoric Island"] = true,
	["Fully Trial Draco"] = true,
	["Get Fruit In Inventory Low Beli"] = true,
	["Hop Find Berry"] = true,
	["Hop Find Less Eyes for Tyrant"] = true,
	["Hop Server Get Ghoul"] = true,
	["Hop Server Region"] = true,
	["Hop Server [ Haki color or Legendary Sword]"] = true,
	["Hop Server [Trial Or Pull Lever]"] = true,
	["Hop Sever Raid"] = true,
	["Ignore Craft Volcanic Magnet"] = true,
	["Ignore Craft Volcanic Magnet Draco"] = true,
	["Ignore Ship Raid Sea 2"] = true,
	["Inf Geppo"] = true,
	["Inf Soru"] = true,
	["Instant Kill Boss Dungeon (RISK)"] = true,
	["Instant Kill Relic Golem"] = true,
	["Instant Teleport To Hub After Result"] = true,
	["InstantKill Island 4-5 Raid"] = true,
	["Interface Theme"] = true,
	["Just Use Skill when Player Active Ken"] = true,
	["Kill At"] = true,
	["Kill Aura Only Raid And Volcano"] = true,
	["Kill Aura With DragonStorm"] = true,
	["Kill players When complete Trial"] = true,
	["Levi Find Direction"] = true,
	["Leviathan Heart Destination"] = true,
	["Max Missing Tyrant Eyes"] = true,
	["Min Player Join Dungeon"] = true,
	["Multi Find Leviathan"] = true,
	["Multi Trial"] = true,
	["No Fishing Animations"] = true,
	["No Frog"] = true,
	["Noti Profile"] = true,
	["Party Dungeon Enabled"] = true,
	["Party Dungeon Host"] = true,
	["Party Dungeon Members"] = true,
	["Reset Character Buy Boat"] = true,
	["Select Fishing Rod to Craft"] = true,
	["Select Gear V4"] = true,
	["Select Sea Events"] = true,
	["Spam Join"] = true,
	["Stack Train With Trial Race"] = true,
	["Start Craft Haki Skin"] = true,
	["Teleport Acient Clock"] = true,
	["Teleport Boat Other CFrame if Rough Sea"] = true,
	["Teleport Frozen Dimension"] = true,
	["Teleport Player"] = true,
	["Time Delay Kill"] = true,
	["Time Hop Server"] = true,
	["Tween Boat To Frozen Dimension"] = true,
	["Tween Safe if have Items"] = true,
	["Tween Until Have Sea Event"] = true,
	["Use Cannon to Break Vases"] = true,
	["Use Click M1 Fruit For Sea Event"] = true,
	["Use Click M1 Fruit Leviathan"] = true,
	["Use Click M1 Skull Guitar For Sea Event"] = true,
	["Use Click M1 Skull Guitar Leviathan"] = true,
	["Use DragonStorm Leviathan"] = true,
	["Use Dragonstorm For Sea Event"] = true,
	["Use Method Teleport"] = true,
	["Use Your Boat Beast Hunter"] = true,
	["Value Damage Multi Segments"] = true,
	["Values Azure Ember"] = true,
	["Webhook Destroy IDK"] = true,
	["Webhook Find Leviathan"] = true,
	["Webhook Find Mirage"] = true,
	["Webhook Find Prehistoric Island"] = true,
	["Webhook Fishing Catch"] = true,
	["Webhook Random Fruit"] = true,
	["Webhook Store Fruit"] = true,
	["Will Back When over 10km"] = true,
}
local function fireHook(key)
	local h = Hooks[key]
	if h then pcall(h) end
end
local function addRow(card, section, key, value, rows)
	local row = new("Frame", { Size = UDim2.new(1, 0, 0, 34), BackgroundTransparency = 1 }, card)
	label(row, (DISPLAY[key] or key) .. (UNIMPL[key] and "  [chưa có]" or ""), 13, UDim2.fromOffset(0, 0), UDim2.new(1, -84, 1, 0))
	rows[#rows + 1] = { frame = row, name = key:lower() }

	if type(value) == "boolean" then
		local sw = new("TextButton", {
			AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.fromOffset(40, 20),
			Text = "", AutoButtonColor = false, BackgroundColor3 = value and C.orange or C.off,
		}, row)
		corner(sw, 10)
		local knob = new("Frame", {
			Size = UDim2.fromOffset(14, 14), BackgroundColor3 = Color3.new(1, 1, 1),
			Position = value and UDim2.fromOffset(23, 3) or UDim2.fromOffset(3, 3),
		}, sw)
		corner(knob, 7)
		sw.MouseButton1Click:Connect(function()
			local v = not cfg[section][key]
			cfg[section][key] = v
			fireHook(key)
			local info = TweenInfo.new(0.15)
			TweenService:Create(sw, info, { BackgroundColor3 = v and C.orange or C.off }):Play()
			TweenService:Create(knob, info, { Position = v and UDim2.fromOffset(23, 3) or UDim2.fromOffset(3, 3) }):Play()
		end)
	elseif section == "Setting" and key == "Language" then
		-- Chọn 1 trong 2 ngôn ngữ: VI / EN
		local btns = {}
		local function refresh()
			for lang, b in pairs(btns) do
				local on = cfg[section][key] == lang
				b.BackgroundColor3 = on and C.orange or C.bg
				b.TextColor3 = on and Color3.new(1, 1, 1) or C.sub
			end
		end
		for i, lang in ipairs(LANGS) do
			local b = new("TextButton", {
				AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, i == 1 and -42 or 0, 0.5, 0),
				Size = UDim2.fromOffset(38, 22), Text = LANG_SHORT[lang], Font = Enum.Font.GothamBold,
				TextSize = 12, AutoButtonColor = false,
			}, row)
			corner(b, 6)
			stroke(b, C.border, 1)
			btns[lang] = b
			b.MouseButton1Click:Connect(function()
				cfg[section][key] = lang
				refresh()
				if applyLanguage then applyLanguage() end
			end)
		end
		refresh()
	elseif section == "Setting Farm" and key == "Select Weapon" then
		-- Ô vuông chọn loại vũ khí, xếp thành cột dọc: Võ / Kiếm / Súng / Trái. Chỉ chọn được 1 loại; chọn loại khác thì loại cũ tự tắt.
		row.Size = UDim2.new(1, 0, 0, 30 + 4 * 42)
		local lbl = row:FindFirstChildOfClass("TextLabel")
		if lbl then lbl.Size = UDim2.new(1, 0, 0, 30); lbl.TextSize = 15 end
		cfg.WeaponSet = cfg.WeaponSet or { ["Melee"] = false, ["Sword"] = false, ["Gun"] = false, ["Blox Fruit"] = true }
		local bar = new("Frame", { Position = UDim2.fromOffset(0, 30), Size = UDim2.new(1, 0, 0, 4 * 42), BackgroundTransparency = 1 }, row)
		new("UIListLayout", { FillDirection = Enum.FillDirection.Vertical, Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }, bar)
		local WEAPONS = {
			{ "Melee", "Võ", "Melee" }, { "Sword", "Kiếm", "Sword" },
			{ "Gun", "Súng", "Gun" }, { "Blox Fruit", "Trái", "Fruit" },
		}
		local cells = {}
		local function syncSelected()
			-- Chỉ giữ đúng 1 loại: ưu tiên loại đang chọn, không có thì loại đầu tiên đang bật, cuối cùng là Blox Fruit
			local pick = cfg.WeaponSet[cfg[section][key]] and cfg[section][key] or nil
			if not pick then
				for _, w in ipairs(WEAPONS) do
					if cfg.WeaponSet[w[1]] then pick = w[1]; break end
				end
			end
			pick = pick or "Blox Fruit"
			for _, w in ipairs(WEAPONS) do cfg.WeaponSet[w[1]] = (w[1] == pick) end
			cfg[section][key] = pick
		end
		local function refresh()
			for _, w in ipairs(WEAPONS) do
				local c = cells[w[1]]
				local on = cfg.WeaponSet[w[1]] == true
				c.dot.BackgroundColor3 = on and C.orange or C.bg
				c.inner.Visible = on
				c.text.Text = isVI() and w[2] or w[3]
				c.text.TextColor3 = on and C.text or C.sub
			end
		end
		for i, w in ipairs(WEAPONS) do
			local cell = new("TextButton", {
				LayoutOrder = i, Size = UDim2.new(1, 0, 0, 36), BackgroundTransparency = 1, Text = "", AutoButtonColor = false,
			}, bar)
			local dot = new("Frame", { AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 0, 0.5, 0), Size = UDim2.fromOffset(28, 28), BackgroundColor3 = C.bg }, cell)
			corner(dot, 4)
			stroke(dot, C.border, 2)
			local inner = new("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(16, 16), BackgroundColor3 = Color3.new(1, 1, 1) }, dot)
			corner(inner, 2)
			local text = new("TextLabel", {
				BackgroundTransparency = 1, Position = UDim2.fromOffset(38, 0), Size = UDim2.new(1, -38, 1, 0),
				Font = Enum.Font.GothamBold, TextSize = 16, TextXAlignment = Enum.TextXAlignment.Left, Text = "",
			}, cell)
			cells[w[1]] = { dot = dot, inner = inner, text = text }
			cell.MouseButton1Click:Connect(function()
				-- Chọn loại này thì các loại khác tự tắt (và vũ khí đang cầm được đổi sang loại mới)
				cfg[section][key] = w[1]
				for _, x in ipairs(WEAPONS) do cfg.WeaponSet[x[1]] = (x[1] == w[1]) end
				refresh()
				fireHook(key)
			end)
		end
		syncSelected()
		refresh()
		langRefreshers[#langRefreshers + 1] = refresh
	elseif section == "Farm" and (key == "Select Method Farm" or key == "Select Material" or key == "Select Mastery Weapon") then
		-- Ô thả xuống chọn 1 mục: chạm tiêu đề để mở / đóng, chạm 1 dòng để chọn (chỉ chọn được 1)
		-- "Select Material" / "Select Mastery Weapon" nằm trong tab riêng (Nguyên liệu / Thông thạo) của tab Farm
		local isMat = key ~= "Select Method Farm"
		local METHODS, ITEM_H, isOpen = OPTIONS[key], 32, key ~= "Select Material"
		local found = false
		for _, n in ipairs(METHODS) do if n == cfg[section][key] then found = true end end
		if not found then cfg[section][key] = METHODS[1] end -- giá trị đã lưu không có ở sea này: về mục đầu
		local lbl = row:FindFirstChildOfClass("TextLabel")
		local function title()
			if lbl then lbl.Text = isMat and (key .. ": " .. tostring(cfg[section][key])) or "Select Method Farm:" end
		end
		if lbl then lbl.Size = UDim2.new(1, -40, 0, 34); lbl.TextSize = 14 end
		local head = new("TextButton", { Size = UDim2.new(1, 0, 0, 34), BackgroundTransparency = 1, Text = "", AutoButtonColor = false }, row)
		local chev = new("TextLabel", {
			AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0, 17), Size = UDim2.fromOffset(24, 24),
			BackgroundTransparency = 1, Text = "v", TextColor3 = C.orange, Font = Enum.Font.GothamBold, TextSize = 14,
		}, head)
		local list = new("Frame", { Position = UDim2.fromOffset(0, 38), Size = UDim2.new(1, 0, 0, #METHODS * ITEM_H), BackgroundTransparency = 1 }, row)
		new("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder }, list)
		local cells = {}
		local function refresh()
			for name, c in pairs(cells) do
				local on = cfg[section][key] == name
				c.dot.BackgroundColor3 = on and C.orange or C.bg
				c.text.TextColor3 = on and C.text or C.sub
				c.text.Text = (isVI() and key == "Select Mastery Weapon" and OPTION_VI[name]) or name
			end
			title()
		end
		local function resize()
			row.Size = UDim2.new(1, 0, 0, isOpen and (38 + #METHODS * ITEM_H) or 34)
			list.Visible = isOpen
			chev.Text = isOpen and "v" or ">"
		end
		for i, name in ipairs(METHODS) do
			local b = new("TextButton", { LayoutOrder = i, Size = UDim2.new(1, 0, 0, ITEM_H), BackgroundTransparency = 1, Text = "", AutoButtonColor = false }, list)
			local dot = new("Frame", { AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 6, 0.5, 0), Size = UDim2.fromOffset(12, 12), BackgroundColor3 = C.bg }, b)
			corner(dot, 6)
			stroke(dot, C.border, 1)
			local text = new("TextLabel", {
				BackgroundTransparency = 1, Position = UDim2.fromOffset(28, 0), Size = UDim2.new(1, -28, 1, 0),
				Font = Enum.Font.GothamBold, TextSize = 14, TextXAlignment = Enum.TextXAlignment.Left, Text = name,
			}, b)
			cells[name] = { dot = dot, text = text }
			b.MouseButton1Click:Connect(function()
				cfg[section][key] = name
				refresh()
				fireHook(key)
			end)
		end
		head.MouseButton1Click:Connect(function() isOpen = not isOpen; resize() end)
		refresh()
		resize()
		langRefreshers[#langRefreshers + 1] = refresh
	elseif OPTIONS[key] and (section == "Customize" or key == "Select Weapon" or key == "Attack Speed") then
		-- Bấm để chuyển qua lại giữa các lựa chọn
		local b = new("TextButton", {
			AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.fromOffset(96, 22),
			BackgroundColor3 = C.bg, Text = tostring(value), TextColor3 = C.yellow,
			Font = Enum.Font.GothamBold, TextSize = 12, AutoButtonColor = true,
		}, row)
		corner(b, 6)
		stroke(b, C.border, 1)
		b.MouseButton1Click:Connect(function()
			local list, cur, idx = OPTIONS[key], cfg[section][key], 1
			for i, name in ipairs(list) do if name == cur then idx = i end end
			local nxt = list[idx % #list + 1]
			cfg[section][key] = nxt
			b.Text = nxt
			fireHook(key)
		end)
	else
		local box = new("TextBox", {
			AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.fromOffset(76, 22),
			BackgroundColor3 = C.bg, Text = tostring(value), TextColor3 = C.yellow,
			Font = Enum.Font.Gotham, TextSize = 12, ClearTextOnFocus = false,
		}, row)
		corner(box, 6)
		stroke(box, C.border, 1)
		box.FocusLost:Connect(function()
			local cur = cfg[section][key]
			if type(cur) == "number" then
				local n = tonumber(box.Text)
				if n then cfg[section][key] = n; fireHook(key) else box.Text = tostring(cur) end
			else
				cfg[section][key] = box.Text
				fireHook(key)
			end
		end)
	end
end

local function makeColumn(parent, xScale, xOffset)
	local col = new("ScrollingFrame", {
		BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 3,
		Position = UDim2.new(xScale, xOffset, 0, 0), Size = UDim2.new(0.5, -4, 1, 0),
		CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y,
	}, parent)
	new("UIListLayout", { Padding = UDim.new(0, 8) }, col)
	return col
end

local cardTitles = {} -- để đổi ngôn ngữ cho tiêu đề card
local function makeCard(col, titleText, section)
	local card = new("Frame", {
		Size = UDim2.new(1, -6, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = C.card,
	}, col)
	corner(card, 12)
	fireStroke(card, 2)
	new("UIPadding", { PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12), PaddingTop = UDim.new(0, 8), PaddingBottom = UDim.new(0, 8) }, card)
	new("UIListLayout", { Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder }, card)
	local t = label(card, "🎃 " .. titleText, 14, UDim2.new(), UDim2.new(1, 0, 0, 26), C.orange, true)
	t.LayoutOrder = -1
	local chev = new("TextButton", {
		AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.fromOffset(22, 22),
		BackgroundColor3 = C.bg, Text = "v", TextColor3 = C.orange, Font = Enum.Font.GothamBold, TextSize = 12,
	}, t)
	corner(chev, 11)
	stroke(chev, C.border, 1)
	local open = true
	chev.MouseButton1Click:Connect(function()
		open = not open
		chev.Text = open and "v" or ">"
		for _, c in ipairs(card:GetChildren()) do
			if c:IsA("Frame") then c.Visible = open and c:GetAttribute("BranchHidden") ~= true end
		end
	end)
	cardTitles[#cardTitles + 1] = { label = t, section = section or titleText }
	return card
end

-- ===== Trang =====
local pages, current = {}, nil

-- Tab SeaEvent gom thêm các mục con, hiển thị theo đúng thứ tự này
local GROUPS = {
	SeaEvent = { "SeaEvent", "Mirage", "Kitsune", "Leviathan", "Boat" },
	Race = { "Race", "Draco" }, -- Chủng tộc: gồm cả Draco
	Farm = { "Farm", "Quest" }, -- Nhiệm vụ nằm ngay dưới Farm; Nguyên liệu / Thông thạo là tab riêng nằm trong tab Farm
	PvP = { "PvP", "Player" },    -- Người chơi nằm trong tab PvP
	-- Cài đặt cày gom: Kỹ năng, Chỉ số, Di chuyển, Haki, Quan sát, Né tránh
	["Setting Farm"] = { "Setting Farm", "Skills", "Stats", "Movement", "Haki", "Observation", "Escape" },
	-- Lấy vật phẩm gom: Kho đồ, Kiếm. Tab Võ đã bỏ vì mua võ nằm trong tab Cửa hàng (Melee vẫn ở MERGED nên không hiện thành tab riêng)
	Items = { "Items", "Inventory", "Sword" },
	Setting = { "Setting", "Customize" }, -- Setting gồm thêm card Tùy chỉnh (menu/logo)
}
local MERGED = {
	Quest = true, Player = true, Skills = true, Stats = true, Movement = true, Haki = true, Observation = true,
	Escape = true, Draco = true, Inventory = true, Sword = true, Melee = true, Customize = true, Mirage = true, Kitsune = true, Leviathan = true, Boat = true } -- không hiện thành tab riêng

local function sortedKeys(data)
	local keys = {}
	for k, v in pairs(data) do
		local t = type(v)
		if t == "boolean" or t == "number" or t == "string" then keys[#keys + 1] = k end
	end
	table.sort(keys)
	return keys
end

local function buildPage(section)
	local page = new("Frame", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Visible = false }, pageHolder)
	local rows = {}
	local host, hostB = page, nil
	if section == "Farm" then
		-- Tab Farm có 2 tab con: [Farm] và [Nguyên liệu / Thông thạo]
		host = new("Frame", { Position = UDim2.fromOffset(0, 38), Size = UDim2.new(1, 0, 1, -38), BackgroundTransparency = 1 }, page)
		hostB = new("Frame", { Position = UDim2.fromOffset(0, 38), Size = UDim2.new(1, 0, 1, -38), BackgroundTransparency = 1, Visible = false }, page)
		local bar = new("Frame", { Size = UDim2.new(1, -6, 0, 32), BackgroundTransparency = 1 }, page)
		local subBtns = {}
		local function showSub(which)
			host.Visible = which == 1
			hostB.Visible = which == 2
			for i, b in ipairs(subBtns) do
				b.BackgroundColor3 = i == which and Color3.fromRGB(120, 60, 10) or C.panel
			end
		end
		for i = 1, 2 do
			local b = new("TextButton", {
				Position = UDim2.new((i - 1) * 0.5, i == 1 and 0 or 3, 0, 0), Size = UDim2.new(0.5, -3, 1, 0),
				BackgroundColor3 = C.panel, AutoButtonColor = true, TextColor3 = C.text, Font = Enum.Font.GothamBold, TextSize = 13, Text = "",
			}, bar)
			corner(b, 8)
			subBtns[i] = b
			b.MouseButton1Click:Connect(function() showSub(i) end)
		end
		local function subText()
			subBtns[1].Text = "🌾 " .. tabName("Farm")
			subBtns[2].Text = "🧪 " .. tabName("Material") .. " / " .. tabName("Mastery")
		end
		subText()
		showSub(1)
		langRefreshers[#langRefreshers + 1] = subText
	end
	local colL, colR = makeColumn(host, 0, 0), makeColumn(host, 0.5, 4)
	local groups = GROUPS[section]
	if groups then
		local used = { [colL] = 0, [colR] = 0 }
		for _, g in ipairs(groups) do
			local data = cfg[g]
			if type(data) == "table" then
				local keys = sortedKeys(data)
				if g == "Setting Farm" then
					-- Chọn vũ khí nằm riêng ở đầu trang, dài ra, rồi mới tới các tuỳ chọn còn lại
					local wcard = makeCard(colL, isVI() and "Chọn vũ khí" or "Select weapon", g)
					addRow(wcard, g, "Select Weapon", data["Select Weapon"], rows)
					used[colL] = used[colL] + 12
					local rest = {}
					for _, k in ipairs(keys) do if k ~= "Select Weapon" then rest[#rest + 1] = k end end
					keys = rest
				end
				if g == "Farm" then
					local pin, seen, ordered = { "Select Method Farm", "Start Farm", "Auto Accept Quest Level" }, {}, {}
					for _, k in ipairs(pin) do
						if data[k] ~= nil then ordered[#ordered + 1] = k; seen[k] = true end
					end
					for _, k in ipairs(keys) do if not seen[k] then ordered[#ordered + 1] = k end end
					keys = ordered
				end
				local matKeys, masKeys
				if g == "Farm" then
					-- Nguyên liệu và Thông thạo: tách khỏi card Farm, đưa sang tab con riêng
					matKeys, masKeys = {}, {}
					for _, k in ipairs({ "Start Farm Material", "Select Material" }) do
						if data[k] ~= nil then matKeys[#matKeys + 1] = k end
					end
					for _, k in ipairs({ "Start Farm Mastery", "Select Mastery Weapon", "Mastery Health %" }) do
						if data[k] ~= nil then masKeys[#masKeys + 1] = k end
					end
					local skip, rest = {}, {}
					for _, k in ipairs(matKeys) do skip[k] = true end
					for _, k in ipairs(masKeys) do skip[k] = true end
					for _, k in ipairs(keys) do if not skip[k] then rest[#rest + 1] = k end end
					keys = rest
				end
				local col = used[colR] < used[colL] and colR or colL -- đặt vào cột đang ngắn hơn, giữ thứ tự
				local card = makeCard(col, tabName(g), g)
				for _, k in ipairs(keys) do addRow(card, g, k, data[k], rows) end
				used[col] = used[col] + #keys + 2
				if hostB and matKeys then
					local bL, bR = makeColumn(hostB, 0, 0), makeColumn(hostB, 0.5, 4)
					local mcard = makeCard(bL, tabName("Material"), "Material")
					for _, k in ipairs(matKeys) do addRow(mcard, g, k, data[k], rows) end
					local xcard = makeCard(bR, tabName("Mastery"), "Mastery")
					for _, k in ipairs(masKeys) do addRow(xcard, g, k, data[k], rows) end
				end
			end
		end
	else
		local data = cfg[section]
		local keys = sortedKeys(data)
		local half = math.ceil(#keys / 2)
		local cardL, cardR = makeCard(colL, tabName(section), section), makeCard(colR, tabName(section), section)
		for i, k in ipairs(keys) do
			addRow(i <= half and cardL or cardR, section, k, data[k], rows)
		end
	end
	pages[section] = { frame = page, rows = rows }
end

-- ===== Tab Cửa hàng + Trạng thái & máy chủ (trang tự dựng, không phải công tắc) =====
cfg.Shop = cfg.Shop or {}
cfg.Status = cfg.Status or {}
cfg.Character = cfg.Character or { ["Select Team"] = "Pirates", ["Select Npc"] = "", ["Select Island"] = "" }
TAB_VI.Shop, TAB_VI.Status = "Cửa hàng", "Trạng thái và máy chủ"
TAB_VI["Sea Travel"], TAB_VI.Weapons, TAB_VI["Skill Shop"] = "Di chuyển biển", "Vũ khí", "Cửa hàng kỹ năng"
TAB_VI.NPCs = "NPC"
TAB_VI.Character = "Nhân vật"
TAB_VI.Server, TAB_VI.Events, TAB_VI.Teleport = "Máy chủ", "Sự kiện / Boss", "Dịch chuyển"

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local function getRemote(name)
	local folder = ReplicatedStorage:FindFirstChild("Remotes")
	return folder and folder:FindFirstChild(name)
end

local eventDetectors = {} -- { vi, en, fn } dùng chung cho tab Trạng thái và thông báo sự kiện
local customPages = {} -- [tên tab] = hàm dựng trang
local localized = {}   -- nhãn đổi ngôn ngữ: { label, vi, en }

do
	local Lighting = game:GetService("Lighting")

	local function bi(lbl, vi, en)
		localized[#localized + 1] = { label = lbl, vi = vi, en = en or vi }
		lbl.Text = isVI() and vi or (en or vi)
	end
	local function newPage(section)
		local page = new("Frame", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Visible = false }, pageHolder)
		local rows = {}
		pages[section] = { frame = page, rows = rows }
		return makeColumn(page, 0, 0), makeColumn(page, 0.5, 4), rows
	end

	-- ---------- CỬA HÀNG ----------
	-- { nhãn VI, nhãn EN, động từ VI, động từ EN, { tham số gửi CommonF } }
	-- LƯU Ý: tham số remote ghi theo trí nhớ, chưa kiểm chứng trong game. Sai thì chỉ không có gì xảy ra: sửa ngay ở bảng này.
	local SHOP = {
		{ "Teleport", "L", {
			-- Về điểm hồi sinh (nhà): đặt máu về 0 để hồi sinh tại điểm hồi sinh hiện tại
			{ "Về nhà (điểm hồi sinh)", "Go home (respawn point)", "Về", "Go", function()
				local ch = player.Character
				local hum = ch and ch:FindFirstChildOfClass("Humanoid")
				if hum then hum.Health = 0 return true end
				return false
			end },
		} },
		{ "Sea Travel", "L", {
			{ "Đến Biển 1", "Go to Sea 1", "Đi", "Go", { "TravelMain" } },
			{ "Đến Biển 2", "Go to Sea 2", "Đi", "Go", { "TravelDressrosa" } },
			{ "Đến Biển 3", "Go to Sea 3", "Đi", "Go", { "TravelZou" } },
		} },
		{ "Weapons", "L", {
			{ "Mua Dual Flintlock", "Buy Dual Flintlock", "Mua", "Buy", { "BuyItem", "Dual Flintlock" } },
			{ "Mua Cannon", "Buy Cannon", "Mua", "Buy", { "BuyItem", "Cannon" } },
		} },
		{ "Race", "L", {
			{ "Mua tộc Cyborg", "Buy Cyborg race", "Mua", "Buy", { "CyborgTrainer", "Buy" } },
			{ "Mua tộc Ghoul", "Buy Ghoul race", "Mua", "Buy", { "Ectoplasm", "Change", 4 } },
		} },
		{ "Skill Shop", "L", {
			{ "Nhảy trên không [10.000 Beli]", "Air Jump [10,000 Beli]", "Mua", "Buy", { "BuyHaki", "Geppo" } },
			{ "Buso Haki [25.000 Beli]", "Buso Haki [25,000 Beli]", "Mua", "Buy", { "BuyHaki", "Buso" } },
			{ "Soru [100.000 Beli]", "Soru [100,000 Beli]", "Mua", "Buy", { "BuyHaki", "Soru" } },
			{ "Ken Haki [750.000 Beli]", "Ken Haki [750,000 Beli]", "Mua", "Buy", { "KenTalk", "Buy" } },
		} },
		{ "Melee", "R", {
			{ "Black Leg", "Black Leg", "Mua", "Buy", { "BuyBlackLeg" } },
			{ "Fishman Karate", "Fishman Karate", "Mua", "Buy", { "BuyFishmanKarate" } },
			{ "Electro", "Electro", "Mua", "Buy", { "BuyElectro" } },
			{ "Dragon Breath", "Dragon Breath", "Mua", "Buy", { "BlackbeardReward", "DragonClaw", "2" } },
			{ "Superhuman", "Superhuman", "Mua", "Buy", { "BuySuperhuman" } },
			{ "Death Step", "Death Step", "Mua", "Buy", { "BuyDeathStep" } },
			{ "Sharkman Karate", "Sharkman Karate", "Mua", "Buy", { "BuySharkmanKarate" } },
			{ "Electric Claw", "Electric Claw", "Mua", "Buy", { "BuyElectricClaw" } },
			{ "Dragon Talon", "Dragon Talon", "Mua", "Buy", { "BuyDragonTalon" } },
			{ "Godhuman", "Godhuman", "Mua", "Buy", { "BuyGodhuman" } },
			{ "Sanguine Art", "Sanguine Art", "Mua", "Buy", { "BuySanguineArt" } },
		} },
	}

	-- Mua vật phẩm từ xa (không cần đứng gần NPC). Tên vật phẩm theo trí nhớ: sai tên thì server bỏ qua, sửa ngay ở các danh sách này.
	local function buyList(names)
		local t = {}
		for _, n in ipairs(names) do t[#t + 1] = { "Mua " .. n, "Buy " .. n, "Mua", "Buy", { "BuyItem", n } } end
		return t
	end
	TAB_VI.Swords, TAB_VI.Guns, TAB_VI.Accessories = "Kiếm", "Súng", "Phụ kiện"
	SHOP[#SHOP + 1] = { "Swords", "R", buyList({ "Cutlass", "Katana", "Iron Mace", "Triple Katana", "Pipe", "Dual-Headed Blade", "Bisento", "Soul Cane" }) }
	SHOP[#SHOP + 1] = { "Guns", "R", buyList({ "Slingshot", "Musket", "Flintlock", "Refined Slingshot", "Refined Flintlock", "Acidum Rifle" }) }
	TAB_VI.Boats, TAB_VI.Chips = "Thuyền", "Chip Raid"
	local function buyBoats(names)
		local t = {}
		for _, n in ipairs(names) do t[#t + 1] = { "Mua thuyền " .. n, "Buy boat " .. n, "Mua", "Buy", { "BuyBoat", n } } end
		return t
	end
	local function buyChips(names)
		local t = {}
		for _, n in ipairs(names) do t[#t + 1] = { "Chip Raid: " .. n, "Raid chip: " .. n, "Mua", "Buy", { "RaidsNpc", "Select", n } } end
		return t
	end
	SHOP[#SHOP + 1] = { "Boats", "R", buyBoats({ "PirateBasic", "PirateSloop", "PirateBrigade", "PirateGrandBrigade", "MarineBrigade", "MarineGrandBrigade", "BeastHunter", "Guardian" }) }
	SHOP[#SHOP + 1] = { "Chips", "L", buyChips({ "Flame", "Ice", "Quake", "Light", "Dark", "String", "Rumble", "Magma", "Buddha", "Sand", "Phoenix", "Dough" }) }
	SHOP[#SHOP + 1] = { "Accessories", "L", buyList({ "Black Cape", "Swordsman Hat", "Pink Coat", "Tomoe Ring", "Cool Shades", "Black Spikey Coat" }) }

	local function sendShop(args)
		local r = getRemote("CommF_") or getRemote("CommonF")
		if not r then return false end
		local ok, res = pcall(function() return r:InvokeServer(table.unpack(args)) end)
		if ENV.HalloweenNotify then ENV.HalloweenNotify("Shop", (ok and "Server trả: " or "Lỗi: ") .. tostring(res), 4) end
		return ok
	end

	-- Mua xong tự trang bị: tìm vật phẩm vừa mua trong Backpack / tay nhân vật rồi cầm luôn.
	-- Chưa thấy trong Backpack thì thử nạp từ kho đồ bằng "LoadItem" (tên remote ghi theo trí nhớ, sai thì chỉ không nạp được).
	local EQUIP_GROUPS = { Weapons = true, Swords = true, Guns = true, Melee = true, Accessories = true }
	local EQUIP_ALIAS = { ["Dragon Breath"] = "Dragon Claw" } -- tên trên nút khác tên tool trong game
	local function normName(s) return (tostring(s):lower():gsub("[%s%-_]", "")) end
	local function boughtName(item)
		local args = item[5]
		if type(args) ~= "table" then return nil end
		if args[1] == "BuyItem" then return args[2] end
		return EQUIP_ALIAS[item[2]] or item[2] -- Melee: nhãn tiếng Anh = tên võ
	end
	local function findOwned(name, accessory)
		local want = normName(name)
		local holders = accessory and { player.Character } or { player.Character, player:FindFirstChildOfClass("Backpack") }
		for _, holder in ipairs(holders) do
			for _, o in ipairs(holder:GetChildren()) do
				if (accessory and o:IsA("Accessory") or (not accessory and o:IsA("Tool"))) and normName(o.Name) == want then return o end
			end
		end
	end
	local function waitOwned(name, accessory, seconds)
		local t0 = os.clock()
		repeat
			local o = findOwned(name, accessory)
			if o then return o end
			task.wait(0.4)
		until os.clock() - t0 > seconds
	end
	local function equipBought(item, grpName)
		if not EQUIP_GROUPS[grpName] then return end
		local name = boughtName(item)
		if not name then return end
		local accessory = grpName == "Accessories"
		local function notify(vi, en)
			if ENV.HalloweenNotify then ENV.HalloweenNotify("Shop", isVI() and vi or en, 4) end
		end
		local o = waitOwned(name, accessory, 3)
		if not o then
			local r = getRemote("CommF_") or getRemote("CommonF")
			if r then pcall(function() r:InvokeServer("LoadItem", name) end) end
			o = waitOwned(name, accessory, 2.5)
		end
		local ch = player.Character
		local hum = ch and ch:FindFirstChildOfClass("Humanoid")
		if not o or not hum or hum.Health <= 0 then
			notify("Mua xong nhưng chưa trang bị được: " .. name, "Bought, but could not equip: " .. name)
			return
		end
		if not accessory and o.Parent ~= ch then pcall(function() hum:EquipTool(o) end) end
		notify("Đã trang bị: " .. name, "Equipped: " .. name)
	end

	-- Bấm lần 1 hỏi "Chắc chứ?", bấm lần 2 trong 3 giây mới gửi lệnh (tránh bấm nhầm tốn Beli / chuyển biển)
	local function addActionRow(card, rows, item, grpName)
		local viName, enName, viVerb, enVerb, args = item[1], item[2], item[3], item[4], item[5]
		local row = new("Frame", { Size = UDim2.new(1, 0, 0, 34), BackgroundTransparency = 1 }, card)
		local lbl = label(row, "", 13, UDim2.fromOffset(0, 0), UDim2.new(1, -96, 1, 0))
		bi(lbl, viName, enName)
		rows[#rows + 1] = { frame = row, name = (viName .. " " .. enName):lower() }
		local btn = new("TextButton", {
			AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.fromOffset(88, 24),
			BackgroundColor3 = C.orange, TextColor3 = Color3.new(1, 1, 1), Font = Enum.Font.GothamBold,
			TextSize = 12, AutoButtonColor = true, Text = "",
		}, row)
		corner(btn, 6)
		local state, token = "idle", 0
		local function setIdle()
			state = "idle"
			btn.Text = isVI() and viVerb or enVerb
			btn.BackgroundColor3 = C.orange
		end
		setIdle()
		btn.MouseButton1Click:Connect(function()
			if state == "idle" then
				state = "confirm"; token = token + 1
				local my = token
				btn.Text = isVI() and "Chắc chứ?" or "Sure?"
				btn.BackgroundColor3 = Color3.fromRGB(200, 50, 30)
				task.delay(3, function() if token == my and state == "confirm" then setIdle() end end)
			elseif state == "confirm" then
				state = "busy"; token = token + 1
				local my = token
				btn.Text = "..."
				task.spawn(function()
					local ok
					if type(args) == "function" then ok = select(2, pcall(args)) == true else ok = sendShop(args) end
					if ok and type(args) == "table" then task.spawn(equipBought, item, grpName) end -- mua xong thì trang bị luôn
					btn.Text = ok and (isVI() and "Đã gửi ✓" or "Sent ✓") or (isVI() and "Lỗi" or "Error")
					btn.BackgroundColor3 = ok and Color3.fromRGB(60, 150, 60) or C.off
					task.wait(2)
					if token == my then setIdle() end
				end)
			end
		end)
	end

	customPages.Shop = function(section)
		local colL, colR, rows = newPage(section)
		for _, grp in ipairs(SHOP) do
			local card = makeCard(grp[2] == "L" and colL or colR, tabName(grp[1]), grp[1])
			for _, item in ipairs(grp[3]) do addActionRow(card, rows, item, grp[1]) end
		end

		-- Nói chuyện NPC: kích hoạt ClickDetector / ProximityPrompt của NPC (cần executor có fireclickdetector / fireproximityprompt)
		local npcCard = makeCard(colR, tabName("NPCs"), "NPCs")
		local npcFolder = workspace:FindFirstChild("NPCs")
		local npcs = {}
		if npcFolder then
			for _, n in ipairs(npcFolder:GetChildren()) do npcs[#npcs + 1] = n end
			table.sort(npcs, function(a, b) return a.Name < b.Name end)
		end
		local function talk(npc)
			local cd = npc:FindFirstChildWhichIsA("ClickDetector", true)
			if cd and type(fireclickdetector) == "function" then fireclickdetector(cd) return true end
			local pp = npc:FindFirstChildWhichIsA("ProximityPrompt", true)
			if pp and type(fireproximityprompt) == "function" then fireproximityprompt(pp) return true end
			return false
		end
		for _, npc in ipairs(npcs) do
			addActionRow(npcCard, rows, { npc.Name, npc.Name, "Nói", "Talk", function() return talk(npc) end })
		end
		if #npcs == 0 then
			local row = new("Frame", { Size = UDim2.new(1, 0, 0, 30), BackgroundTransparency = 1 }, npcCard)
			local l = label(row, "", 12, UDim2.fromOffset(0, 0), UDim2.new(1, 0, 1, 0), C.sub)
			bi(l, "Không tìm thấy NPC trong map (workspace.NPCs)", "No NPCs found (workspace.NPCs)")
		end
	end

	-- ---------- TRẠNG THÁI VÀ MÁY CHỦ ----------
	-- Tất cả đọc từ client, chỉ hiển thị. Tên object của game lấy theo trí nhớ nên có thể cần chỉnh.
	local statusRows = {}
	local GREEN = Color3.fromRGB(110, 225, 110)
	local function presence(v)
		return v and (isVI() and "Đã xuất hiện" or "Spawned") or (isVI() and "Chưa có" or "Not yet"), v
	end
	local function findIn(parent, needle)
		if not parent then return nil end
		for _, c in ipairs(parent:GetChildren()) do
			if c.Name:lower():find(needle, 1, true) then return c end
		end
	end
	local function mobPresent(names)
		local en = workspace:FindFirstChild("Enemies")
		for _, n in ipairs(names) do
			if (en and en:FindFirstChild(n)) or ReplicatedStorage:FindFirstChild(n) then return true end
		end
		return false
	end
	local function hasItem(name)
		local ch, bp = player.Character, player:FindFirstChildOfClass("Backpack")
		return (ch and ch:FindFirstChild(name)) or (bp and bp:FindFirstChild(name)) or workspace:FindFirstChild(name)
	end
	local MOON = { -- id texture mặt trăng -> % (theo trí nhớ, id lạ sẽ hiện nguyên số)
		["9709149431"] = "100%", ["9709149052"] = "75%", ["9709143733"] = "50%",
		["9709150401"] = "25%", ["9709139597"] = "0%",
	}
	-- Sự kiện sẽ báo bằng thông báo khi xuất hiện (tên object theo trí nhớ, chưa kiểm chứng)
	local function mapHas(needle) return findIn(workspace:FindFirstChild("Map"), needle) ~= nil end
	eventDetectors[#eventDetectors + 1] = { "Leviathan xuất hiện!", "Leviathan has appeared!", function()
		return findIn(workspace:FindFirstChild("SeaBeasts"), "leviathan") ~= nil
	end, 3 }
	eventDetectors[#eventDetectors + 1] = { "Núi lửa / Đảo Tiền Sử xuất hiện!", "Prehistoric Island (volcano) appeared!", function() return mapHas("prehistoric") end, 3 }
	eventDetectors[#eventDetectors + 1] = { "Đảo Mirage xuất hiện!", "Mirage Island has appeared!", function() return mapHas("mystic") end, 3 }
	eventDetectors[#eventDetectors + 1] = { "Frozen Dimension xuất hiện!", "Frozen Dimension has appeared!", function() return mapHas("frozen") end, 3 }
	eventDetectors[#eventDetectors + 1] = { "Elite Hunter xuất hiện!", "Elite Hunter has appeared!", function() return mobPresent({ "Diablo", "Urban", "Deandre" }) end, 300, false }
	eventDetectors[#eventDetectors + 1] = { "Tyrant of the Skies xuất hiện!", "Tyrant of the Skies has appeared!", function() return mobPresent({ "Tyrant of the Skies" }) end, 300, false }
	eventDetectors[#eventDetectors + 1] = { "Cake Prince xuất hiện!", "Cake Prince has appeared!", function() return mobPresent({ "Cake Prince" }) end, 300, false }

	eventDetectors[#eventDetectors + 1] = { "Fist of Darkness / God's Chalice xuất hiện!", "Fist of Darkness / God's Chalice appeared!", function()
		return hasItem("Fist of Darkness") or hasItem("God's Chalice")
	end, 3 } -- chỉ hiện thông báo 3 giây

	local function hms(sec)
		sec = math.max(0, math.floor(sec))
		return string.format("%02d:%02d:%02d", sec // 3600, (sec // 60) % 60, sec % 60)
	end

	local function addStatusRow(card, rows, vi, en, fn)
		local row = new("Frame", { Size = UDim2.new(1, 0, 0, 30), BackgroundTransparency = 1 }, card)
		local lbl = label(row, "", 13, UDim2.fromOffset(0, 0), UDim2.new(0.58, 0, 1, 0))
		bi(lbl, vi, en)
		local val = new("TextLabel", {
			BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0),
			Size = UDim2.new(0.42, 0, 1, 0), Font = Enum.Font.GothamBold, TextSize = 13, Text = "...",
			TextColor3 = C.sub, TextXAlignment = Enum.TextXAlignment.Right, TextTruncate = Enum.TextTruncate.AtEnd,
		}, row)
		rows[#rows + 1] = { frame = row, name = (vi .. " " .. en):lower() }
		statusRows[#statusRows + 1] = { label = val, fn = fn }
	end

	customPages.Status = function(section)
		local colL, colR, rows = newPage(section)
		local server = makeCard(colL, tabName("Server"), "Server")
		addStatusRow(server, rows, "Thời gian", "Time", function() return os.date("%H:%M:%S"), false end)
		addStatusRow(server, rows, "Thời gian máy chủ", "Server time", function() return hms(workspace.DistributedGameTime), false end)
		addStatusRow(server, rows, "Trăng", "Moon", function()
			local sky = Lighting:FindFirstChildOfClass("Sky")
			local id = sky and tostring(sky.MoonTextureId):match("%d+")
			if not id then return "?", false end
			return "🌙 " .. (MOON[id] or ("id " .. id)), MOON[id] == "100%"
		end)
		addStatusRow(server, rows, "Fist of Darkness / God's Chalice", "Fist of Darkness / God's Chalice", function()
			return presence(hasItem("Fist of Darkness") or hasItem("God's Chalice"))
		end)

		addStatusRow(server, rows, "Fist/Chalice dự tính (theo server)", "Fist/Chalice estimate (server)", function()
			if hasItem("Fist of Darkness") or hasItem("God's Chalice") then return presence(true) end
			local step = math.max(1, tonumber(cfg.Setting["Fist Timer Minutes"]) or 30) * 60
			local left = step - (workspace.DistributedGameTime % step)
			return string.format("~%02d:%02d", left // 60, left % 60), false
		end)

		local ev = makeCard(colR, tabName("Events"), "Events")
		addStatusRow(ev, rows, "Elite Hunter", "Elite Hunter", function() return presence(mobPresent({ "Diablo", "Urban", "Deandre" })) end)
		addStatusRow(ev, rows, "Mắt Tyrant", "Tyrant Eye", function() return presence(mobPresent({ "Tyrant of the Skies" })) end)
		addStatusRow(ev, rows, "Cake Prince", "Cake Prince", function() return presence(mobPresent({ "Cake Prince" })) end)
		addStatusRow(ev, rows, "Leviathan", "Leviathan", function()
			return presence(findIn(workspace:FindFirstChild("SeaBeasts"), "leviathan") ~= nil)
		end)
		addStatusRow(ev, rows, "Đảo Mirage", "Mirage Island", function()
			return presence(findIn(workspace:FindFirstChild("Map"), "mystic") ~= nil)
		end)
		addStatusRow(ev, rows, "Đảo Tiền Sử", "Prehistoric Island", function()
			return presence(findIn(workspace:FindFirstChild("Map"), "prehistoric") ~= nil)
		end)
		addStatusRow(ev, rows, "Frozen Dimension", "Frozen Dimension", function()
			return presence(findIn(workspace:FindFirstChild("Map"), "frozen") ~= nil)
		end)
	end

	-- Cập nhật mỗi giây, chỉ khi đang mở đúng tab Trạng thái
	task.spawn(function()
		while gui.Parent do
			if current == "Status" and main.Visible then
				for _, r in ipairs(statusRows) do
					local ok, text, active = pcall(r.fn)
					if ok then
						r.label.Text = tostring(text)
						r.label.TextColor3 = active and GREEN or C.text
					else
						r.label.Text = "?"
						r.label.TextColor3 = C.sub
					end
				end
			end
			task.wait(1)
		end
	end)

	-- ---------- NHÂN VẬT (Character): đội, xuyên vật thể, dịch chuyển NPC / đảo theo từng sea ----------
	-- Danh sách NPC và đảo được quét trực tiếp từ map của sea đang đứng (mỗi sea là 1 place riêng) nên tự đổi theo sea:
	--   NPC  : workspace.NPCs + ReplicatedStorage.NPCs
	--   Đảo  : workspace._WorldOrigin.Locations
	-- Tên folder lấy theo trí nhớ về game, nếu game đổi tên thì sửa ở bảng CHAR_SRC bên dưới.
	local CHAR_SRC = { npcA = "NPCs", npcB = "NPCs", world = "_WorldOrigin", locations = "Locations" }
	local charCfg = cfg.Character
	local charTpToken = 0

	local function charScanNPCs()
		local seen, out = {}, {}
		for _, folder in ipairs({ workspace:FindFirstChild(CHAR_SRC.npcA), ReplicatedStorage:FindFirstChild(CHAR_SRC.npcB) }) do
			if folder then
				for _, n in ipairs(folder:GetChildren()) do
					if not seen[n.Name] then seen[n.Name] = true; out[#out + 1] = n.Name end
				end
			end
		end
		table.sort(out)
		return out
	end
	local function charLocations()
		local w = workspace:FindFirstChild(CHAR_SRC.world)
		return w and w:FindFirstChild(CHAR_SRC.locations)
	end
	local function charScanIslands()
		local out = {}
		local loc = charLocations()
		if loc then
			for _, p in ipairs(loc:GetChildren()) do out[#out + 1] = p.Name end
		end
		table.sort(out)
		return out
	end
	local function charFindNPC(name)
		for _, folder in ipairs({ workspace:FindFirstChild(CHAR_SRC.npcA), ReplicatedStorage:FindFirstChild(CHAR_SRC.npcB) }) do
			local m = folder and folder:FindFirstChild(name)
			if m then
				local ok, pivot = pcall(function() return m:GetPivot() end)
				if ok and pivot then return pivot.Position end
			end
		end
	end
	local function charPosOf(inst)
		if not inst then return nil end
		if inst:IsA("BasePart") then return inst.Position end
		local ok, pivot = pcall(function() return inst:GetPivot() end)
		return ok and pivot and pivot.Position or nil
	end
	local function charFindIsland(name)
		local loc = charLocations()
		return charPosOf(loc and loc:FindFirstChild(name))
	end
	local function charFindByNeedle(needles)
		local loc = charLocations()
		local map = workspace:FindFirstChild("Map")
		for _, parent in ipairs({ loc, map }) do
			if parent then
				for _, c in ipairs(parent:GetChildren()) do
					local n = c.Name:lower()
					for _, nd in ipairs(needles) do
						if n:find(nd, 1, true) then return charPosOf(c) end
					end
				end
			end
		end
	end

	-- Bay tới vị trí (tween CFrame, xuyên vật cản trong lúc bay, giữ nhân vật không rơi)
	local function charTeleport(pos)
		local ch = player.Character
		local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
		local hum = ch and ch:FindFirstChildOfClass("Humanoid")
		if not hrp or not hum or hum.Health <= 0 then return false end
		charTpToken = charTpToken + 1
		local my = charTpToken
		local mv = cfg.Movement or {}
		local speed = mv["FastTween (risk)"] and (tonumber(mv["FastTween Speed"]) or 350) or 300
		speed = math.clamp(speed, 50, 600)
		local goal = pos + Vector3.new(0, 6, 0)
		local dist = (goal - hrp.Position).Magnitude
		local changed = {}
		for _, d in ipairs(ch:GetDescendants()) do
			if d:IsA("BasePart") and d.CanCollide then changed[#changed + 1] = d; d.CanCollide = false end
		end
		local hold = Instance.new("BodyVelocity")
		hold.Velocity = Vector3.zero
		hold.MaxForce = Vector3.new(1e6, 1e6, 1e6)
		hold.Parent = hrp
		local tw = TweenService:Create(hrp, TweenInfo.new(math.clamp(dist / speed, 0.1, 90), Enum.EasingStyle.Linear), { CFrame = CFrame.new(goal) })
		tw:Play()
		local t0 = os.clock()
		while tw.PlaybackState == Enum.PlaybackState.Playing and charTpToken == my and hrp.Parent and hum.Health > 0 and os.clock() - t0 < 100 do
			task.wait(0.05)
		end
		if tw.PlaybackState == Enum.PlaybackState.Playing then tw:Cancel() end
		hold:Destroy()
		if not (cfg.Player and cfg.Player["Noclip"]) then
			for _, p in ipairs(changed) do if p.Parent then p.CanCollide = true end end
		end
		return charTpToken == my and hrp.Parent ~= nil
	end

	-- Hàng nút bấm 1 lần (không hỏi xác nhận, dùng cho dịch chuyển)
	local function charButtonRow(card, rows, viName, enName, viVerb, enVerb, fn)
		local row = new("Frame", { Size = UDim2.new(1, 0, 0, 34), BackgroundTransparency = 1 }, card)
		local lbl = label(row, "", 13, UDim2.fromOffset(0, 0), UDim2.new(1, -96, 1, 0))
		bi(lbl, viName, enName)
		rows[#rows + 1] = { frame = row, name = (viName .. " " .. enName):lower() }
		local btn = new("TextButton", {
			AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.fromOffset(88, 24),
			BackgroundColor3 = C.orange, TextColor3 = Color3.new(1, 1, 1), Font = Enum.Font.GothamBold,
			TextSize = 12, AutoButtonColor = true, Text = "",
		}, row)
		corner(btn, 6)
		local busy, token = false, 0
		local function idle()
			busy = false
			btn.Text = isVI() and viVerb or enVerb
			btn.BackgroundColor3 = C.orange
		end
		idle()
		langRefreshers[#langRefreshers + 1] = function() if not busy then idle() end end
		btn.MouseButton1Click:Connect(function()
			if busy then return end
			busy = true; token = token + 1
			local my = token
			btn.Text = "..."
			task.spawn(function()
				local ok, res = pcall(fn)
				local good = ok and res == true
				btn.Text = good and (isVI() and "Xong ✓" or "Done ✓") or (isVI() and "Lỗi" or "Error")
				btn.BackgroundColor3 = good and Color3.fromRGB(60, 150, 60) or C.off
				task.wait(2)
				if token == my then idle() end
			end)
		end)
	end

	-- Ô thả xuống (chạm tiêu đề để mở / đóng, chạm 1 dòng để chọn); danh sách quét lại mỗi lần mở
	local function charDropdown(card, rows, viTitle, enTitle, key, getList, emptyVi, emptyEn)
		local ITEM_H, MAX_VIS = 30, 6
		local row = new("Frame", { Size = UDim2.new(1, 0, 0, 34), BackgroundTransparency = 1 }, card)
		local head = new("TextButton", { Size = UDim2.new(1, 0, 0, 34), BackgroundTransparency = 1, Text = "", AutoButtonColor = false }, row)
		local lbl = label(head, "", 14, UDim2.fromOffset(0, 0), UDim2.new(1, -30, 1, 0), C.sub, true)
		local chev = new("TextLabel", {
			AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.fromOffset(24, 24),
			BackgroundTransparency = 1, Text = ">", TextColor3 = C.orange, Font = Enum.Font.GothamBold, TextSize = 14,
		}, head)
		local list = new("ScrollingFrame", {
			Position = UDim2.fromOffset(0, 38), Size = UDim2.new(1, 0, 0, 0), BackgroundColor3 = C.bg, BorderSizePixel = 0,
			ScrollBarThickness = 3, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, Visible = false,
		}, row)
		corner(list, 8)
		new("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder }, list)
		local isOpen, items = false, {}
		rows[#rows + 1] = { frame = row, name = (viTitle .. " " .. enTitle):lower() }

		local function title()
			local cur = charCfg[key]
			lbl.Text = (isVI() and viTitle or enTitle) .. ": " .. ((cur and cur ~= "") and cur or "-")
		end
		local function resize()
			local h = isOpen and (math.min(#items, MAX_VIS) * ITEM_H + (#items == 0 and ITEM_H or 0)) or 0
			list.Visible = isOpen
			list.Size = UDim2.new(1, 0, 0, h)
			row.Size = UDim2.new(1, 0, 0, isOpen and (42 + h) or 34)
			chev.Text = isOpen and "v" or ">"
		end
		local function rebuild()
			for _, c in ipairs(list:GetChildren()) do
				if c:IsA("TextButton") or c:IsA("TextLabel") then c:Destroy() end
			end
			items = getList()
			local found = false
			for _, n in ipairs(items) do if n == charCfg[key] then found = true end end
			if not found then charCfg[key] = items[1] or "" end -- giá trị cũ không có ở sea này: về mục đầu
			if #items == 0 then
				local e = label(list, isVI() and emptyVi or emptyEn, 12, UDim2.fromOffset(8, 0), UDim2.new(1, -8, 0, ITEM_H), C.sub)
				e.LayoutOrder = 0
			end
			for i, name in ipairs(items) do
				local b = new("TextButton", {
					LayoutOrder = i, Size = UDim2.new(1, 0, 0, ITEM_H), BackgroundTransparency = 1, AutoButtonColor = false,
					Text = "  " .. name, TextXAlignment = Enum.TextXAlignment.Left, Font = Enum.Font.GothamBold, TextSize = 14,
					TextColor3 = (charCfg[key] == name) and C.orange or C.text,
				}, list)
				b.MouseButton1Click:Connect(function()
					charCfg[key] = name
					isOpen = false
					title(); resize()
				end)
			end
		end
		head.MouseButton1Click:Connect(function()
			isOpen = not isOpen
			if isOpen then rebuild() end
			title(); resize()
		end)
		rebuild(); title(); resize()
		langRefreshers[#langRefreshers + 1] = title
		return row
	end

	customPages.Character = function(section)
		local colL, colR, rows = newPage(section)

		-- Đội + xuyên vật thể
		local teamCard = makeCard(colL, tabName("Character"), "Character")
		charDropdown(teamCard, rows, "Chọn đội", "Select Team", "Select Team", function() return { "Pirates", "Marines" } end, "", "")
		charButtonRow(teamCard, rows, "Đổi đội", "Change Team", "Đổi", "Change", function()
			local r = getRemote("CommF_") or getRemote("CommonF")
			if not r then return false end
			return (pcall(function() return r:InvokeServer("SetTeam", charCfg["Select Team"]) end))
		end)
		-- dùng lại công tắc Noclip có sẵn (vòng lặp Player đã xử lý)
		addRow(teamCard, "Player", "Noclip", cfg.Player and cfg.Player["Noclip"] or false, rows)

		-- NPC
		local npcCard = makeCard(colR, "NPC", "NPCs")
		charDropdown(npcCard, rows, "Chọn NPC", "Select Npc", "Select Npc", charScanNPCs, "Không thấy NPC ở sea này", "No NPC found in this sea")
		charButtonRow(npcCard, rows, "Đến NPC", "Go to NPC", "Đi", "Go", function()
			local name = charCfg["Select Npc"]
			local pos = name and charFindNPC(name)
			if not pos then
				if ENV.HalloweenNotify then ENV.HalloweenNotify("Nhân vật", "Không tìm thấy vị trí NPC (chưa tải map?)", 4) end
				return false
			end
			return charTeleport(pos)
		end)

		-- Đảo
		local isleCard = makeCard(colR, isVI() and "Đảo" or "Island", "Island")
		charDropdown(isleCard, rows, "Chọn đảo", "Select Island", "Select Island", charScanIslands, "Không thấy đảo ở sea này", "No island found in this sea")
		charButtonRow(isleCard, rows, "Đến đảo", "Go to Island", "Đi", "Go", function()
			local name = charCfg["Select Island"]
			local pos = name and charFindIsland(name)
			if not pos then return false end
			return charTeleport(pos)
		end)
		charButtonRow(isleCard, rows, "Đến Mirage", "Go to Mirage", "Đi", "Go", function()
			local pos = charFindByNeedle({ "mirage", "mystic" })
			if not pos then
				if ENV.HalloweenNotify then ENV.HalloweenNotify("Nhân vật", "Đảo Mirage chưa xuất hiện", 4) end
				return false
			end
			return charTeleport(pos)
		end)
		charButtonRow(isleCard, rows, "Đến Đảo Tiền Sử", "Go to Prehistoric Island", "Đi", "Go", function()
			local pos = charFindByNeedle({ "prehistoric" })
			if not pos then
				if ENV.HalloweenNotify then ENV.HalloweenNotify("Nhân vật", "Đảo Tiền Sử chưa xuất hiện", 4) end
				return false
			end
			return charTeleport(pos)
		end)
	end
end

local tabButtons = {}
local function selectTab(section)
	if current then pages[current].frame.Visible = false; tabButtons[current].BackgroundColor3 = C.panel end
	if not pages[section] then (customPages[section] or buildPage)(section) end
	current = section
	pages[section].frame.Visible = true
	tabButtons[section].BackgroundColor3 = Color3.fromRGB(120, 60, 10)
	title.Text = tabName(section)
	search.Text = ""
end

search:GetPropertyChangedSignal("Text"):Connect(function()
	if not current then return end
	local q = search.Text:lower()
	for _, r in ipairs(pages[current].rows) do
		r.frame.Visible = (q == "" or r.name:find(q, 1, true) ~= nil) and (not r.show or r.show())
	end
end)

local order = {
	"Shop", "Status", "Character", -- các tab trên cùng
	"Farm", "Setting Farm", "Melee", "Escape", "Skills",
	"Stats", "Player", "Movement", "Quest", "Boss", "Fruit", "Sword",
	"Inventory", "Haki", "Observation", "Race", "Draco", "Raid", "Dungeon",
	"SeaEvent", "Prehistoric", "Fishing", "Chest",
	"Items", "Hop", "ESP", "PvP", "Webhook", "Setting", "Misc",
}
local icons = {
	Shop = "🛒", Status = "📡", Character = "👤",
	Setting = "🌐", Farm = "🌾", ["Setting Farm"] = "⚙", PvP = "⚔", Player = "👤",
	Movement = "📍", Quest = "📜", Boss = "💀", Fruit = "🍎", Sword = "🗡", Raid = "🔥",
	Fishing = "🎣", Chest = "📦", Items = "🎒", Hop = "🔄", ESP = "👁", Webhook = "🔔", Misc = "🎃",
	Escape = "🛡", Stats = "📊", Inventory = "🎒", Observation = "👁", Race = "🧬",
	SeaEvent = "🌊", Leviathan = "🐋", Mirage = "🌫", Kitsune = "🦊", Prehistoric = "🌋",
}

for _, section in ipairs(order) do
	if type(cfg[section]) == "table" and not MERGED[section] then
		local b = new("TextButton", {
			Size = UDim2.new(1, -4, 0, 32), BackgroundColor3 = C.panel, AutoButtonColor = true,
			Text = "  " .. (icons[section] or "🎃") .. "  " .. tabName(section), TextColor3 = C.text,
			Font = Enum.Font.Gotham, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left,
		}, tabList)
		corner(b, 8)
		tabButtons[section] = b
		b.MouseButton1Click:Connect(function() selectTab(section) end)
	end
end

applyLanguage = function()
	for section, b in pairs(tabButtons) do
		b.Text = "  " .. (icons[section] or "🎃") .. "  " .. tabName(section)
	end
	if current then title.Text = tabName(current) end
	for _, ct in ipairs(cardTitles) do ct.label.Text = "🎃 " .. tabName(ct.section) end
	for _, l in ipairs(localized) do l.label.Text = isVI() and l.vi or l.en end
	for _, f in ipairs(langRefreshers) do pcall(f) end
	search.PlaceholderText = isVI() and "Tìm kiếm" or "Search"
end
applyLanguage()
selectTab("Farm")

-- ===== Thông báo kiểu toast (góc dưới bên phải): logo Halloween + tiêu đề + nội dung + nút X =====
-- Dùng: ENV.HalloweenNotify("Tiêu đề phụ", "Nội dung", 6)  (giây; 0 = không tự tắt)
local notify
do
	local TOAST_MAX = 4
	local vp = gui.AbsoluteSize
	local W = math.clamp((vp.X > 0 and vp.X or 700) - 24, 240, 340)
	local holder = new("Frame", {
		Name = "HalloweenToasts", AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -12, 1, -12),
		Size = UDim2.new(0, W, 1, -24), BackgroundTransparency = 1, Active = false, ZIndex = 200,
	}, gui)
	new("UIListLayout", {
		Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder,
		VerticalAlignment = Enum.VerticalAlignment.Bottom, HorizontalAlignment = Enum.HorizontalAlignment.Right,
	}, holder)
	local counter = 0

	notify = function(subtitle, text, duration)
		counter = counter + 1
		-- giữ tối đa TOAST_MAX thông báo: bỏ cái cũ nhất
		local existing = {}
		for _, c in ipairs(holder:GetChildren()) do
			if c:IsA("Frame") then existing[#existing + 1] = c end
		end
		table.sort(existing, function(a, b) return a.LayoutOrder < b.LayoutOrder end)
		while #existing >= TOAST_MAX do existing[1]:Destroy(); table.remove(existing, 1) end

		local wrap = new("Frame", {
			LayoutOrder = counter, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundTransparency = 1, ZIndex = 200,
		}, holder)
		local card = new("Frame", {
			Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Position = UDim2.new(0, W + 20, 0, 0),
			BackgroundColor3 = C.bg, BackgroundTransparency = 0.05, ZIndex = 201,
		}, wrap)
		corner(card, 12)
		stroke(card, C.border, 2)
		new("UIPadding", {
			PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12),
			PaddingTop = UDim.new(0, 10), PaddingBottom = UDim.new(0, 12),
		}, card)
		new("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }, card)

		local head = new("Frame", { LayoutOrder = 1, Size = UDim2.new(1, 0, 0, 34), BackgroundTransparency = 1, ZIndex = 202 }, card)
		local icon = new("ImageLabel", {
			Size = UDim2.fromOffset(34, 34), BackgroundColor3 = LOGO_ORANGE, Image = "rbxassetid://105974078675706",
			ScaleType = Enum.ScaleType.Fit, ZIndex = 203,
		}, head)
		corner(icon, 17)
		new("TextLabel", {
			BackgroundTransparency = 1, Position = UDim2.fromOffset(44, 0), Size = UDim2.new(1, -44 - 30, 1, 0),
			Font = Enum.Font.GothamBold, TextSize = 16, TextColor3 = C.text, RichText = true,
			TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 203,
			Text = '<font color="#FF8C14">Halloween Hub</font> ' .. (subtitle or ""),
		}, head)
		local close = new("TextButton", {
			AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5, 0), Size = UDim2.fromOffset(26, 26),
			BackgroundTransparency = 1, Text = "✕", TextColor3 = C.text, Font = Enum.Font.GothamBold,
			TextSize = 18, ZIndex = 204,
		}, head)
		new("TextLabel", {
			LayoutOrder = 2, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
			Font = Enum.Font.Gotham, TextSize = 14, TextColor3 = C.text, TextWrapped = true,
			TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, ZIndex = 202,
			Text = text or "",
		}, card)

		TweenService:Create(card, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Position = UDim2.new(0, 0, 0, 0) }):Play()
		local dismissed = false
		local function dismiss()
			if dismissed then return end
			dismissed = true
			local tw = TweenService:Create(card, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In), { Position = UDim2.new(0, W + 20, 0, 0) })
			tw.Completed:Connect(function() if wrap.Parent then wrap:Destroy() end end)
			tw:Play()
		end
		close.MouseButton1Click:Connect(dismiss)
		local secs = duration == nil and 6 or duration
		if secs > 0 then task.delay(secs, dismiss) end
		return dismiss -- gọi để tắt thông báo bằng code
	end
end
ENV.HalloweenNotify = function(...) pcall(notify, ...) end

-- Thông báo khởi động (không có thanh loading)
if isVI() then
	notify("UI", "Menu đã sẵn sàng. Bấm nút logo ở cạnh trái màn hình để ẩn/hiện menu.", 8)
	task.delay(0.4, function() notify("", "Chúc bạn chơi vui! 🎃", 6) end)
else
	notify("UI", "Menu is ready. Press the logo button on the left of the screen to show/hide the menu.", 8)
	task.delay(0.4, function() notify("", "Have fun! 🎃", 6) end)
end

-- ===== Thông báo vật phẩm + sự kiện =====
-- Vật phẩm mới vào túi đồ -> báo 6 giây. Sự kiện/đảo xuất hiện -> báo và giữ cho tới khi sự kiện biến mất thì tự tắt (tối đa 5 phút).
do
	local function on(key) return cfg.Setting[key] ~= false end

	-- Vật phẩm: chỉ báo tên chưa từng thấy (cầm/cất vũ khí di chuyển giữa Character và Backpack sẽ không báo lại)
	local known = {}
	local function noteTool(t, announce)
		if not t:IsA("Tool") or known[t.Name] then return end
		known[t.Name] = true
		if announce and on("Item Notifications") then
			notify("", (isVI() and "Đã nhận vật phẩm: " or "Item obtained: ") .. t.Name, 6)
		end
	end
	local function watchContainer(c)
		for _, t in ipairs(c:GetChildren()) do noteTool(t, false) end
		track(c.ChildAdded:Connect(function(t) noteTool(t, true) end))
		-- Vật phẩm mất hẳn khỏi cả túi đồ lẫn tay (dùng / bỏ / đổi) thì cho phép báo lại khi nhận lần sau.
		-- Chờ 1.5 giây vì cầm / cất vũ khí chỉ chuyển giữa Backpack và Character.
		track(c.ChildRemoved:Connect(function(t)
			if not t:IsA("Tool") then return end
			local name = t.Name
			task.delay(1.5, function()
				local bp2, ch2 = player:FindFirstChildOfClass("Backpack"), player.Character
				if not ((bp2 and bp2:FindFirstChild(name)) or (ch2 and ch2:FindFirstChild(name))) then known[name] = nil end
			end)
		end))
	end
	local bp = player:FindFirstChildOfClass("Backpack")
	if bp then watchContainer(bp) end
	if player.Character then watchContainer(player.Character) end
	track(player.CharacterAdded:Connect(function(ch)
		watchContainer(ch)
		local newBp = player:WaitForChild("Backpack", 10)
		if newBp then watchContainer(newBp) end
	end))

	-- Trái ác quỷ rơi ngoài map
	track(workspace.ChildAdded:Connect(function(o)
		if o:IsA("Tool") and o.Name:find("Fruit", 1, true) and on("Event Notifications") then
			notify("", (isVI() and "Trái ác quỷ xuất hiện: " or "Fruit spawned: ") .. o.Name, 8)
		end
	end))

	-- Sự kiện / đảo
	local active = {} -- [i] = hàm tắt thông báo đang hiện
	task.spawn(function()
		task.wait(3) -- chờ game tải xong
		while gui.Parent do
			for i, ev in ipairs(eventDetectors) do
				local ok, present = pcall(ev[3])
				present = ok and present and true or false
				if ev[5] == false then
					-- boss trong server: không hiện thông báo, chỉ hiện trong menu (tab Trạng thái và máy chủ)
				elseif present and not active[i] then
					if on("Event Notifications") then
						active[i] = notify("", isVI() and ev[1] or ev[2], ev[4] or 300)
					else
						active[i] = function() end -- tắt thông báo thì vẫn đánh dấu đã thấy
					end
				elseif not present and active[i] then
					pcall(active[i])
					active[i] = nil
				end
			end
			task.wait(2)
		end
	end)
end

-- ===== Hộp thoại cảnh báo khi xóa menu =====
local confirmOverlay
showDeleteConfirm = function()
	if confirmOverlay and confirmOverlay.Parent then return end
	local vi = isVI()
	confirmOverlay = new("Frame", {
		Name = "DeleteConfirm", Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0),
		BackgroundTransparency = 0.45, Active = true, ZIndex = 200,
	}, gui)
	local box = new("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(340, 176), BackgroundColor3 = C.bg, ZIndex = 201,
	}, confirmOverlay)
	corner(box, 14)
	fireStroke(box, 2.5)
	new("UIScale", { Scale = math.clamp(menuScale.Scale + 0.1, 0.7, 1) }, box)
	local function t(text, size, y, h, col, bold)
		local l = label(box, text, size, UDim2.fromOffset(16, y), UDim2.new(1, -32, 0, h), col, bold)
		l.ZIndex = 202; l.TextWrapped = true; l.TextTruncate = Enum.TextTruncate.None
		l.TextYAlignment = Enum.TextYAlignment.Top
		return l
	end
	t(vi and "⚠ Cảnh báo" or "⚠ Warning", 18, 12, 26, C.yellow, true)
	t(vi and "Bạn có chắc muốn XÓA menu không? Menu sẽ bị xóa hẳn, muốn dùng lại phải chạy lại script."
		or "Are you sure you want to DELETE the menu? It will be removed completely and you must re-run the script to use it again.",
		13, 44, 66, C.text, false)
	local function btn(text, x, bg, cb)
		local b = new("TextButton", {
			Position = UDim2.new(x, x == 0 and 16 or 8, 1, -46), Size = UDim2.new(0.5, -24, 0, 34),
			BackgroundColor3 = bg, Text = text, TextColor3 = Color3.new(1, 1, 1),
			Font = Enum.Font.GothamBold, TextSize = 14, ZIndex = 202,
		}, box)
		corner(b, 10)
		stroke(b, C.border, 1)
		b.MouseButton1Click:Connect(cb)
		return b
	end
	btn(vi and "Hủy" or "Cancel", 0, C.panel, function() confirmOverlay:Destroy() end)
	btn(vi and "Xóa menu" or "Delete", 0.5, Color3.fromRGB(170, 40, 20), function()
		destroyMenu()
	end)
end

-- ===== Phím tắt ẩn/hiện menu =====
local keyName = (cfg.Setting and cfg.Setting["Menu Keybind"]) or "LeftControl"
local ok, keyCode = pcall(function() return Enum.KeyCode[keyName] end)
if not ok or not keyCode then keyCode = Enum.KeyCode.LeftControl end
if keyCode then
	track(UIS.InputBegan:Connect(function(input, processed)
		if not processed and input.KeyCode == keyCode then
			main.Visible = not main.Visible
		end
	end))
end

-- Các công tắc lưu trạng thái trong ENV.Halloween. Hiện chỉ gắn logic cho: tự bật Haki Quan sát (Ken).

-- ===== Tự động bật Haki Vũ trang + Haki Quan sát =====
-- (ReplicatedStorage + getRemote được khai báo sớm hơn, ở phần tab Cửa hàng)
local function aliveCharacter()
	local ch = player.Character
	local hum = ch and ch:FindFirstChildOfClass("Humanoid")
	if ch and hum and hum.Health > 0 and ch:FindFirstChild("HumanoidRootPart") then return ch end
end

local lastKen = 0
local kenChar = nil -- nhân vật đã được bật Ken
-- Dấu hiệu Ken đang bật: ScreenGui.ImageLabel trong PlayerGui (theo trí nhớ, chưa kiểm chứng; sai thì chỉ bật lại theo chu kỳ 8 giây)
local function kenIsOn()
	local sg = playerGui:FindFirstChild("ScreenGui")
	return sg ~= nil and sg:FindFirstChild("ImageLabel") ~= nil
end
-- Ken = CommE:FireServer("Ken", true); giữ tên cũ CommonE làm dự phòng. (Không còn tự bật Buso.)
local function kenRemote() return getRemote("CommE") or getRemote("CommonE") end
-- force = true: bật ngay khi vừa mở menu / vừa bật công tắc / vừa bám quái, không chờ chu kỳ
local function hakiStep(force)
	local ch = aliveCharacter()
	if not ch then return end
	local now = os.clock()
	local RTh = ENV.HalloweenRT or {}
	local fighting = RTh.farmNeed or RTh.pvpNeed -- đang đánh: kiểm tra Haki dày hơn
	local hakiCfg, obsCfg = cfg.Haki or {}, cfg.Observation or {}

	-- Quan sát (Ken): bật khi hồi sinh; nếu bị tắt thì bật lại (chờ ít nhất 8 giây giữa 2 lần, 1 giây khi mở menu / vào trận)
	if obsCfg["Auto Turn On Observation"] then
		local needOn = kenChar ~= ch or not kenIsOn()
		if needOn and now - lastKen > (force and 1 or 8) then
			kenChar, lastKen = ch, now
			local r = kenRemote()
			if r then pcall(function() r:FireServer("Ken", true) end) end
		end
	end
end

-- Mở menu lên (bấm logo, phím tắt, nút +) thì kiểm tra và bật lại Haki ngay
main:GetPropertyChangedSignal("Visible"):Connect(function()
	if main.Visible then task.defer(function() pcall(hakiStep, true) end) end
end)

-- Vũ khí: CHỈ cầm khi thật sự cần đánh (đang bám quái / đang đuổi người chơi).
-- Các chức năng không cần đánh (nhặt berry, Ken, đổi server...) thì cất vũ khí đi, không cầm.
-- Trạng thái dùng chung giữa các phần của script nằm trong ENV.HalloweenRT:
--   farmNeed / pvpNeed : đang cần đánh;  weaponOverride : ép loại vũ khí (vd Mastery);  scriptEquipped : tool do script cầm
ENV.HalloweenRT = ENV.HalloweenRT or {}
ENV.HalloweenRT.farmNeed, ENV.HalloweenRT.pvpNeed = false, false
ENV.HalloweenRT.weaponOverride, ENV.HalloweenRT.scriptEquipped = nil, nil
ENV.HalloweenRT.hakiStep = hakiStep -- để vòng farm gọi bật Haki ngay khi bám quái

local function heldTool(ch)
	for _, t in ipairs(ch:GetChildren()) do
		if t:IsA("Tool") then return t end
	end
end

local function equipStep()
	local RT = ENV.HalloweenRT
	local sf = cfg["Setting Farm"] or {}
	local ch = aliveCharacter()
	local hum = ch and ch:FindFirstChildOfClass("Humanoid")
	if not hum then return end
	local held = heldTool(ch)
	if not (RT.farmNeed or RT.pvpNeed) or not sf["Auto Equip Selected Weapon"] then
		-- không cần đánh: cất vũ khí mà script đã cầm (không đụng vào đồ người chơi tự cầm)
		if held and RT.scriptEquipped and held == RT.scriptEquipped then hum:UnequipTools() end
		RT.scriptEquipped = nil
		return
	end
	local want = RT.weaponOverride or sf["Select Weapon"]
	if held and held.ToolTip == want then RT.scriptEquipped = held return end -- đã cầm đúng loại
	local bp = player:FindFirstChildOfClass("Backpack")
	if not bp then return end
	for _, t in ipairs(bp:GetChildren()) do
		if t:IsA("Tool") and t.ToolTip == want then
			hum:EquipTool(t) -- tự cất vũ khí đang cầm (loại cũ) rồi cầm loại mới
			RT.scriptEquipped = t
			return
		end
	end
end

task.spawn(function()
	while gui.Parent do
		pcall(hakiStep)
		task.wait(1)
	end
end)
task.spawn(function()
	while gui.Parent do
		pcall(equipStep)
		task.wait(0.25)
	end
end)
-- Đổi loại vũ khí trong menu: đổi ngay, loại cũ được cất
Hooks["Select Weapon"] = function() pcall(equipStep) end
-- Tắt rồi bật lại công tắc Quan sát thì cho phép bật Ken lại
Hooks["Auto Turn On Observation"] = function() kenChar = nil; lastKen = 0; pcall(hakiStep, true) end

-- ===== Người chơi: tốc độ chạy, nhảy cao, đi trên nước, xuyên tường, bay =====
-- Chỉ chỉnh thuộc tính của nhân vật phía client, không gọi remote nào. Game có thể tự đặt lại giá trị.
do
	local FLY_SPEED = 90
	local orig = { speed = nil, jump = nil, waterSize = nil, water = nil }
	local noclipParts = {}
	local flyVel
	local function pcfg(k) return (cfg.Player or {})[k] end
	local function numCfg(k, lo, hi, d)
		local n = tonumber(pcfg(k)) or d
		return math.clamp(n, lo, hi)
	end

	local function stopFly()
		if flyVel then flyVel:Destroy(); flyVel = nil end
	end
	local function restoreNoclip()
		for part in pairs(noclipParts) do
			if part.Parent then part.CanCollide = true end
		end
		table.clear(noclipParts)
	end

	track(RunService.Heartbeat:Connect(function()
		local ch = aliveCharacter()
		local hum = ch and ch:FindFirstChildOfClass("Humanoid")
		local hrp = ch and ch:FindFirstChild("HumanoidRootPart")

		-- Tốc độ chạy
		if hum then
			if pcfg("Change WalkSpeed") then
				orig.speed = orig.speed or hum.WalkSpeed
				hum.WalkSpeed = numCfg("Input WalkSpeed", 0, 500, 16)
			elseif orig.speed then
				hum.WalkSpeed = orig.speed
				orig.speed = nil
			end
			-- Nhảy cao
			if pcfg("Change JumpPower") then
				orig.jump = orig.jump or hum.JumpPower
				hum.UseJumpPower = true
				hum.JumpPower = numCfg("Input JumpPower", 0, 500, 50)
			elseif orig.jump then
				hum.JumpPower = orig.jump
				orig.jump = nil
			end
		end

		-- Đi trên mặt nước: làm dày mặt phẳng nước ở phía client để đứng lên được
		local map = workspace:FindFirstChild("Map")
		local water = map and map:FindFirstChild("WaterBase-Plane")
		if water and water:IsA("BasePart") then
			if pcfg("Walk On Water ") then
				if not orig.waterSize then orig.water, orig.waterSize = water, water.Size end
				water.Size = Vector3.new(1000, 112, 1000)
			elseif orig.waterSize and orig.water == water then
				water.Size = orig.waterSize
				orig.waterSize = nil
			end
		end

		-- Xuyên tường
		if ch and pcfg("Noclip") then
			for _, d in ipairs(ch:GetDescendants()) do
				if d:IsA("BasePart") and d.CanCollide then
					noclipParts[d] = true
					d.CanCollide = false
				end
			end
		elseif next(noclipParts) then
			restoreNoclip()
		end

		-- Bay
		if hum and hrp and pcfg("Fly") then
			if not flyVel or flyVel.Parent ~= hrp then
				stopFly()
				flyVel = Instance.new("BodyVelocity")
				flyVel.MaxForce = Vector3.new(1e5, 1e5, 1e5)
				flyVel.Velocity = Vector3.zero
				flyVel.Parent = hrp
			end
			local cam = workspace.CurrentCamera
			local move = hum.MoveDirection
			local vel = Vector3.zero
			if cam and move.Magnitude > 0 then
				local look = cam.CFrame.LookVector
				local flat = Vector3.new(look.X, 0, look.Z)
				local fwd = flat.Magnitude > 0 and move:Dot(flat.Unit) or 0
				vel = move * FLY_SPEED + Vector3.new(0, look.Y * fwd * FLY_SPEED, 0)
			end
			flyVel.Velocity = vel
		else
			stopFly()
		end
	end))
end

-- ===== Fix Lag / Boost Fps / Clear Map (xóa đá) =====
-- Chỉ đổi thuộc tính hiển thị ở phía client và khôi phục lại khi tắt công tắc. Không xóa object thật.
do
	local Lighting = game:GetService("Lighting")

	-- Tạo một "tính năng" có thể bật/tắt: duyệt các object, ghi nhớ giá trị gốc để khôi phục
	local function feature(rootFn, applyOne, onStart, onStop)
		local f, recs, conn = { on = false }, {}, nil
		local function mark(inst, prop, value)
			local ok, old = pcall(function() return inst[prop] end)
			if not ok or old == value then return end
			local rec = recs[inst]
			if not rec then rec = {}; recs[inst] = rec end
			if rec[prop] == nil then rec[prop] = old end
			pcall(function() inst[prop] = value end)
		end
		function f.start()
			if f.on then return end
			f.on = true
			if onStart then pcall(onStart, mark) end
			local root = rootFn()
			if not root then return end
			task.spawn(function()
				local n = 0
				for _, d in ipairs(root:GetDescendants()) do
					if not f.on then return end
					pcall(applyOne, d, mark)
					n = n + 1
					if n % 400 == 0 then task.wait() end -- chia nhỏ để không đứng hình
				end
			end)
			conn = root.DescendantAdded:Connect(function(d)
				if f.on then pcall(applyOne, d, mark) end
			end)
		end
		function f.stop()
			if not f.on then return end
			f.on = false
			if conn then conn:Disconnect(); conn = nil end
			for inst, props in pairs(recs) do
				if inst.Parent then
					for prop, v in pairs(props) do pcall(function() inst[prop] = v end) end
				end
			end
			table.clear(recs)
			if onStop then pcall(onStop) end
		end
		return f
	end

	-- Fix Lag: tắt hiệu ứng, bóng đổ, hậu kỳ, hạ chất lượng đồ họa
	local origQuality
	local fixLag = feature(function() return workspace end, function(d, mark)
		if d:IsA("ParticleEmitter") or d:IsA("Trail") or d:IsA("Beam") or d:IsA("Fire")
			or d:IsA("Smoke") or d:IsA("Sparkles") then
			mark(d, "Enabled", false)
		end
	end, function(mark)
		mark(Lighting, "GlobalShadows", false)
		for _, e in ipairs(Lighting:GetChildren()) do
			if e:IsA("PostEffect") or e:IsA("Atmosphere") then pcall(function() mark(e, "Enabled", false) end) end
		end
		local terrain = workspace:FindFirstChildOfClass("Terrain")
		if terrain then mark(terrain, "WaterWaveSize", 0); mark(terrain, "WaterReflectance", 0) end
		pcall(function()
			local r = settings().Rendering
			origQuality = origQuality or r.QualityLevel
			r.QualityLevel = Enum.QualityLevel.Level01
		end)
	end, function()
		pcall(function()
			if origQuality then settings().Rendering.QualityLevel = origQuality; origQuality = nil end
		end)
	end)

	-- Boost Fps: vật liệu đơn giản, bỏ phản chiếu và decal/texture (bỏ qua nhân vật)
	local function isCharacterPart(d)
		return d:FindFirstAncestorOfClass("Model") and d:FindFirstAncestorOfClass("Model"):FindFirstChildOfClass("Humanoid") ~= nil
	end
	local boost = feature(function() return workspace end, function(d, mark)
		if d:IsA("BasePart") and not d:IsA("Terrain") and not isCharacterPart(d) then
			mark(d, "Material", Enum.Material.SmoothPlastic)
			mark(d, "Reflectance", 0)
		elseif (d:IsA("Decal") or d:IsA("Texture")) and not isCharacterPart(d) then
			mark(d, "Transparency", 1)
		end
	end)

	-- Clear Map (xóa đá): ẩn hình các phần có tên rock / stone / boulder trong workspace.Map
	local function nameIsRock(n)
		n = n:lower()
		return n:find("rock", 1, true) or n:find("stone", 1, true) or n:find("boulder", 1, true)
	end
	local clearMap = feature(function() return workspace:FindFirstChild("Map") end, function(d, mark)
		if not d:IsA("BasePart") or d:IsA("Terrain") then return end
		local hit = nameIsRock(d.Name)
		local a = d.Parent
		for _ = 1, 3 do -- kiểm tra tên của tối đa 3 cấp cha (vd: Model "Rocks")
			if hit or not a or a == workspace then break end
			hit = nameIsRock(a.Name)
			a = a.Parent
		end
		if hit then
			mark(d, "Transparency", 1)
			for _, c in ipairs(d:GetChildren()) do
				if c:IsA("Decal") or c:IsA("Texture") then mark(c, "Transparency", 1) end
			end
		end
	end)

	local function bind(key, f)
		local function sync()
			if cfg.Setting[key] then f.start() else f.stop() end
		end
		Hooks[key] = sync
		sync() -- áp dụng giá trị đã lưu khi mở menu
	end
	bind("Fix Lag", fixLag)
	bind("Boost Fps", boost)
	bind("Clear Map", clearMap)
end

-- ===== ESP: hiện tên, khoảng cách (và số máu) với màu riêng cho từng loại =====
-- Chỉ vẽ nhãn ở phía client. Tên object theo trí nhớ nên một số loại có thể không tìm thấy.
-- Quét nhẹ 4 lần/giây cho loại thường; loại "nặng" (rương, berry...) quét 1 lần rồi nghe DescendantAdded để không giật.
do
	local ESP_CATS = {
		{ key = "ESP Fruit", color = Color3.fromRGB(255, 80, 200) },
		{ key = "ESP Island", color = Color3.fromRGB(70, 200, 255) },
		{ key = "ESP Berry", color = Color3.fromRGB(255, 70, 70), heavy = true, needle = "berry" },
		{ key = "ESP Cursed Seed", color = Color3.fromRGB(180, 90, 255), heavy = true, needle = "seed" },
		{ key = "ESP Gear", color = Color3.fromRGB(255, 220, 60), heavy = true, needle = "gear" },
		{ key = "ESP Player", color = Color3.fromRGB(90, 255, 120), health = true },
		{ key = "ESP Monster", color = Color3.fromRGB(255, 150, 40), health = true, maxDist = 500, maxCount = 30 },
		{ key = "ESP Sea", color = Color3.fromRGB(60, 190, 255), health = true },
		{ key = "ESP Chest", color = Color3.fromRGB(255, 215, 0), heavy = true, needle = "chest" },
	}
	local folder = new("Folder", { Name = "HalloweenESP" }, playerGui)
	gui.Destroying:Connect(function() folder:Destroy() end)

	local entries = {} -- [target] = { cat, adornee, label, bb, name, hum, last }
	local function removeEntry(target)
		local e = entries[target]
		if e then e.bb:Destroy(); entries[target] = nil end
	end
	local function partOf(o)
		if o:IsA("BasePart") then return o end
		if o:IsA("Model") then return o:FindFirstChild("HumanoidRootPart") or o.PrimaryPart or o:FindFirstChildWhichIsA("BasePart", true) end -- ưu tiên HRP để thanh không nhảy theo hoạt ảnh
		if o:IsA("Tool") then return o:FindFirstChild("Handle") or o:FindFirstChildWhichIsA("BasePart", true) end
	end
	local function findHum(target)
		return target:FindFirstChildOfClass("Humanoid") or target:FindFirstChildWhichIsA("Humanoid", true)
	end
	local function addEntry(cat, target, name)
		if entries[target] then return end
		local adornee = partOf(target)
		if not adornee then return end
		local espCfg = cfg.ESP or {}
		local maxDistance = math.clamp(tonumber(espCfg["ESP Max Distance"]) or 1500, 100, 10000)
		local bb = new("BillboardGui", {
			Size = UDim2.fromOffset(190, cat.health and 58 or 42), AlwaysOnTop = true,
			StudsOffset = Vector3.new(0, 3, 0), MaxDistance = math.min(cat.maxDist or maxDistance, maxDistance),
			Adornee = adornee, LightInfluence = 0, ResetOnSpawn = false,
		}, folder)
		local lbl = new("TextLabel", {
			BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1),
			Font = Enum.Font.GothamBold, TextSize = 13, TextWrapped = true,
			TextColor3 = cat.color, TextStrokeTransparency = 0.15,
			TextStrokeColor3 = Color3.new(0, 0, 0), Text = name,
		}, bb)
		entries[target] = { cat = cat, adornee = adornee, label = lbl, bb = bb, name = name, hum = cat.health and findHum(target) or nil }
		return entries[target]
	end

	local function isCharacterObj(o)
		local m = o:FindFirstAncestorOfClass("Model")
		return m and m:FindFirstChildOfClass("Humanoid") ~= nil
	end

	local function matchNeedle(cat, o)
		if not (o:IsA("BasePart") or o:IsA("Model")) then return false end
		if not o.Name:lower():find(cat.needle, 1, true) then return false end
		local p = o.Parent
		if p and p.Name:lower():find(cat.needle, 1, true) then return false end -- chỉ lấy object ngoài cùng
		return not isCharacterObj(o)
	end

	-- Quét nhẹ: trả về tập các target còn tồn tại của loại này
	local function scan(cat)
		local seen = {}
		local function add(target, name) seen[target] = true; addEntry(cat, target, name) end
		if cat.key == "ESP Fruit" then
			for _, o in ipairs(workspace:GetChildren()) do
				if o:IsA("Tool") and o.Name:find("Fruit", 1, true) then add(o, o.Name) end
			end
		elseif cat.key == "ESP Player" then
			for _, plr in ipairs(Players:GetPlayers()) do
				local ch = plr.Character
				if plr ~= player and ch and ch.Parent and ch:FindFirstChildOfClass("Humanoid") and ch:FindFirstChild("HumanoidRootPart") then
					add(ch, (plr.DisplayName ~= "" and plr.DisplayName) or plr.Name)
					local e = entries[ch]
					if e then
						local tn = plr.Team and plr.Team.Name
						e.label.TextColor3 = (tn == "Pirates" and Color3.fromRGB(255, 90, 90)) or (tn == "Marines" and Color3.fromRGB(90, 160, 255)) or cat.color
					end
				end
			end
		elseif cat.key == "ESP Monster" then
			local en = workspace:FindFirstChild("Enemies")
			local me = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
			if en and me then
				local list = {}
				for _, m in ipairs(en:GetChildren()) do
					local r, h = m:FindFirstChild("HumanoidRootPart"), m:FindFirstChildOfClass("Humanoid")
					if r and h and h.Health > 0 then
						local d = (r.Position - me.Position).Magnitude
						if d <= cat.maxDist then list[#list + 1] = { m, d } end
					end
				end
				table.sort(list, function(x, y) return x[2] < y[2] end)
				for i = 1, math.min(#list, cat.maxCount) do add(list[i][1], list[i][1].Name) end
			end
		elseif cat.key == "ESP Sea" then
			for _, fname in ipairs({ "SeaBeasts", "Boats", "SeaEvents" }) do
				local f = workspace:FindFirstChild(fname)
				if f then
					for _, o in ipairs(f:GetChildren()) do
						if o:IsA("Model") or o:IsA("BasePart") then add(o, o.Name) end
					end
				end
			end
			local en = workspace:FindFirstChild("Enemies")
			if en then
				for _, m in ipairs(en:GetChildren()) do
					local n = m.Name:lower()
					if n:find("shark", 1, true) or n:find("leviathan", 1, true) or n:find("seabeast", 1, true)
						or n:find("sea beast", 1, true) or n:find("piranha", 1, true) then
						add(m, m.Name)
					end
				end
			end
		elseif cat.key == "ESP Island" then
			local w = workspace:FindFirstChild("_WorldOrigin")
			local locs = w and w:FindFirstChild("Locations")
			if locs then
				for _, o in ipairs(locs:GetChildren()) do add(o, o.Name) end
			else -- dự phòng: các Model đảo trực tiếp trong workspace.Map
				local map = workspace:FindFirstChild("Map")
				if map then
					for _, o in ipairs(map:GetChildren()) do
						if o:IsA("Model") and partOf(o) then add(o, o.Name) end
					end
				end
			end
		end
		return seen
	end

	local function isOn(cat) return cfg.ESP and cfg.ESP[cat.key] == true end

	local function cleanCat(cat, seen)
		for target, e in pairs(entries) do
			if e.cat == cat and (not seen or not seen[target]) then removeEntry(target) end
		end
	end

	-- Loại nặng: quét toàn map đúng 1 lần (chia nhỏ), sau đó chỉ thêm khi có object mới xuất hiện
	local heavyScanned, descConn = {}, nil
	local function anyHeavyOn()
		for _, cat in ipairs(ESP_CATS) do
			if cat.heavy and isOn(cat) then return true end
		end
		return false
	end
	local function onDescAdded(o)
		if not (o:IsA("BasePart") or o:IsA("Model")) then return end
		for _, cat in ipairs(ESP_CATS) do
			if cat.heavy and isOn(cat) and heavyScanned[cat.key] and matchNeedle(cat, o) then
				addEntry(cat, o, o.Name)
			end
		end
	end
	local function initialHeavyScan(cat)
		heavyScanned[cat.key] = "running"
		task.spawn(function()
			local n = 0
			for _, o in ipairs(workspace:GetDescendants()) do
				n = n + 1
				if n % 2000 == 0 then task.wait() end
				if matchNeedle(cat, o) then addEntry(cat, o, o.Name) end
			end
			heavyScanned[cat.key] = true
		end)
	end

	local cycling = false
	local function cycle(tickN)
		if cycling then return end
		cycling = true
		for _, cat in ipairs(ESP_CATS) do
			if isOn(cat) then
				if cat.heavy then
					if not heavyScanned[cat.key] then initialHeavyScan(cat) end
				elseif cat.key ~= "ESP Monster" or tickN % 2 == 0 then
					local ok, seen = pcall(scan, cat)
					if ok then cleanCat(cat, seen) end
				end
			else
				heavyScanned[cat.key] = nil
				cleanCat(cat, nil)
			end
		end
		if anyHeavyOn() then
			if not descConn then descConn = workspace.DescendantAdded:Connect(onDescAdded) end
		elseif descConn then
			descConn:Disconnect(); descConn = nil
		end
		cycling = false
	end

	-- Bật công tắc là quét ngay, không chờ vòng lặp
	for _, cat in ipairs(ESP_CATS) do
		Hooks[cat.key] = function() cycle(0) end
	end
	Hooks["ESP Max Distance"] = function()
		local limit = math.clamp(tonumber((cfg.ESP or {})["ESP Max Distance"]) or 1500, 100, 10000)
		for _, entry in pairs(entries) do
			if entry.bb and entry.bb.Parent then
				entry.bb.MaxDistance = math.min(entry.cat.maxDist or limit, limit)
			end
		end
	end
	Hooks["ESP Show Distance"] = function() end
	Hooks["ESP Show Health"] = function() end
	-- Người chơi vào / nhân vật hồi sinh là hiện ngay
	local function watchPlayer(plr)
		plr.CharacterAdded:Connect(function() task.wait(0.2); cycle(0) end)
	end
	for _, plr in ipairs(Players:GetPlayers()) do watchPlayer(plr) end
	Players.PlayerAdded:Connect(watchPlayer)
	local enemies = workspace:FindFirstChild("Enemies")
	if enemies then enemies.ChildAdded:Connect(function() task.defer(cycle, 0) end) end

	task.spawn(function()
		local tickN = 0
		while gui.Parent do
			pcall(cycle, tickN)
			tickN = tickN + 1
			task.wait(0.25)
		end
		if descConn then descConn:Disconnect() end
	end)

	-- Cập nhật khoảng cách và số máu (chỉ ghi lại khi chữ thay đổi)
	task.spawn(function()
		while gui.Parent do
			local ch = player.Character
			local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
			for target, e in pairs(entries) do
				if not e.adornee.Parent or not target.Parent then
					removeEntry(target)
				else
					if e.cat.health and (not e.hum or not e.hum.Parent) then e.hum = findHum(target) end
					local espCfg = cfg.ESP or {}
					local prefix = e.name
					if e.cat.key == "ESP Island" then prefix = "🏝 " .. prefix
					elseif e.cat.key == "ESP Sea" then prefix = "🌊 " .. prefix
					elseif e.cat.key == "ESP Monster" then prefix = "⚔ " .. prefix
					elseif e.cat.key == "ESP Fruit" then prefix = "🍎 " .. prefix end
					local lines = { prefix }
					if espCfg["ESP Show Distance"] ~= false and hrp then
						lines[#lines + 1] = "↔ " .. math.floor((e.adornee.Position - hrp.Position).Magnitude) .. " studs"
					end
					if espCfg["ESP Show Health"] ~= false and e.hum then
						lines[#lines + 1] = "❤ " .. math.floor(e.hum.Health) .. " / " .. math.floor(e.hum.MaxHealth)
					end
					local txt = table.concat(lines, "\n")
					if txt ~= e.last then e.last = txt; e.label.Text = txt end
				end
			end
			task.wait(0.15)
		end
	end)
end

-- ===== Rương: bay tới rương gần nhất, nhặt xong (hoặc rương biến mất) là bay ngay sang rương khác =====
do
	local CollectionService = game:GetService("CollectionService")
	local busy = false
	local skip = {} -- [part] = thời điểm hết hạn bỏ qua (rương vừa nhặt / không tới được)
	local function skipFor(part, sec) skip[part] = os.clock() + sec end
	local function chestValid(p)
		return p and p.Parent and p:IsDescendantOf(workspace) and not (skip[p] and skip[p] > os.clock())
	end
	local function chestParts()
		local list, seen = {}, {}
		local function add(o)
			local p = o:IsA("BasePart") and o or (o:IsA("Model") and (o.PrimaryPart or o:FindFirstChildWhichIsA("BasePart", true)))
			if p and not seen[p] and chestValid(p) then seen[p] = true; list[#list + 1] = p end
		end
		local ok, tagged = pcall(function() return CollectionService:GetTagged("_ChestTagged") end)
		if ok then for _, o in ipairs(tagged) do add(o) end end
		local cm = workspace:FindFirstChild("ChestModels")
		if cm then for _, o in ipairs(cm:GetChildren()) do add(o) end end
		if #list == 0 then
			for _, o in ipairs(workspace:GetChildren()) do
				if o.Name:lower():find("chest", 1, true) and (o:IsA("Model") or o:IsA("BasePart")) then add(o) end
			end
		end
		for p, t in pairs(skip) do if t <= os.clock() or not p.Parent then skip[p] = nil end end
		return list
	end
	local function nearest(hrp)
		local best, bd
		for _, p in ipairs(chestParts()) do
			local d = (p.Position - hrp.Position).Magnitude
			if not bd or d < bd then best, bd = p, d end
		end
		return best, bd
	end
	local function chestActive()
		local c = cfg.Chest or {}
		return c["Auto Chest"] or c["Auto Chest Hop"]
	end

	local HttpService = game:GetService("HttpService")
	local TeleportService = game:GetService("TeleportService")
	local collected, hopping, lastJob = 0, false, game.JobId
	local hopToken = 0 -- tăng lên khi tắt Auto Chest Hop để huỷ lần hop đang chạy
	local function hopWanted() return (cfg.Chest or {})["Auto Chest Hop"] == true end

	-- Tìm 1 server bất kỳ trong game này (còn chỗ, khác server hiện tại) rồi dịch chuyển sang
	local function httpGet(url)
		local ok, body = pcall(function() return game:HttpGet(url) end)
		if ok and type(body) == "string" and body ~= "" then return body end
		local req = (type(request) == "function" and request) or (type(http_request) == "function" and http_request)
		if req then
			local ok2, res = pcall(req, { Url = url, Method = "GET" })
			if ok2 and type(res) == "table" and res.Body then return res.Body end
		end
	end
	local function hopRandomServer()
		if hopping then return end
		hopping = true
		hopToken = hopToken + 1
		local myToken = hopToken
		local servers = {}
		local cursor = ""
		for _ = 1, 3 do -- tối đa 3 trang x 100 server
			local url = ("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100"):format(game.PlaceId)
			if cursor ~= "" then url = url .. "&cursor=" .. cursor end
			local body = httpGet(url)
			if not hopWanted() or myToken ~= hopToken then hopping = false; return end
			local ok, data = pcall(function() return body and HttpService:JSONDecode(body) end)
			if not ok or type(data) ~= "table" or type(data.data) ~= "table" then break end
			for _, sv in ipairs(data.data) do
				if sv.id ~= game.JobId and sv.id ~= lastJob and (sv.playing or 0) < (sv.maxPlayers or 12) - 1 then
					servers[#servers + 1] = sv.id
				end
			end
			cursor = data.nextPageCursor or ""
			if cursor == "" then break end
		end
		if not hopWanted() or myToken ~= hopToken then hopping = false; return end
		local okTp
		if #servers > 0 then
			okTp = pcall(function()
				TeleportService:TeleportToPlaceInstance(game.PlaceId, servers[math.random(#servers)], player)
			end)
		else -- không lấy được danh sách: để Roblox tự chọn server
			okTp = pcall(function() TeleportService:Teleport(game.PlaceId, player) end)
		end
		task.delay(12, function() if myToken == hopToken then hopping = false end end) -- thử lại nếu dịch chuyển thất bại
		return okTp
	end

	-- Bay tới rương theo từng khung hình. Trả về: "reached" | "gone" | "stopped" | "timeout"
	local function flyTo(hrp, target, speed)
		local t0 = os.clock()
		while true do
			if not chestActive() or not hrp.Parent then return "stopped" end
			if not chestValid(target) then return "gone" end -- rương mất giữa chừng
			local goal = target.Position + Vector3.new(0, 3, 0)
			local delta = goal - hrp.Position
			local dist = delta.Magnitude
			if dist <= 4 then return "reached" end
			if os.clock() - t0 > 25 then return "timeout" end
			local dt = RunService.Heartbeat:Wait()
			local newPos = hrp.Position + delta.Unit * math.min(dist, speed * dt)
			hrp.CFrame = CFrame.new(newPos) * (hrp.CFrame - hrp.CFrame.Position)
			hrp.AssemblyLinearVelocity = Vector3.zero
		end
	end

	local function step()
		local ch = aliveCharacter()
		local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
		if not hrp then return end
		local target = nearest(hrp)
		if not target then return end
		local speed = math.clamp(tonumber((cfg.Chest or {})["Chest Fly Speed"]) or 300, 50, 600)
		busy = true
		local res = flyTo(hrp, target, speed)
		if res == "reached" and chestValid(target) and hrp.Parent then
			hrp.CFrame = target.CFrame
			if type(firetouchinterest) == "function" then
				pcall(firetouchinterest, hrp, target, 0)
				pcall(firetouchinterest, hrp, target, 1)
			end
			-- chờ rương biến mất (đã nhặt); tối đa 0.8s rồi bỏ qua rương này 30s
			local t0 = os.clock()
			while chestValid(target) and os.clock() - t0 < 0.8 and chestActive() do
				hrp.CFrame = target.CFrame
				task.wait(0.05)
			end
			skipFor(target, 30)
			collected = collected + 1
		elseif res == "timeout" then
			skipFor(target, 60) -- không tới được thì thử rương khác
		end
		busy = false -- "gone": quay lại chọn rương khác ngay, không chờ
	end

	task.spawn(function()
		while gui.Parent do
			local c = cfg.Chest or {}
			local hopOn = c["Auto Chest Hop"]
			if chestActive() and not busy and not hopping then
				local ch = aliveCharacter()
				local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
				if hrp then
					local limit = math.max(1, tonumber(c["Value Collect Chest to Hop"]) or 20)
					local left = nearest(hrp)
					if hopOn and (collected >= limit or not left) then
						collected = 0
						pcall(hopRandomServer)
					else
						pcall(step)
						busy = false
						if left then task.wait() else task.wait(0.3) end
					end
				else
					task.wait(0.3)
				end
			else
				task.wait(0.3)
			end
		end
	end)
	Hooks["Auto Chest Hop"] = function()
		if not hopWanted() then
			hopToken = hopToken + 1 -- huỷ hop đang chờ
			hopping = false
			collected = 0
		end
	end
end

-- ===== Giữ logo để xem các chức năng đang bật =====
local panelToken = 0
activePanel = new("Frame", {
	Name = "HalloweenActiveList", Visible = false, BackgroundColor3 = C.panel,
	Size = UDim2.fromOffset(260, 80), ZIndex = 60,
}, gui)
corner(activePanel, 12)
stroke(activePanel, C.border, 2)
local panelTitle = new("TextLabel", {
	BackgroundTransparency = 1, Position = UDim2.fromOffset(12, 6), Size = UDim2.new(1, -24, 0, 22),
	Font = Enum.Font.GothamBold, TextSize = 14, TextColor3 = C.yellow,
	TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 61, Text = "",
}, activePanel)
local panelList = new("ScrollingFrame", {
	BackgroundTransparency = 1, BorderSizePixel = 0, Position = UDim2.fromOffset(8, 32),
	Size = UDim2.new(1, -16, 1, -40), ScrollBarThickness = 3, ScrollBarImageColor3 = C.orange,
	CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, ZIndex = 61,
}, activePanel)
new("UIListLayout", { Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder }, panelList)

local PANEL_W, PANEL_ROW, PANEL_MAX_ROWS = 260, 22, 12
local function collectActive()
	local items = {}
	local function addSection(sec)
		local data = cfg[sec]
		if type(data) ~= "table" then return end
		for _, k in ipairs(sortedKeys(data)) do
			if data[k] == true then items[#items + 1] = { tab = tabName(sec), name = k } end
		end
	end
	for _, sec in ipairs(order) do
		if not MERGED[sec] then -- tab đã gộp được duyệt qua GROUPS của tab cha
			addSection(sec)
			for _, g in ipairs(GROUPS[sec] or {}) do
				if g ~= sec and g ~= "Customize" then addSection(g) end -- Customize chỉ là tuỳ chỉnh giao diện logo/menu
			end
		end
	end
	return items
end

local function placeActivePanel(w, h)
	local vp = gui.AbsoluteSize
	local ap, as = toggleButton.AbsolutePosition, toggleButton.AbsoluteSize
	local onLeftHalf = (ap.X + as.X / 2) < vp.X / 2
	local x = onLeftHalf and (ap.X + as.X + 10) or (ap.X - w - 10)
	local y = ap.Y + as.Y / 2 - h / 2
	x = math.clamp(x, 8, math.max(8, vp.X - w - 8))
	y = math.clamp(y, 8, math.max(8, vp.Y - h - 8))
	activePanel.Position = UDim2.fromOffset(x, y)
end

hideActivePanel = function()
	panelToken = panelToken + 1
	activePanel.Visible = false
end

showActivePanel = function()
	for _, c in ipairs(panelList:GetChildren()) do
		if c:IsA("TextLabel") then c:Destroy() end
	end
	local items = collectActive()
	panelTitle.Text = (isVI() and "🎃 Đang bật (" or "🎃 Active (") .. #items .. ")"
	if #items == 0 then
		items = { { tab = "", name = isVI() and "Chưa có chức năng nào bật" or "No feature is on" } }
	end
	for i, it in ipairs(items) do
		new("TextLabel", {
			LayoutOrder = i, BackgroundTransparency = 1, Size = UDim2.new(1, -6, 0, PANEL_ROW - 2),
			Font = Enum.Font.Gotham, TextSize = 12, TextColor3 = C.text, ZIndex = 62,
			TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
			RichText = false,
			Text = it.tab ~= "" and ("● [" .. it.tab .. "] " .. it.name) or it.name,
		}, panelList)
	end
	local h = 40 + math.min(#items, PANEL_MAX_ROWS) * PANEL_ROW
	activePanel.Size = UDim2.fromOffset(PANEL_W, h)
	placeActivePanel(PANEL_W, h)
	activePanel.Visible = true

	panelToken = panelToken + 1
	local myToken = panelToken
	task.delay(8, function() -- tự ẩn sau 8 giây
		if panelToken == myToken then hideActivePanel() end
	end)
end


-- ===== Tùy chỉnh vị trí menu / logo =====
local MENU_ANCHOR = {
	["Center"] = { 0.5, 0.5 }, ["Top Left"] = { 0, 0 }, ["Top"] = { 0.5, 0 }, ["Top Right"] = { 1, 0 },
	["Bottom Left"] = { 0, 1 }, ["Bottom"] = { 0.5, 1 }, ["Bottom Right"] = { 1, 1 },
}
local function num(key, default, lo, hi)
	local n = tonumber(cfg.Customize[key]) or default
	return math.clamp(n, lo, hi)
end

local function applyMenuPosition()
	local a = MENU_ANCHOR[cfg.Customize["Menu Position"]] or MENU_ANCHOR.Center
	local sc = menuScale.Scale
	local halfW, halfH = 350 * sc, (main.Size.Y.Offset / 2) * sc
	local ox = a[1] == 0 and (halfW + 8) or (a[1] == 1 and -(halfW + 8)) or 0
	local oy = a[2] == 0 and (halfH + 8) or (a[2] == 1 and -(halfH + 8)) or 0
	local pos = UDim2.new(a[1], ox + num("Menu Offset X", 0, -2000, 2000), a[2], oy + num("Menu Offset Y", 0, -2000, 2000))
	if collapsed then expandedPos = pos else main.Position = pos end -- đang thu nhỏ: giữ thanh ở trên cùng, áp vị trí mới khi mở lại
end

local function applyLogoSize()
	local s = num("Logo Size", 44, 28, 90)
	toggleButton.Size = UDim2.fromOffset(s, s)
end

local function applyLogoPosition()
	local s = num("Logo Size", 44, 28, 90)
	local m = s / 2 + 12
	local p = cfg.Customize["Logo Position"]
	if p == "Right" then toggleButton.Position = UDim2.new(1, -m, 0.5, 0)
	elseif p == "Top" then toggleButton.Position = UDim2.new(0.5, 0, 0, m)
	elseif p == "Bottom" then toggleButton.Position = UDim2.new(0.5, 0, 1, -m)
	else toggleButton.Position = UDim2.new(0, m, 0.5, 0) end
end

Hooks["Menu Position"] = applyMenuPosition
Hooks["Menu Offset X"] = applyMenuPosition
Hooks["Menu Offset Y"] = applyMenuPosition
Hooks["Menu Scale"] = function()
	userScale = num("Menu Scale", 100, 50, 130) / 100
	fitMenuToScreen()
	applyMenuPosition()
end
Hooks["Logo Position"] = applyLogoPosition
Hooks["Logo Size"] = function() applyLogoSize(); applyLogoPosition() end

-- ===== Xóa thông báo (Setting > Remove Notifications) =====
-- Ẩn các ScreenGui thông báo của game (tên có chữ "notif"); tắt công tắc hoặc xóa menu sẽ khôi phục lại.
local notifHidden, notifConn = {}, nil
local function isNotifGui(o)
	return o ~= gui and o:IsA("ScreenGui") and o.Name:lower():find("notif", 1, true) ~= nil
end
local function hideNotif(o)
	if o.Enabled then notifHidden[o] = true; o.Enabled = false end
end
local function applyNotifications()
	if cfg.Setting["Remove Notifications"] then
		for _, o in ipairs(playerGui:GetChildren()) do
			if isNotifGui(o) then hideNotif(o) end
		end
		if not notifConn then
			notifConn = playerGui.ChildAdded:Connect(function(o)
				task.defer(function()
					if cfg.Setting["Remove Notifications"] and isNotifGui(o) then hideNotif(o) end
				end)
			end)
		end
	else
		if notifConn then notifConn:Disconnect(); notifConn = nil end
		for o in pairs(notifHidden) do
			if o.Parent then o.Enabled = true end
		end
		table.clear(notifHidden)
	end
end
Hooks["Remove Notifications"] = applyNotifications
restoreNotifications = function()
	if notifConn then notifConn:Disconnect(); notifConn = nil end
	for o in pairs(notifHidden) do
		if o.Parent then o.Enabled = true end
	end
	table.clear(notifHidden)
end

-- Áp dụng giá trị đã lưu khi mở menu
userScale = num("Menu Scale", 100, 50, 130) / 100
fitMenuToScreen()
applyMenuPosition()
applyLogoSize()
applyLogoPosition()
applyNotifications()

-- ===== Auto Load Script: lưu cấu hình + tự chạy lại script sau khi teleport / đổi server =====
-- Cần executor hỗ trợ queue_on_teleport, writefile, readfile. Đặt file script vào thư mục workspace
-- (tên khớp "Script File") hoặc nhập link raw vào "Script URL".
do
	local HttpService = game:GetService("HttpService")
	local CONFIG_FILE = "Halloween_Hub_Config.json"
	local queueFn = (type(queue_on_teleport) == "function" and queue_on_teleport)
		or (type(syn) == "table" and syn.queue_on_teleport) or (type(fluxus) == "table" and fluxus.queue_on_teleport)

	local lastSaved
	local function saveConfig()
		if type(writefile) ~= "function" then return end
		local ok, enc = pcall(function() return HttpService:JSONEncode(cfg) end)
		if ok and enc ~= lastSaved then
			if pcall(writefile, CONFIG_FILE, enc) then lastSaved = enc end
		end
	end

	local function buildLoader()
		local st = cfg.Setting
		local url = tostring(st["Script URL"] or "")
		local file = tostring(st["Script File"] or "")
		return ([[
repeat task.wait() until game:IsLoaded()
task.wait(2)
local HS = game:GetService("HttpService")
local on = false
pcall(function()
	if isfile(%q) then on = HS:JSONDecode(readfile(%q)).Setting["Auto Load Script"] == true end
end)
if not on then return end
local src
local url, file = %q, %q
if url ~= "" then
	local ok, r = pcall(function() return game:HttpGet(url) end)
	if ok then src = r end
end
if not src and file ~= "" and isfile and isfile(file) then src = readfile(file) end
if src then
	local f = loadstring(src)
	if f then f() end
end
]]):format(CONFIG_FILE, CONFIG_FILE, url, file)
	end

	local queued = false
	local function queueReload()
		if not queueFn or queued or not cfg.Setting["Auto Load Script"] then return end
		if (tostring(cfg.Setting["Script URL"] or "") == "") and (tostring(cfg.Setting["Script File"] or "") == "") then return end
		saveConfig()
		if pcall(queueFn, buildLoader()) then queued = true end
	end

	Hooks["Auto Load Script"] = function() saveConfig(); queueReload() end
	Hooks["Script URL"] = function() queued = false; saveConfig(); queueReload() end
	Hooks["Script File"] = Hooks["Script URL"]

	track(player.OnTeleport:Connect(function()
		saveConfig()
		queued = false
		queueReload()
	end))

	task.spawn(function() -- lưu cấu hình định kỳ để giữ lại các công tắc đã bật
		while gui.Parent do
			saveConfig()
			task.wait(3)
		end
	end)
	queueReload()
end

-- ===== Farm: cày quái, nhận nhiệm vụ, bay lại gần chỗ quái và bắt đầu đánh =====
-- Dùng vũ khí và kỹ năng đã chọn ở Setting Farm / Skills. Chưa thử trong game: tên quái, tên nhiệm vụ và remote theo trí nhớ.
do
	local VIM = game:GetService("VirtualInputManager")
	local VU = game:GetService("VirtualUser")
	local RT = ENV.HalloweenRT
	local CollectionService = game:GetService("CollectionService")
	local function commF() return getRemote("CommF_") or getRemote("CommonF") end

	-- Nhiệm vụ Sea 1: { cấp tối thiểu, tên nhiệm vụ, số thứ tự, tên quái }
	local SEA1 = {
		{ 1, "BanditQuest1", 1, "Bandit" }, { 10, "JungleQuest", 1, "Monkey" }, { 15, "JungleQuest", 2, "Gorilla" },
		{ 30, "BuggyQuest1", 1, "Pirate" }, { 40, "BuggyQuest1", 2, "Brute" }, { 60, "DesertQuest", 1, "Desert Bandit" },
		{ 75, "DesertQuest", 2, "Desert Officer" }, { 90, "SnowQuest", 1, "Snow Bandit" }, { 100, "SnowQuest", 2, "Snowman" },
		{ 120, "MarineQuest2", 1, "Chief Petty Officer" }, { 150, "SkyQuest", 1, "Sky Bandit" }, { 175, "SkyQuest", 2, "Dark Master" },
		{ 190, "PrisonerQuest", 1, "Prisoner" }, { 210, "PrisonerQuest", 2, "Dangerous Prisoner" },
		{ 250, "ColosseumQuest", 1, "Toga Warrior" }, { 275, "ColosseumQuest", 2, "Gladiator" },
		{ 300, "MagmaQuest", 1, "Military Soldier" }, { 325, "MagmaQuest", 2, "Military Spy" },
		{ 375, "FishmanQuest", 1, "Fishman Warrior" }, { 400, "FishmanQuest", 2, "Fishman Commando" },
		{ 450, "SkyExp1Quest", 1, "God's Guard" }, { 475, "SkyExp1Quest", 2, "Shanda" },
		{ 525, "SkyExp2Quest", 1, "Royal Squad" }, { 550, "SkyExp2Quest", 2, "Royal Soldier" },
		{ 625, "FountainQuest", 1, "Galley Pirate" }, { 650, "FountainQuest", 2, "Galley Captain" },
	}
	local SEA2 = {
		{ 700, "Area1Quest", 1, "Raider" }, { 725, "Area1Quest", 2, "Mercenary" }, { 775, "Area2Quest", 1, "Swan Pirate" },
		{ 800, "Area2Quest", 2, "Factory Staff" }, { 875, "MarineQuest3", 1, "Marine Lieutenant" }, { 900, "MarineQuest3", 2, "Marine Captain" },
		{ 950, "ZombieQuest", 1, "Zombie" }, { 975, "ZombieQuest", 2, "Vampire" }, { 1000, "SnowMountainQuest", 1, "Snow Trooper" },
		{ 1050, "SnowMountainQuest", 2, "Winter Warrior" }, { 1100, "IceSideQuest", 1, "Lab Subordinate" }, { 1125, "IceSideQuest", 2, "Horned Warrior" },
		{ 1175, "FireSideQuest", 1, "Magma Ninja" }, { 1200, "FireSideQuest", 2, "Lava Pirate" }, { 1250, "ShipQuest1", 1, "Ship Deckhand" },
		{ 1275, "ShipQuest1", 2, "Ship Engineer" }, { 1300, "ShipQuest2", 1, "Ship Steward" }, { 1325, "ShipQuest2", 2, "Ship Officer" },
		{ 1350, "FrostQuest", 1, "Arctic Warrior" }, { 1375, "FrostQuest", 2, "Snow Lurker" }, { 1425, "ForgottenQuest", 1, "Sea Soldier" },
		{ 1450, "ForgottenQuest", 2, "Water Fighter" },
	}
	local SEA3 = {
		{ 1500, "PiratePortQuest", 1, "Pirate Millionaire" }, { 1525, "PiratePortQuest", 2, "Pistol Billionaire" },
		{ 1575, "AmazonQuest", 1, "Dragon Crew Warrior" }, { 1600, "AmazonQuest", 2, "Dragon Crew Archer" },
		{ 1625, "AmazonQuest2", 1, "Female Islander" }, { 1650, "AmazonQuest2", 2, "Giant Islander" },
		{ 1700, "MarineTreeIsland", 1, "Marine Commodore" }, { 1725, "MarineTreeIsland", 2, "Marine Rear Admiral" },
		{ 1775, "DeepForestIsland3", 1, "Fishman Raider" }, { 1800, "DeepForestIsland3", 2, "Fishman Captain" },
		{ 1825, "DeepForestIsland", 1, "Forest Pirate" }, { 1850, "DeepForestIsland", 2, "Mythological Pirate" },
		{ 1900, "DeepForestIsland2", 1, "Jungle Pirate" }, { 1925, "DeepForestIsland2", 2, "Musketeer Pirate" },
		{ 1975, "HauntedQuest1", 1, "Reborn Skeleton" }, { 2000, "HauntedQuest1", 2, "Living Zombie" },
		{ 2025, "HauntedQuest2", 1, "Demonic Soul" }, { 2050, "HauntedQuest2", 2, "Posessed Mummy" },
		{ 2075, "NutsIslandQuest", 1, "Peanut Scout" }, { 2100, "NutsIslandQuest", 2, "Peanut President" },
		{ 2125, "IceCreamIslandQuest", 1, "Ice Cream Chef" }, { 2150, "IceCreamIslandQuest", 2, "Ice Cream Commander" },
		{ 2200, "CakeQuest1", 1, "Cookie Crafter" }, { 2225, "CakeQuest1", 2, "Cake Guard" },
		{ 2250, "CakeQuest2", 1, "Baking Staff" }, { 2275, "CakeQuest2", 2, "Head Baker" },
		{ 2300, "ChocQuest1", 1, "Cocoa Warrior" }, { 2325, "ChocQuest1", 2, "Chocolate Bar Battler" },
		{ 2350, "ChocQuest2", 1, "Sweet Thief" }, { 2375, "ChocQuest2", 2, "Candy Rebel" },
		{ 2400, "CandyQuest1", 1, "Candy Pirate" }, { 2425, "CandyQuest1", 2, "Snow Demon" },
		{ 2450, "TikiQuest1", 1, "Isle Outlaw" }, { 2475, "TikiQuest1", 2, "Island Boy" },
		{ 2500, "TikiQuest2", 1, "Sun-kissed Warrior" }, { 2525, "TikiQuest2", 2, "Isle Champion" },
		{ 2550, "TikiQuest3", 1, "Serpent Hunter" }, { 2575, "TikiQuest3", 2, "Skull Slayer" },
	}
	local function playerLevel()
		local d = player:FindFirstChild("Data")
		local l = d and d:FindFirstChild("Level")
		return l and tonumber(l.Value) or 1
	end
	local function questTable()
		local pid = game.PlaceId
		return (pid == 2753915549 and SEA1) or (pid == 4442272183 and SEA2) or (pid == 7449423635 and SEA3) or nil
	end
	-- Nhiệm vụ phù hợp cấp hiện tại; prefixes (nếu có) giới hạn theo nhóm nhiệm vụ
	local function questFor(level, prefixes)
		local tbl = questTable()
		if not tbl then return nil end
		local pick, first
		for _, q in ipairs(tbl) do
			local okPrefix = not prefixes
			if prefixes then
				for _, pf in ipairs(prefixes) do if q[2]:sub(1, #pf) == pf then okPrefix = true end end
			end
			if okPrefix then
				first = first or q
				if level >= q[1] then pick = q end
			end
		end
		return pick or first
	end
	local function questActive()
		local main = playerGui:FindFirstChild("Main")
		local q = main and main:FindFirstChild("Quest")
		return q and q.Visible
	end

	local BONE_MOBS = { "Reborn Skeleton", "Living Zombie", "Demonic Soul", "Posessed Mummy" }
	-- Katakuri (Cake Prince) xuất hiện sau khi cày quái đảo Cake / Chocolate; Tyrant of the Skies ở đảo Hydra (Amazon).
	-- Ghi theo trí nhớ, chưa thử trong game.
	local CAKE_MOBS = { "Cookie Crafter", "Cake Guard", "Baking Staff", "Head Baker", "Cocoa Warrior", "Chocolate Bar Battler", "Sweet Thief", "Candy Rebel" }
	local TYRANT_MOBS = { "Dragon Crew Warrior", "Dragon Crew Archer" }
	local function enemyPresent(prefix)
		local en = workspace:FindFirstChild("Enemies")
		if not en then return nil end
		for _, mb in ipairs(en:GetChildren()) do
			local h = mb:FindFirstChildOfClass("Humanoid")
			if h and h.Health > 0 and mb:FindFirstChild("HumanoidRootPart") and mb.Name:sub(1, #prefix) == prefix then return mb.Name end
		end
	end
	-- Nguyên liệu -> quái rơi ra nó (gom đủ 3 sea; quái không có ở sea hiện tại sẽ tự bị bỏ qua). Ghi theo trí nhớ, sai thì sửa ở đây.
	local MATERIAL_MOBS = {
		["Magma Ore"] = { "Military Soldier", "Military Spy", "Lava Pirate", "Magma Ninja" },
		["Fish Tail"] = { "Fishman Warrior", "Fishman Commando", "Fishman Raider", "Fishman Captain" },
		["Scrap Metal"] = { "Pirate", "Brute", "Mercenary", "Swan Pirate", "Factory Staff" },
		["Leather"] = { "Brute", "Marine Captain", "Jungle Pirate", "Forest Pirate" },
		["Angel Wings"] = { "God's Guard", "Shanda", "Royal Squad", "Royal Soldier" },
		["Mystic Droplet"] = { "Sea Soldier", "Water Fighter" },
		["Radioactive Material"] = { "Factory Staff" },
		["Vampire Fangs"] = { "Vampire" },
		["Demonic Wisp"] = { "Demonic Soul" },
		["Conjured Cocoa"] = { "Cocoa Warrior", "Chocolate Bar Battler" },
		["Dragon Scale"] = { "Dragon Crew Warrior", "Dragon Crew Archer" },
		["Gunpowder"] = { "Pistol Billionaire" },
		["Mini Tusk"] = { "Mythological Pirate" },
	}

	-- Xác định đang farm kiểu nào. Trả về { mobs, quest, weapon, noAttack, aura } hoặc nil
	-- Chạy đúng 1 kiểu: "Start Farm" (Level / Bones / Aura) được ưu tiên, sau đó tới "Start Farm Material", rồi "Start Farm Mastery".
	local function baseMode()
		if RT.flyBusy then return nil end -- Raid / nhặt Trái đang tự bay: engine farm đứng yên, không kéo nhân vật về điểm cũ
		local bm = RT.bossMode and RT.bossMode()
		if bm then bm.boss = true return bm end -- boss đang có mặt: ưu tiên đánh boss (đánh dấu để vẫn nhận nhiệm vụ theo level)
		if RT.bossSummoning then return nil end -- đang đi triệu hồi boss: dừng farm thường
		local rm = RT.raidMode and RT.raidMode()
		if rm then return rm end -- đang trong Raid
		local f = cfg.Farm or {}
		local lv = playerLevel()
		if f["Start Farm"] then
			local method = f["Select Method Farm"]
			local useQuest = f["Auto Quest (Katakuri/Bone/Tyrant)"] ~= false
			if method == "Farm Bones" then
				local q = questFor(lv, { "HauntedQuest" })
				return { quest = useQuest and q or nil, mobs = q and { q[4] } or BONE_MOBS }
			elseif method == "Farm Katakuri" then
				local boss = enemyPresent("Cake Prince")
				if boss then return { mobs = { boss } } end -- Katakuri đã xuất hiện: đánh luôn
				if f["Ignore Summon and Attack Katakuri"] then return nil end -- chỉ đánh khi có, không cày để gọi
				local q = questFor(lv, { "CakeQuest", "ChocQuest" })
				return { quest = useQuest and q or nil, mobs = q and { q[4] } or CAKE_MOBS }
			elseif method == "Farm Tyrant of the Skies" then
				local boss = enemyPresent("Tyrant of the Skies")
				if boss then return { mobs = { boss } } end
				if f["Ignore Summon and Attack Tyrant of the sky"] then return nil end
				-- chưa có Tyrant: cày quái đảo Hydra chờ (việc gọi Tyrant ra chưa được làm)
				local q = questFor(lv, { "AmazonQuest" })
				return { quest = useQuest and q or nil, mobs = q and { q[4] } or TYRANT_MOBS }
			elseif method == "Aura Farm" then
				return { aura = true }
			end
			local q = questFor(lv) -- Level Farm
			return { quest = q, mobs = q and { q[4] } or nil }
		elseif f["Start Farm Material"] then
			return { mobs = MATERIAL_MOBS[f["Select Material"]] or MATERIAL_MOBS["Magma Ore"], material = true }
		elseif f["Start Farm Mastery"] then
			-- Thông thạo: cầm trái hoặc súng theo lựa chọn, tự hồi máu khi dưới % đã đặt
			return { weapon = f["Select Mastery Weapon"] == "Gun" and "Gun" or "Blox Fruit", healthPct = tonumber(f["Mastery Health %"]) }
		elseif f["Auto Farm Ken"] then
			return { noAttack = true } -- đứng sát quái để luyện Ken, không đánh
		end
	end

	local function activeMode()
		local mode = baseMode()
		-- chỉ farm Mastery mới tự lấy quái nhiệm vụ theo cấp; Aura không bay qua đảo nhiệm vụ
		if mode and mode.weapon and not mode.quest and not mode.mobs and (cfg.Farm or {})["Auto Accept Quest Level"] then
			local q = questFor(playerLevel())
			if q then mode.quest, mode.mobs = q, { q[4] } end
		end
		return mode
	end

	local function validMob(mb)
		local h = mb and mb.Parent and mb:FindFirstChildOfClass("Humanoid")
		return h and h.Health > 0 and mb:FindFirstChild("HumanoidRootPart")
	end
	local function nameMatches(name, list)
		if not list then return true end
		for _, n in ipairs(list) do if name:sub(1, #n) == n then return true end end
		return false
	end
	local badMob = {} -- quái đánh mãi không mất máu (kẹt / bất tử): bỏ qua 30 giây
	local function pickMob(hrp, names)
		local en = workspace:FindFirstChild("Enemies")
		if not en then return end
		local best, bd
		for _, mb in ipairs(en:GetChildren()) do
			if validMob(mb) and nameMatches(mb.Name, names) and not (badMob[mb] and badMob[mb] > os.clock()) then
				local d = (mb.HumanoidRootPart.Position - hrp.Position).Magnitude
				if not bd or d < bd then best, bd = mb, d end
			end
		end
		return best
	end
	-- Chưa có quái trong tầm tải map: tìm điểm hồi sinh của quái đó để bay lại gần
	local function findSpawn(hrp, names)
		local wo = workspace:FindFirstChild("_WorldOrigin")
		local sp = wo and wo:FindFirstChild("EnemySpawns")
		if not sp then return end
		local best, bd
		local function nameHas(nm)
			if not names then return true end
			nm = nm:lower()
			for _, n in ipairs(names) do if nm:find(n:lower(), 1, true) then return true end end
			return false
		end
		for _, o in ipairs(sp:GetChildren()) do
			if o:IsA("BasePart") and nameHas(o.Name) then
				local d = (o.Position - hrp.Position).Magnitude
				if not bd or d < bd then best, bd = o, d end
			end
		end
		return best
	end

	local function pressKey(name, hold)
		local ok, kc = pcall(function() return Enum.KeyCode[name] end)
		if not ok or not kc then return end
		pcall(function()
			VIM:SendKeyEvent(true, kc, false, game)
			task.wait(math.max(0.05, tonumber(hold) or 0.05))
			VIM:SendKeyEvent(false, kc, false, game)
		end)
	end
	-- Thời gian giữ phím kỹ năng (giây): chỉ khi bật "Holding Skill" và không bật "Use skill fast dont hold"
	local function skillHold(name)
		local sk, sf = cfg.Skills or {}, cfg["Setting Farm"] or {}
		if sk["Holding Skill"] and not sf["Use skill fast dont hold"] then return tonumber(sk["Hold " .. name]) or 0 end
		return 0
	end
	local SKILL_KEY = { Melee = "Select Skills Melee", ["Blox Fruit"] = "Select Skills Blox Fruit", Sword = "Select Skills Sword", Gun = "Select Skills Gun" }
	local function selectedSkills()
		local sf = cfg["Setting Farm"] or {}
		local set = (cfg.Skills or {})[SKILL_KEY[RT.weaponOverride or sf["Select Weapon"]] or ""] or {}
		local out = {}
		for _, k in ipairs({ "Z", "X", "C", "V", "F" }) do
			if set[k] then out[#out + 1] = k end
		end
		if #out == 0 and RT.forceSkills then out = { "Z", "X", "C", "V" } end -- M1 không gây sát thương: tự dùng kỹ năng
		return out
	end

	-- ===== Nhận nhiệm vụ khi farm =====
	local lastQuest = 0
	local npcPos = {} -- [tên nhiệm vụ] = vị trí NPC đã nhận được
	local abandonedAt = {}
	local function questTitle()
		local ok, t = pcall(function()
			return playerGui.Main.Quest.Container.QuestTitle.Title.Text
		end)
		return ok and t or nil
	end
	local function flyToPos(hrp, pos, timeout)
		local RTq = ENV.HalloweenRT
		if (pos - hrp.Position).Magnitude > 1500 and RTq.portalTravel then pcall(RTq.portalTravel, pos) end
		if (cfg.Farm or {})["Farm Level Quest Fly"] == false then -- tắt bay: dịch thẳng tới NPC
			if hrp.Parent then hrp.CFrame = CFrame.new(pos); hrp.AssemblyLinearVelocity = Vector3.zero end
			return true
		end
		local t0 = os.clock()
		local speed = math.clamp(tonumber((cfg.Movement or {})["FastTween Speed"]) or 300, 100, 500)
		while hrp.Parent and os.clock() - t0 < timeout do
			local delta = pos - hrp.Position
			if delta.Magnitude <= 4 then return true end
			local dt = RunService.Heartbeat:Wait()
			hrp.CFrame = CFrame.new(hrp.Position + delta.Unit * math.min(delta.Magnitude, speed * dt))
			hrp.AssemblyLinearVelocity = Vector3.zero
		end
		return false
	end
	-- Các NPC gần chỗ quái nhất (tối đa 4, quét cả workspace.NPCs và ReplicatedStorage.NPCs), thử lần lượt tới khi nhận được nhiệm vụ
	local function findNpcCandidates(hrp, q)
		local out = {}
		local ref = hrp.Position
		local sp = findSpawn(hrp, { q[4] })
		if sp then ref = sp.Position end
		for _, folder in ipairs({ workspace:FindFirstChild("NPCs"), ReplicatedStorage:FindFirstChild("NPCs") }) do
			if folder then
				for _, n in ipairs(folder:GetChildren()) do
					local ok, pos = pcall(function() return n:GetPivot().Position end)
					if ok and pos then out[#out + 1] = { pos = pos, d = (pos - ref).Magnitude } end
				end
			end
		end
		table.sort(out, function(x, y) return x.d < y.d end)
		while #out > 4 do table.remove(out) end
		return out
	end
	local questFailUntil = {}
	local function handleQuest(mode, hrp)
		local q = mode.quest
		local bossQuest = false
		if not q and mode.boss then q = questFor(playerLevel()); bossQuest = true end -- đang farm boss: nhận nhiệm vụ theo level nếu bật "Auto Accept Boss Quest"
		if not q then return end
		if bossQuest then
			if not (cfg.Quest or {})["Auto Accept Boss Quest"] then return end
		elseif not (cfg.Farm or {})["Auto Accept Quest Level"] then
			return
		end
		if mode.boss and questActive() then return end -- farm boss: đã có nhiệm vụ thì giữ nguyên, không bỏ / đổi giữa trận
		if os.clock() - lastQuest < 3 then return end
		local r = commF()
		if not r then return end
		local key = q[2] .. q[3]
		if questActive() then
			local t = questTitle()
			-- đang giữ nhiệm vụ khác (vừa lên cấp): bỏ rồi nhận nhiệm vụ mới (chỉ thử 1 lần / 60 giây)
			if t and not t:lower():find(q[4]:lower(), 1, true) and os.clock() - (abandonedAt[key] or -999) > 60 then
				abandonedAt[key] = os.clock()
				pcall(function() r:InvokeServer("AbandonQuest") end)
				task.wait(0.5)
			else
				return
			end
		end
		if os.clock() < (questFailUntil[key] or 0) then return end -- vừa thất bại: farm tiếp, không bay đi bay lại
		lastQuest = os.clock()
		-- đã biết NPC giao nhiệm vụ này: bay tới sát NPC rồi mới nhận (server thường yêu cầu đứng gần)
		local known = npcPos[q[2]]
		if known and (known - hrp.Position).Magnitude > 40 then
			flyToPos(hrp, known + Vector3.new(0, 3, 0), 40)
		end
		pcall(function() r:InvokeServer("StartQuest", q[2], q[3]) end)
		task.wait(1.2)
		if questActive() then return end
		-- chưa nhận được: thử lần lượt các NPC gần chỗ quái
		for _, c in ipairs(findNpcCandidates(hrp, q)) do
			if not hrp.Parent then return end
			if flyToPos(hrp, c.pos + Vector3.new(0, 3, 0), 40) then
				pcall(function() r:InvokeServer("StartQuest", q[2], q[3]) end)
				task.wait(1.2)
				if questActive() then npcPos[q[2]] = c.pos; return end
			end
		end
		questFailUntil[key] = os.clock() + 45
		if ENV.HalloweenNotify then
			ENV.HalloweenNotify("Farm", "Không nhận được nhiệm vụ " .. q[2] .. " " .. q[3] .. ", farm tiếp không nhiệm vụ.", 5)
		end
	end

	-- ===== Máu: xuống dưới mức % đã đặt thì bay lên cao tránh đòn, hồi đủ máu mới đánh tiếp =====
	local healing, healPos, healSince, healCool = false, nil, 0, 0
	local HEAL_MAX = 15 -- giây: hồi máu quá lâu thì thôi, quay lại farm (tránh đứng im trên cao mãi)
	local function healthPct()
		local ch = aliveCharacter()
		local hum = ch and ch:FindFirstChildOfClass("Humanoid")
		if not hum or hum.MaxHealth <= 0 then return 100 end
		return hum.Health / hum.MaxHealth * 100
	end
	-- Trả về true nếu đang né / hồi máu (bên gọi phải dừng đánh)
	local function healStep(hrp, lowPct)
		local pct = healthPct()
		if not healing then
			if pct >= lowPct or (os.clock() < healCool and pct > 15) then return false end
			healing, healSince = true, os.clock()
			healPos = hrp.Position + Vector3.new(0, tonumber((cfg.Movement or {})["Protect Height"]) or 200, 0)
		elseif pct >= math.min(math.max(lowPct + 30, 85), 99) then
			healing, healPos = false, nil
			return false
		elseif os.clock() - healSince > HEAL_MAX then
			healing, healPos = false, nil
			healCool = os.clock() + 20 -- 20 giây sau mới hồi máu lại (trừ khi máu còn dưới 15%)
			return false
		end
		hrp.CFrame = CFrame.new(healPos)
		hrp.AssemblyLinearVelocity = Vector3.zero
		return true
	end

	local current -- quái đang đánh
	local attackAllowed = true

	-- Đang giao chiến? (bám quái đang farm, hoặc đang đuổi người chơi ở tab PvP)
	local function engaged()
		if attackAllowed and current and validMob(current) then return true end
		return RT.pvpEngaged == true
	end

	-- Tốc độ đánh: "Attack Speed" chọn nhanh theo mức; Custom thì lấy theo ô "Fast Attack Delay"
	local ATTACK_PRESET = { Slow = 0.15, Normal = 0.08, Fast = 0.03, Max = 0.01 }
	local function attackDelay(sf)
		if sf["Fast Attack"] == false then return 0.08 end
		local p = ATTACK_PRESET[sf["Attack Speed"]]
		if p then return p end
		return math.clamp(tonumber(sf["Fast Attack Delay"]) or 0.03, 0.025, 0.3)
	end

	-- Đánh thường (M1): bấm liên tục. Phải đang cầm vũ khí và đang giao chiến. Không dùng kỹ năng.
	-- Fast Attack: nhịp đánh = Fast Attack Delay (mặc định 0.03s). Double Attack: mỗi nhịp đánh 2 lần.
	task.spawn(function()
		while gui.Parent do
			local sf = cfg["Setting Farm"] or {}
			local ch = aliveCharacter()
			local tool = ch and ch:FindFirstChildOfClass("Tool")
			if sf["Auto Click"] and tool and engaged() and not (tool.ToolTip == "Blox Fruit" and sf["Attack M1 Fruits"] == false) then
				local hitCount = sf["Double Attack"] and 2 or 1
				for hit = 1, hitCount do
					-- Kiểm tra lại công cụ trước mỗi nhịp để tránh kích hoạt công cụ đã bị đổi.
					if tool.Parent ~= ch then break end
					pcall(function() tool:Activate() end)
					if hit < hitCount then
						task.wait(math.clamp(tonumber(sf["Double Attack Gap"]) or 0.04, 0.03, 0.2))
					end
				end
				pcall(function() VU:CaptureController(); VU:Button1Down(Vector2.new(900, 500)); VU:Button1Up(Vector2.new(900, 500)) end)
				task.wait(attackDelay(sf))
			else
				task.wait(0.15)
			end
		end
	end)

	-- Kỹ năng: CHỈ dùng khi bật "Use Skills + M1" (mặc định tắt = chỉ đánh thường), hoặc "Use Skill when Kill Player" ở PvP
	task.spawn(function()
		local i = 0
		while gui.Parent do
			local sf = cfg["Setting Farm"] or {}
			local farmSkill = (sf["Use Skills + M1"] or RT.forceSkills) and attackAllowed and current and validMob(current)
			local pvpSkill = RT.pvpEngaged and (cfg.PvP or {})["Use Skill when Kill Player"]
			if farmSkill or pvpSkill then
				local keys = selectedSkills()
				if #keys > 0 then
					i = i % #keys + 1
					pressKey(keys[i], skillHold(keys[i]))
				end
				local sd = tonumber(sf["Skill Delay"]) or 0
				task.wait(sd > 0 and math.clamp(sd, 0.05, 3) or (sf["Fast Attack"] and 0.15 or 0.35))
			else
				task.wait(0.2)
			end
		end
	end)

	-- ===== Né đòn quái / boss =====
	-- Phát hiện: (1) mất máu đột ngột, (2) quái / boss trong tầm đang phát hoạt ảnh ra đòn.
	-- Khi né: lệch khỏi điểm đánh ~0.6 giây rồi tự quay lại. Quái thường và boss đều trong workspace.Enemies nên cùng được xử lý.
	local dodgeUntil, dodgeOff, lastDodge = 0, Vector3.zero, 0
	local function dodgeVec()
		if os.clock() < dodgeUntil then return dodgeOff end
		return Vector3.zero
	end
	local ATTACK_PRIO = { Action = true, Action2 = true, Action3 = true, Action4 = true }
	local function mobAttacking(mb)
		local h = mb:FindFirstChildOfClass("Humanoid")
		local an = (h and h:FindFirstChildOfClass("Animator")) or mb:FindFirstChildWhichIsA("Animator", true)
		if not an then return false end
		for _, t in ipairs(an:GetPlayingAnimationTracks()) do
			if not t.Looped and ATTACK_PRIO[t.Priority.Name] and t.TimePosition < 0.45 then return true end
		end
		return false
	end
	task.spawn(function()
		local lastHp
		while gui.Parent do
			local sf = cfg["Setting Farm"] or {}
			local ch = aliveCharacter()
			local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
			local hum = ch and ch:FindFirstChildOfClass("Humanoid")
			if sf["Auto Dodge Skill Mobs"] and hrp and hum and (RT.farmNeed or RT.pvpNeed) and not healing then
				local cd = sf["Dodge No CD"] and 0.25 or math.clamp(tonumber(sf["Dodge Cooldown"]) or 1.2, 0.25, 10)
				local threat = false
				local hp = hum.Health
				if lastHp and lastHp - hp > hum.MaxHealth * 0.04 then threat = true end
				lastHp = hp
				if not threat then
					local en = workspace:FindFirstChild("Enemies")
					local range = math.clamp(tonumber(sf["Dodge Range"]) or 60, 10, 300)
					if en then
						for _, mb in ipairs(en:GetChildren()) do
							local r = mb:FindFirstChild("HumanoidRootPart")
							local h = mb:FindFirstChildOfClass("Humanoid")
							if r and h and h.Health > 0 and (r.Position - hrp.Position).Magnitude <= range and mobAttacking(mb) then
								threat = true
								break
							end
						end
					end
				end
				if threat and os.clock() - lastDodge >= cd then
					lastDodge = os.clock()
					local ang, d = math.random() * math.pi * 2, math.clamp(tonumber(sf["Dodge Distance"]) or 25, 8, 80)
					dodgeOff = Vector3.new(math.cos(ang) * d, d * 0.6, math.sin(ang) * d)
					dodgeUntil = os.clock() + 0.6
				end
			else
				lastHp = nil
			end
			task.wait(0.1)
		end
	end)

	-- CFrame đứng thẳng: giữ hướng nhìn ngang về phía lookPos, không chúi đầu xuống dù đang bay trên cao
	local function uprightCF(hrp, pos, lookPos)
		local flat = Vector3.new(lookPos.X, pos.Y, lookPos.Z)
		if (flat - pos).Magnitude > 0.5 then return CFrame.lookAt(pos, flat) end
		local lv = hrp.CFrame.LookVector
		return CFrame.new(pos) * CFrame.Angles(0, math.atan2(-lv.X, -lv.Z), 0)
	end

	-- Bay tới (có giới hạn tốc độ) rồi đứng trên đầu điểm point, nhìn về phía look
	local function hoverStep(hrp, point, look, up, speed)
		local dt = RunService.Heartbeat:Wait()
		local goal = point + Vector3.new(0, up, 0) + dodgeVec()
		local delta = goal - hrp.Position
		local dist = delta.Magnitude
		local pos = dist <= 2 and goal or (hrp.Position + delta.Unit * math.min(dist, speed * dt))
		hrp.CFrame = uprightCF(hrp, pos, look or point)
		hrp.AssemblyLinearVelocity = Vector3.zero
		hrp.AssemblyAngularVelocity = Vector3.zero
	end
	local farmSpot, farmKey, noMobSince = nil, nil, nil -- điểm đứng đánh cố định
	local lastNoMobNotify = 0

	-- Vòng chính: nhận nhiệm vụ → tìm quái (hoặc bay tới chỗ quái hồi sinh) → gom quái → bay sát và bám quái
	local FS = { posKey = nil, lastHakiMob = nil, mob = nil, hp = nil, since = 0, stateChar = nil, near = false }
	local noColl = setmetatable({}, { __mode = "k" }) -- quái đã tắt va chạm (không đẩy / đè nhân vật)
	-- Gom quái (Bring Mob): kéo quái hợp lệ trong tầm về đúng 1 điểm. Ưu tiên quái gần điểm nhất, bỏ qua quái đã bị gom đủ số lượng.
	-- Tắt va chạm toàn bộ phần thân (1 lần / quái), đứng yên (WalkSpeed 0, không nhảy), giữ vận tốc = 0, xếp lệch nhẹ để không chồng đúng 1 chỗ.
	local function bringMobs(center, max, range, names)
		local en = workspace:FindFirstChild("Enemies")
		if not en or typeof(center) ~= "Vector3" then return end

		-- Giới hạn đầu vào để tránh kéo quá nhiều NPC / quét phạm vi quá lớn gây giật.
		max = math.clamp(math.floor(tonumber(max) or 6), 1, 20)
		range = math.clamp(tonumber(range) or 300, 25, 1200)

		local list = {}
		for _, mb in ipairs(en:GetChildren()) do
			if mb:IsA("Model") and validMob(mb) and nameMatches(mb.Name, names) then
				local r = mb:FindFirstChild("HumanoidRootPart")
				local h = mb:FindFirstChildOfClass("Humanoid")
				if r and h and h.Health > 0 then
					local d = (r.Position - center).Magnitude
					if d <= range then list[#list + 1] = { mb, d } end
				end
			end
		end
		table.sort(list, function(a, b) return a[2] < b[2] end)
		for i = 1, math.min(max, #list) do
			local mb = list[i][1]
			pcall(function()
				local r = mb.HumanoidRootPart
				local a = (i - 1) * 2.399 -- góc vàng: các con xếp quanh điểm, lệch tối đa ~2 stud
				local off = i > 1 and Vector3.new(math.cos(a), 0, math.sin(a)) * math.min(2, 0.4 * i) or Vector3.zero
				if (r.Position - (center + off)).Magnitude > 1 then r.CFrame = CFrame.new(center + off) end
				r.AssemblyLinearVelocity = Vector3.zero
				r.AssemblyAngularVelocity = Vector3.zero
				if not noColl[mb] then
					noColl[mb] = true
					for _, d in ipairs(mb:GetDescendants()) do
						if d:IsA("BasePart") then d.CanCollide = false end
					end
				end
				local h = mb:FindFirstChildOfClass("Humanoid")
				if h then h.WalkSpeed = 0; h.JumpPower = 0; h.PlatformStand = false end
			end)
		end
	end
	local function farmTick()
			local mode = activeMode()
			local ch = aliveCharacter()
			local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
			-- gỡ các trạng thái làm nhân vật không nhúc nhích được: ngồi, PlatformStand, bị neo (Teleport Y đã tắt)
			if mode and ch and hrp then
				local hum0 = ch:FindFirstChildOfClass("Humanoid")
				if hum0 and hum0.Sit then hum0.Sit = false end
				if hum0 and hum0.PlatformStand then hum0.PlatformStand = false end
				if hum0 then
					-- quái đè lên người làm nhân vật ngã / ragdoll (nằm nghiêng): tắt các trạng thái ngã và đứng dậy ngay
					if FS.stateChar ~= ch then
						FS.stateChar = ch
						for _, st in ipairs({ Enum.HumanoidStateType.FallingDown, Enum.HumanoidStateType.Ragdoll, Enum.HumanoidStateType.PlatformStanding }) do
							pcall(function() hum0:SetStateEnabled(st, false) end)
						end
					end
					local stt = hum0:GetState()
					if stt == Enum.HumanoidStateType.FallingDown or stt == Enum.HumanoidStateType.Ragdoll or stt == Enum.HumanoidStateType.PlatformStanding or stt == Enum.HumanoidStateType.Physics then
						pcall(function() hum0:ChangeState(Enum.HumanoidStateType.GettingUp) end)
					end
				end
				if hrp.Anchored and not (cfg.Movement or {})["Teleport Y"] then hrp.Anchored = false end
			end
			local resting = false
			if mode and hrp then
				local lowPct = math.clamp(tonumber(mode.healthPct) or tonumber((cfg["Setting Farm"] or {})["Health %"]) or 40, 5, 90)
				resting = healStep(hrp, lowPct) -- máu thấp: bay lên cao hồi máu
			end
			if not mode or not hrp then
				current, attackAllowed = nil, true
				RT.farmNeed, RT.weaponOverride = false, nil
				task.wait(0.3)
			elseif resting then
				RT.farmNeed = false -- đang né đòn: không cần cầm vũ khí
				task.wait(0.2)
			else
				local f, sf = cfg.Farm or {}, cfg["Setting Farm"] or {}
				attackAllowed = not mode.noAttack
				RT.weaponOverride = mode.weapon
				-- xuyên vật cản trong lúc farm / bay giữa các đảo
				if os.clock() - (RT.farmNoclipAt or 0) > 0.4 then
					RT.farmNoclipAt = os.clock()
					for _, d in ipairs(ch:GetDescendants()) do
						if d:IsA("BasePart") and d.CanCollide then d.CanCollide = false end
					end
				end
				-- nhận nhiệm vụ
				pcall(handleQuest, mode, hrp)
				-- không hoạt ảnh khi đánh
				if sf["Attack No Animation"] then
					local hum = ch:FindFirstChildOfClass("Humanoid")
					local an = hum and hum:FindFirstChildOfClass("Animator")
					if an then
						for _, t in ipairs(an:GetPlayingAnimationTracks()) do pcall(function() t:Stop() end) end
					end
				end
				if not validMob(current) or not nameMatches(current.Name, mode.mobs) then
					current = pickMob(hrp, mode.mobs)
				end
				local auraRange = math.clamp(tonumber(sf["Distance Farm Aura"]) or 300, 30, 1000)
				if mode.aura and current and (current.HumanoidRootPart.Position - hrp.Position).Magnitude > auraRange then current = nil end
				if current then
					RT.travelSince = nil; RT.noSpawnAt = nil
					local cr = current:FindFirstChild("HumanoidRootPart")
					local chum = current:FindFirstChildOfClass("Humanoid")
					-- vừa bám quái mới: bật Haki ngay
					if RT.hakiStep and FS.lastHakiMob ~= current then FS.lastHakiMob = current; task.spawn(pcall, RT.hakiStep, false) end
					if cr then RT.lastFarmPos = cr.Position; FS.posKey = table.concat(mode.mobs or {}, ",") end
					-- chống kẹt: đứng sát quái 12 giây mà quái không mất máu => bỏ qua quái này 30 giây, chọn con khác
					if FS.mob ~= current then
						FS.mob, FS.hp, FS.since = current, chum and chum.Health, os.clock()
					elseif chum and FS.hp and chum.Health < FS.hp - 0.5 then
						FS.hp, FS.since = chum.Health, os.clock()
						FS.near = false
					elseif attackAllowed and cr and (cr.Position - hrp.Position).Magnitude < 80 then
						-- quái không mất máu: 4 giây hạ thấp sát quái, 6 giây tự dùng kỹ năng, 14 giây bỏ qua quái này
						local idle = os.clock() - FS.since
						if idle > 14 then
							badMob[current] = os.clock() + 30
							FS.mob, current, FS.near, RT.forceSkills = nil, nil, false, false
						elseif idle > 6 then RT.forceSkills = true
						elseif idle > 4 then FS.near = true end
					end
				end
				if not current then RT.forceSkills, FS.near = false, false end
				RT.farmNeed = attackAllowed and current ~= nil -- chỉ cầm vũ khí khi có quái để đánh (Ken / nhặt đồ thì không cầm)
				local speed = math.clamp(tonumber((cfg.Movement or {})["FastTween Speed"]) or 300, 100, 500)
				local up = tonumber(sf["Distance Y"]) or 15
				if FS.near then up = math.min(up, 8) end -- đánh không trúng: hạ thấp sát quái hơn
				-- Farm 1 chỗ: đứng yên 1 điểm, gom quái về đó đánh (cần Bring Mob). Ken / tắt công tắc thì giữ kiểu đuổi theo quái.
				local oneSpot = mode.aura or (f["Farm At One Spot"] ~= false and f["Bring Mob"] and not mode.noAttack)
				local key = table.concat(mode.mobs or {}, ",")
				if key ~= farmKey then farmKey, farmSpot = key, nil end
				if RT.resetSpot then RT.resetSpot, farmSpot = false, nil end -- Raid: sang đảo khác thì chọn lại điểm đứng -- đổi nhiệm vụ / loại quái: chọn điểm mới
				if not oneSpot then farmSpot = nil end
				if mode.aura and not farmSpot then farmSpot = hrp.Position - Vector3.new(0, up, 0) end -- Aura: đứng nguyên chỗ đang đứng
				if not current then
					if farmSpot and (mode.aura or os.clock() - (noMobSince or os.clock()) < 6) then
						-- hết quái: đứng chờ quái hồi sinh ngay tại điểm
						noMobSince = noMobSince or os.clock()
						hoverStep(hrp, farmSpot, nil, up, speed)
					else
						farmSpot, noMobSince = nil, nil
						-- chưa có quái: bay lại gần điểm hồi sinh để map tải quái ra
						local sp = findSpawn(hrp, mode.mobs)
						if sp then
							local dt = RunService.Heartbeat:Wait()
							local goal = sp.Position + Vector3.new(0, up + 5, 0)
							local delta = goal - hrp.Position
							RT.travelSince = RT.travelSince or os.clock()
							RT.noSpawnAt = nil
							if delta.Magnitude > 1500 and RT.portalTravel and RT.portalTravel(goal) then
								RT.travelSince = nil -- vừa dùng cổng / Home Teleport: tính lại quãng đường từ chỗ mới
							elseif os.clock() - RT.travelSince > 25 and delta.Magnitude > 3 then
								-- bay quá lâu vẫn chưa tới (kẹt / quá xa): dịch thẳng tới đảo có quái
								RT.travelSince = nil
								hrp.CFrame = CFrame.new(goal)
								hrp.AssemblyLinearVelocity = Vector3.zero
							elseif delta.Magnitude > 3 then
								hrp.CFrame = CFrame.new(hrp.Position + delta.Unit * math.min(delta.Magnitude, speed * dt))
								hrp.AssemblyLinearVelocity = Vector3.zero
							end
						else
							-- không thấy chỗ hồi sinh của quái đã chọn (thường do sai sea): báo 1 lần mỗi 30 giây
							RT.noSpawnAt = RT.noSpawnAt or os.clock()
							if os.clock() - lastNoMobNotify > 30 then
								lastNoMobNotify = os.clock()
								if ENV.HalloweenNotify then ENV.HalloweenNotify("Farm", "Không thấy chỗ hồi sinh của '" .. tostring(mode.mobs and mode.mobs[1]) .. "' (Lv " .. tostring(playerLevel()) .. ") ở sea này.", 5) end
							end
							local fb = RT.lastFarmPos
							if fb and FS.posKey == table.concat(mode.mobs or {}, ",") then
								hoverStep(hrp, fb, nil, up, speed) -- quay lại / giữ chỗ vừa đánh quái, chờ quái hồi sinh
							else
								task.wait(0.5)
							end
						end
					end
				elseif oneSpot then
					noMobSince = nil
					local cpos = current.HumanoidRootPart.Position
					if not mode.aura and (not farmSpot or (cpos - farmSpot).Magnitude > 350) then farmSpot = cpos end -- quái ở xa điểm cũ: dời điểm tới chỗ quái
					-- gom quái nhiệm vụ về đúng điểm đứng
					bringMobs(farmSpot, tonumber(f["Bring Mob Count"]) or 6, mode.aura and auraRange or 350, mode.mobs)
					hoverStep(hrp, farmSpot, farmSpot, up, speed)
				else
					noMobSince = nil
					-- gom quái cùng loại về chỗ con đang đánh
					if f["Bring Mob"] and current:FindFirstChild("HumanoidRootPart") then
						bringMobs(current.HumanoidRootPart.Position, (tonumber(f["Bring Mob Count"]) or 6) - 1, 300, { current.Name })
					end
					-- bay lại gần và bám trên đầu quái (Ken: đứng sát bên cạnh)
					local mhrp = current:FindFirstChild("HumanoidRootPart")
					if mhrp then
						local dt = RunService.Heartbeat:Wait()
						local off = mode.noAttack and Vector3.new(0, 0, 6) or Vector3.new(0, up, 0)
						local goal = mhrp.Position + off + dodgeVec()
						local delta = goal - hrp.Position
						local dist = delta.Magnitude
						local pos = dist <= 2 and goal or (hrp.Position + delta.Unit * math.min(dist, speed * dt))
						hrp.CFrame = uprightCF(hrp, pos, mhrp.Position)
						hrp.AssemblyLinearVelocity = Vector3.zero
						hrp.AssemblyAngularVelocity = Vector3.zero
					end
				end
			end
	end
	-- Đổi kiểu farm / bật tắt công tắc farm: xoá điểm đứng, quái đang đánh, nhiệm vụ lỗi cũ để bay đúng chỗ ngay
	local function resetFarmState()
		current, farmSpot, noMobSince, farmKey = nil, nil, nil, nil
		healing, healPos = false, nil
		lastQuest = 0
		for k in pairs(questFailUntil) do questFailUntil[k] = nil end
		for k in pairs(abandonedAt) do abandonedAt[k] = nil end
		for k in pairs(badMob) do badMob[k] = nil end
		RT.travelSince, RT.noSpawnAt, RT.lastFarmPos, RT.forceSkills = nil, nil, nil, false
		FS.mob, FS.lastHakiMob, FS.near, FS.posKey = nil, nil, false, nil
	end
	for _, k in ipairs({ "Select Method Farm", "Start Farm", "Start Farm Material", "Start Farm Mastery", "Select Material", "Select Mastery Weapon",
		"Auto Accept Quest Level", "Auto Quest (Katakuri/Bone/Tyrant)", "Ignore Summon and Attack Katakuri", "Ignore Summon and Attack Tyrant of the sky" }) do
		Hooks[k] = resetFarmState
	end
	-- Lỗi bất kỳ trong 1 vòng chỉ bỏ qua vòng đó (trước đây lỗi làm chết cả luồng farm => nhân vật đứng yên mãi)
	task.spawn(function()
		local lastErr = 0
		while gui.Parent do
			local t0 = os.clock()
			local ok, err = pcall(farmTick)
			if not ok then
				if os.clock() - lastErr > 10 then lastErr = os.clock(); warn("[Halloween] lỗi vòng farm: " .. tostring(err)) end
				task.wait(0.2)
			elseif os.clock() - t0 < 0.005 then
				task.wait() -- vòng không có chỗ nghỉ nào: nhường 1 khung hình, không treo game
			end
		end
	end)

	-- Auto Accept Quest Fishing: khi chưa có nhiệm vụ và không đang đánh, bay tới NPC Angler rồi bấm nói chuyện để nhận nhiệm vụ.
	-- Chưa thử trong game: tên NPC (chứa "angler" / "fishing") và cách nhận theo trí nhớ. Không thấy NPC / không nhận được thì thử lại sau 60 giây.
	task.spawn(function()
		local lastTry, failUntil = 0, 0
		while gui.Parent do
			task.wait(2)
			pcall(function()
				if not (cfg.Fishing or {})["Auto Accept Quest Fishing"] then return end
				if questActive() or os.clock() < failUntil or os.clock() - lastTry < 10 then return end
				if RT.farmNeed or RT.pvpNeed or RT.flyBusy or RT.bossSummoning then return end
				local ch = aliveCharacter()
				local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
				if not hrp then return end
				lastTry = os.clock()
				local npc
				for _, folder in ipairs({ workspace:FindFirstChild("NPCs"), ReplicatedStorage:FindFirstChild("NPCs") }) do
					if folder then
						for _, n in ipairs(folder:GetChildren()) do
							local nm = n.Name:lower()
							if nm:find("angler", 1, true) or nm:find("fishing", 1, true) then npc = n; break end
						end
					end
					if npc then break end
				end
				if not npc then
					failUntil = os.clock() + 60
					if ENV.HalloweenNotify then ENV.HalloweenNotify("Câu cá", "Không thấy NPC Angler ở sea này", 4) end
					return
				end
				local okp, pos = pcall(function() return npc:GetPivot().Position end)
				if not okp or not pos then failUntil = os.clock() + 60 return end
				flyToPos(hrp, pos + Vector3.new(0, 3, 0), 40)
				local cd = npc:FindFirstChildWhichIsA("ClickDetector", true)
				local pp = npc:FindFirstChildWhichIsA("ProximityPrompt", true)
				if cd and type(fireclickdetector) == "function" then pcall(fireclickdetector, cd)
				elseif pp and type(fireproximityprompt) == "function" then pcall(fireproximityprompt, pp) end
				task.wait(1.5)
				if questActive() then
					if ENV.HalloweenNotify then ENV.HalloweenNotify("Câu cá", "Đã nhận nhiệm vụ câu cá", 4) end
				else
					failUntil = os.clock() + 60
					if ENV.HalloweenNotify then ENV.HalloweenNotify("Câu cá", "Chưa nhận được nhiệm vụ câu cá, thử lại sau 60 giây", 4) end
				end
			end)
		end
	end)

	-- Auto Collect Berry: bay tới từng bụi berry và nhặt
	local berrySkip = {}
	task.spawn(function()
		while gui.Parent do
			local on = (cfg.Farm or {})["Auto Collect Berry"]
			local ch = aliveCharacter()
			local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
			if on and hrp then
				local best, bd
				local list = {}
				local ok, tagged = pcall(function() return CollectionService:GetTagged("BerryBush") end)
				if ok then for _, o in ipairs(tagged) do list[#list + 1] = o end end
				local folder = workspace:FindFirstChild("BerryBushes")
				if folder then for _, o in ipairs(folder:GetChildren()) do list[#list + 1] = o end end
				for _, o in ipairs(list) do
					local pt = o:IsA("BasePart") and o or (o:IsA("Model") and (o.PrimaryPart or o:FindFirstChildWhichIsA("BasePart", true)))
					if pt and pt.Parent and not (berrySkip[pt] and berrySkip[pt] > os.clock()) then
						local d = (pt.Position - hrp.Position).Magnitude
						if not bd or d < bd then best, bd = pt, d end
					end
				end
				if best then
					local t0, speed = os.clock(), math.clamp(tonumber((cfg.Movement or {})["FastTween Speed"]) or 300, 100, 500)
					while (cfg.Farm or {})["Auto Collect Berry"] and best.Parent and hrp.Parent and os.clock() - t0 < 20 do
						local delta = best.Position + Vector3.new(0, 3, 0) - hrp.Position
						if delta.Magnitude <= 4 then break end
						local dt = RunService.Heartbeat:Wait()
						hrp.CFrame = CFrame.new(hrp.Position + delta.Unit * math.min(delta.Magnitude, speed * dt))
						hrp.AssemblyLinearVelocity = Vector3.zero
					end
					if best.Parent then
						hrp.CFrame = best.CFrame
						if type(firetouchinterest) == "function" then
							pcall(firetouchinterest, hrp, best, 0); pcall(firetouchinterest, hrp, best, 1)
						end
						if type(fireproximityprompt) == "function" then
							for _, d in ipairs(best.Parent:GetDescendants()) do
								if d:IsA("ProximityPrompt") then pcall(fireproximityprompt, d) end
							end
						end
						task.wait(0.4)
						berrySkip[best] = os.clock() + 30
					end
				else
					task.wait(1)
				end
			else
				task.wait(0.5)
			end
		end
	end)

	-- ===== PvP =====
	-- Allow Attack Players: công tắc tổng, tắt thì không nhắm / không đuổi / không đánh người chơi nào.
	-- Auto Turn On PvP: tự bật PvP khi đang bị tắt.
	-- Auto Kill Player V4: bay tới người chơi gần nhất, bám sát và đánh thường (M1). Đang farm quái thì tạm không chạy.
	-- Use Skill when Kill Player: khi đang bám người chơi thì dùng thêm kỹ năng đã chọn.
	-- % Health Player: máu của MÌNH xuống dưới mức này thì bay lên cao hồi máu, đủ máu mới đánh tiếp.
	-- Auto Aimbot / Auto Aimbot Gun (chỉ khi cầm súng) / Aimbot Skill (chỉ khi đang giữ phím Z X C V F):
	--   xoay camera nhắm người chơi gần nhất trong tầm "Distance Farm Aura". Aim Soru Body: nhắm vào thân thay vì đầu.
	local function pvp() return cfg.PvP or {} end
	local function playerRoot(pl)
		local ch = pl and pl.Character
		local h = ch and ch:FindFirstChildOfClass("Humanoid")
		local r = ch and ch:FindFirstChild("HumanoidRootPart")
		if h and r and h.Health > 0 and not ch:FindFirstChildOfClass("ForceField") then return r, h end
	end
	local function pickPlayer(hrp, maxDist)
		local best, bd
		for _, pl in ipairs(Players:GetPlayers()) do
			if pl ~= player then
				local r = playerRoot(pl)
				if r then
					local d = (r.Position - hrp.Position).Magnitude
					if d <= maxDist and (not bd or d < bd) then best, bd = pl, d end
				end
			end
		end
		return best
	end

	-- Tự bật PvP
	task.spawn(function()
		while gui.Parent do
			if pvp()["Auto Turn On PvP"] then
				local main = playerGui:FindFirstChild("Main")
				local off = main and main:FindFirstChild("PvpDisabled")
				if off and off.Visible then
					local r = commF()
					if r then pcall(function() r:InvokeServer("EnablePvp") end) end
				end
				task.wait(3)
			else
				task.wait(1)
			end
		end
	end)

	-- Bay tới và đánh người chơi
	local pvpTarget
	task.spawn(function()
		while gui.Parent do
			local p = pvp()
			local ch = aliveCharacter()
			local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
			if not (p["Allow Attack Players"] and p["Auto Kill Player V4"] and hrp) or activeMode() then
				pvpTarget, RT.pvpTarget, RT.pvpEngaged, RT.pvpNeed = nil, nil, false, false
				task.wait(0.3)
			elseif healStep(hrp, math.clamp(tonumber(p["% Health Player"]) or 40, 5, 90)) then
				RT.pvpEngaged, RT.pvpNeed = false, false
				task.wait(0.2)
			else
				if not playerRoot(pvpTarget) then pvpTarget = pickPlayer(hrp, 5000) end
				RT.pvpTarget = pvpTarget
				local tr = playerRoot(pvpTarget)
				if not tr then
					RT.pvpEngaged, RT.pvpNeed = false, false
					task.wait(0.5)
				else
					RT.pvpNeed = true
					local dt = RunService.Heartbeat:Wait()
					local speed = math.clamp(tonumber((cfg.Movement or {})["FastTween Speed"]) or 300, 100, 500)
					local goal = (tr.CFrame * CFrame.new(0, 1, 4)).Position -- đứng sau lưng mục tiêu
					local delta = goal - hrp.Position
					local dist = delta.Magnitude
					local pos = dist <= 2 and goal or (hrp.Position + delta.Unit * math.min(dist, speed * dt))
					hrp.CFrame = uprightCF(hrp, pos, tr.Position)
					hrp.AssemblyLinearVelocity = Vector3.zero
					RT.pvpEngaged = dist < 12
				end
			end
		end
	end)

	-- Aimbot (xoay camera)
	track(RunService.RenderStepped:Connect(function()
		local p = pvp()
		if not p["Allow Attack Players"] then return end
		if not (p["Auto Aimbot"] or p["Auto Aimbot Gun"] or p["Aimbot Skill"]) then return end
		local ch = aliveCharacter()
		local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
		if not hrp then return end
		local tool = ch:FindFirstChildOfClass("Tool")
		local active = p["Auto Aimbot"] or (p["Auto Aimbot Gun"] and tool and tool.ToolTip == "Gun")
		if not active and p["Aimbot Skill"] then
			for _, k in ipairs({ Enum.KeyCode.Z, Enum.KeyCode.X, Enum.KeyCode.C, Enum.KeyCode.V, Enum.KeyCode.F }) do
				if UIS:IsKeyDown(k) then active = true break end
			end
		end
		if not active then return end
		local range = math.clamp(tonumber((cfg["Setting Farm"] or {})["Distance Farm Aura"]) or 300, 50, 5000)
		local pl = (RT.pvpTarget and playerRoot(RT.pvpTarget) and RT.pvpTarget) or pickPlayer(hrp, range)
		local r = pl and playerRoot(pl)
		if not r then return end
		local part = (not p["Aim Soru Body"] and pl.Character:FindFirstChild("Head")) or r
		local cam = workspace.CurrentCamera
		if cam then cam.CFrame = CFrame.lookAt(cam.CFrame.Position, part.Position) end
	end))
end

-- ===== Sea Event: chọn cấp biển 1-6, chọn thuyền, mua thuyền, lái ra biển =====
do
	local function commF() return getRemote("CommF_") or getRemote("CommonF") end
	local BOAT_ID = {
		["Dinghy"] = "Dinghy", ["Sloop"] = "Sloop", ["Beast Hunter"] = "Beast Hunter", ["Guardian"] = "Guardian",
		["Pirate Brigade"] = "PirateBrigade", ["Pirate Grand Brigade"] = "PirateGrandBrigade",
		["Marine Brigade"] = "MarineBrigade", ["Marine Grand Brigade"] = "MarineGrandBrigade",
	}
	local function myBoat()
		local boats = workspace:FindFirstChild("Boats")
		if not boats then return end
		for _, b in ipairs(boats:GetChildren()) do
			local owner = b:FindFirstChild("Owner")
			if owner and (owner.Value == player or owner.Value == player.Name) then return b end
		end
	end
	local function seatOf(boat)
		return boat and (boat:FindFirstChildWhichIsA("VehicleSeat", true) or boat:FindFirstChildWhichIsA("Seat", true))
	end
	local lastBuy, origin = 0, nil
	task.spawn(function()
		while gui.Parent do
			local se, bt = cfg.SeaEvent or {}, cfg.Boat or {}
			local want = se["Auto Buy Selected Boat"] or se["Auto Enter Sea Event"]
			if want then
				local boat = myBoat()
				if not boat and se["Auto Buy Selected Boat"] and os.clock() - lastBuy > 6 then
					lastBuy = os.clock()
					local r = commF()
					if r then pcall(function() r:InvokeServer("BuyBoat", BOAT_ID[se["Select Boat"]] or se["Select Boat"]) end) end
				end
				if boat and se["Auto Enter Sea Event"] then
					local ch = aliveCharacter()
					local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
					local seat, root = seatOf(boat), boat.PrimaryPart or seatOf(boat)
					if hrp and seat and root then
						local hum = ch:FindFirstChildOfClass("Humanoid")
						if hum and hum.SeatPart ~= seat then hrp.CFrame = seat.CFrame * CFrame.new(0, 2, 0) end
						origin = origin or root.Position
						local level = tonumber(se["Select Sea Level"]) or 1
						local target = level * (tonumber(se["Sea Level Distance"]) or 2000)
						if (root.Position - origin).Magnitude < target then
							local speed = math.clamp(tonumber(bt["Speed Boat Auto Drive"]) or 300, 50, 600)
							local look = root.CFrame.LookVector * Vector3.new(1, 0, 1)
							local dt = RunService.Heartbeat:Wait()
							pcall(function()
								boat:PivotTo(boat:GetPivot() + look.Unit * speed * dt)
							end)
						else
							origin = nil -- tới nơi, chờ sự kiện xuất hiện
							task.wait(1)
						end
					else
						task.wait(0.5)
					end
				else
					task.wait(0.5)
				end
			else
				origin = nil
				task.wait(0.5)
			end
		end
	end)
end

-- ===== Bổ sung tính năng: màn hình (White/Black/Full Bright), Stats, Fruit, Boss, Elite Hunter, Hop khi hết quái, qua sea =====
-- Remote và tên vật phẩm theo trí nhớ về Blox Fruits (chưa chạy thử trong game): sai tên thì server bỏ qua, sửa ngay ở đây.
do
	local Lighting = game:GetService("Lighting")
	local GuiService = game:GetService("GuiService")
	local HttpService = game:GetService("HttpService")
	local TeleportService = game:GetService("TeleportService")
	local RT = ENV.HalloweenRT
	local function remote() return getRemote("CommF_") or getRemote("CommonF") end
	local function alive()
		local ch = player.Character
		local hum = ch and ch:FindFirstChildOfClass("Humanoid")
		local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
		if hum and hrp and hum.Health > 0 then return ch, hrp, hum end
	end
	local function level()
		local d = player:FindFirstChild("Data")
		local l = d and d:FindFirstChild("Level")
		return l and tonumber(l.Value) or 1
	end
	local function notify(t, m) if ENV.HalloweenNotify then ENV.HalloweenNotify(t, m, 5) end end
	local function sec(name) return cfg[name] or {} end

	-- ---------- Hop server (dùng chung) ----------
	local lastHop = 0
	local function hopServer()
		if os.clock() - lastHop < 25 then return end
		lastHop = os.clock()
		local hp = cfg.Hop or {}
		local jid = (tostring(hp["Job Id"] or ""):gsub("%s", ""))
		if jid ~= "" and jid ~= game.JobId then -- đã nhập Job Id: luôn vào đúng server đó
			pcall(function() TeleportService:TeleportToPlaceInstance(game.PlaceId, jid, player) end)
			return
		end
		if hp["Random Hop No Web"] then -- không gọi web: để Roblox tự chọn server
			pcall(function() TeleportService:Teleport(game.PlaceId, player) end)
			return
		end
		task.spawn(function()
			local ids = {}
			local url = ("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100"):format(game.PlaceId)
			local ok, body = pcall(function() return game:HttpGet(url) end)
			if ok and type(body) == "string" then
				local ok2, data = pcall(function() return HttpService:JSONDecode(body) end)
				if ok2 and type(data) == "table" and type(data.data) == "table" then
					for _, sv in ipairs(data.data) do
						if sv.id ~= game.JobId and (sv.playing or 0) < (sv.maxPlayers or 12) - 1 then ids[#ids + 1] = sv.id end
					end
				end
			end
			if #ids > 0 then
				pcall(function() TeleportService:TeleportToPlaceInstance(game.PlaceId, ids[math.random(#ids)], player) end)
			else
				pcall(function() TeleportService:Teleport(game.PlaceId, player) end)
			end
		end)
	end
	RT.hopServer = hopServer

	-- Bay thẳng tới vị trí (xuyên vật cản), dừng khi stopFn() trả true
	local function flyTo(pos, speed, stopFn, timeout)
		local t0 = os.clock()
		while os.clock() - t0 < (timeout or 25) do
			local _, hrp = alive()
			if not hrp or (stopFn and stopFn()) then return false end
			local delta = pos - hrp.Position
			if delta.Magnitude <= 4 then return true end
			local dt = RunService.Heartbeat:Wait()
			hrp.CFrame = CFrame.new(hrp.Position + delta.Unit * math.min(delta.Magnitude, speed * dt))
			hrp.AssemblyLinearVelocity = Vector3.zero
		end
		return false
	end
	local function flySpeed() return math.clamp(tonumber(sec("Movement")["FastTween Speed"]) or 300, 100, 600) end

	-- ---------- Setting: White / Black screen, Full Bright, tự vào lại khi bị ngắt kết nối ----------
	local overlay
	local function setOverlay(color)
		if not color then
			if overlay then overlay:Destroy(); overlay = nil; pcall(function() RunService:Set3dRenderingEnabled(true) end) end
			return
		end
		if not overlay then
			overlay = Instance.new("ScreenGui")
			overlay.Name = "HalloweenScreen"; overlay.IgnoreGuiInset = true; overlay.DisplayOrder = -1000; overlay.ResetOnSpawn = false
			local f = Instance.new("Frame")
			f.Name = "F"; f.Size = UDim2.fromScale(1, 1); f.BorderSizePixel = 0; f.Parent = overlay
			overlay.Parent = gui.Parent
		end
		overlay.F.BackgroundColor3 = color
		pcall(function() RunService:Set3dRenderingEnabled(false) end)
	end
	local lightOrig
	local function setFullBright(on)
		if on then
			if not lightOrig then
				lightOrig = { Lighting.Brightness, Lighting.ClockTime, Lighting.FogEnd, Lighting.GlobalShadows, Lighting.Ambient }
			end
			Lighting.Brightness, Lighting.ClockTime, Lighting.FogEnd, Lighting.GlobalShadows = 2, 14, 1e5, false
			Lighting.Ambient = Color3.fromRGB(200, 200, 200)
		elseif lightOrig then
			Lighting.Brightness, Lighting.ClockTime, Lighting.FogEnd, Lighting.GlobalShadows, Lighting.Ambient = table.unpack(lightOrig)
			lightOrig = nil
		end
	end
	-- No Fog: đẩy FogEnd ra xa, xoá Atmosphere (Density/Haze); lưu giá trị gốc để trả lại khi tắt
	local fogOrig
	local function setNoFog(on)
		if on then
			if not fogOrig then
				fogOrig = { start = Lighting.FogStart, stop = Lighting.FogEnd, atm = {} }
			end
			if Lighting.FogEnd < 1e8 then Lighting.FogStart, Lighting.FogEnd = 0, 1e9 end
			for _, a in ipairs(Lighting:GetChildren()) do
				if a:IsA("Atmosphere") then
					if not fogOrig.atm[a] then fogOrig.atm[a] = { a.Density, a.Haze } end
					a.Density, a.Haze = 0, 0
				end
			end
		elseif fogOrig then
			Lighting.FogStart, Lighting.FogEnd = fogOrig.start, fogOrig.stop
			for a, v in pairs(fogOrig.atm) do
				if a.Parent then a.Density, a.Haze = v[1], v[2] end
			end
			fogOrig = nil
		end
	end
	track(GuiService.ErrorMessageChanged:Connect(function()
		if sec("Setting")["Auto rejoin Disconnect"] then
			task.wait(2)
			pcall(function() TeleportService:Teleport(game.PlaceId, player) end)
		end
	end))
	task.spawn(function()
		while gui.Parent do
			local s = sec("Setting")
			if s["White Screen"] then setOverlay(Color3.new(1, 1, 1))
			elseif s["Black Screen"] then setOverlay(Color3.new(0, 0, 0))
			else setOverlay(nil) end
			setFullBright(s["Full Bright"] == true)
			pcall(setNoFog, s["No Fog"] == true)
			task.wait(0.5)
		end
		setOverlay(nil); setFullBright(false); pcall(setNoFog, false)
	end)

	-- ---------- Stats: tự cộng điểm ----------
	local STAT_NAME = { Melee = "Melee", Defense = "Defense", Sword = "Sword", Gun = "Gun", Fruit = "Demon Fruit" }
	task.spawn(function()
		while gui.Parent do
			local st = sec("Stats")
			if st["Auto Stats"] then
				local d = player:FindFirstChild("Data")
				local pts = d and d:FindFirstChild("Points")
				local r = remote()
				local points = pts and tonumber(pts.Value) or 0
				if r and points > 0 then
					local chosen = {}
					for k, game_name in pairs(STAT_NAME) do
						if st["Stat " .. k] then chosen[#chosen + 1] = game_name end
					end
					if #chosen == 0 and type(st["Select Stats"]) == "table" then
						for k, v in pairs(st["Select Stats"]) do
							if v then chosen[#chosen + 1] = STAT_NAME[k] or k end
						end
					end
					if #chosen > 0 then
						local each = math.max(1, math.floor(points / #chosen))
						for _, n in ipairs(chosen) do
							pcall(function() r:InvokeServer("AddPoint", n, each) end)
						end
					end
				end
			end
			task.wait(2)
		end
	end)

	-- ---------- Fruit ----------
	local fruitTries = setmetatable({}, { __mode = "k" }) -- [part] = { n = số lần thử, skipUntil = thời điểm thử lại }
	local function findFruit(hrp, natural)
		local best, bd
		for _, o in ipairs(workspace:GetChildren()) do
			if (o:IsA("Tool") or o:IsA("Model")) and o.Name:find("Fruit") then
				local part = o:FindFirstChild("Handle") or o:FindFirstChildWhichIsA("BasePart", true)
				local tr = part and fruitTries[part]
				if part and not (tr and tr.skipUntil and os.clock() < tr.skipUntil) then
					local skip = false
					if natural then -- trái rơi tự nhiên: bỏ trái đang nằm sát người chơi khác (trái người chơi thả)
						for _, pl in ipairs(Players:GetPlayers()) do
							local c = pl ~= player and pl.Character and pl.Character:FindFirstChild("HumanoidRootPart")
							if c and (c.Position - part.Position).Magnitude < 40 then skip = true end
						end
					end
					if not skip then
						local dd = (part.Position - hrp.Position).Magnitude
						if not bd or dd < bd then best, bd = part, dd end
					end
				end
			end
		end
		return best
	end
	local noFruitSince
	task.spawn(function()
		while gui.Parent do
			local fr = sec("Fruit")
			local want = fr["Teleport To Fruit"] or fr["Instant Collect Fruit (RISK)"] or fr["Auto Find Fruit"] or fr["Teleport To Fruit [ Hop Server ]"]
			local _, hrp = alive()
			if want and hrp then
				local part = findFruit(hrp, fr["Teleport To Fruit Natural Only"])
				if part then
					noFruitSince = nil
					local function stop()
						local f = sec("Fruit")
						return not part.Parent or not (f["Teleport To Fruit"] or f["Instant Collect Fruit (RISK)"] or f["Auto Find Fruit"] or f["Teleport To Fruit [ Hop Server ]"])
					end
					-- thử nhặt 1 trái quá 4 lần mà vẫn còn đó (đầy kho / không nhặt được): bỏ qua 60 giây, không kẹt mãi ở 1 trái
					local tr = fruitTries[part] or { n = 0 }
					tr.n = tr.n + 1
					if tr.n > 4 then tr.n, tr.skipUntil = 0, os.clock() + 60 end
					fruitTries[part] = tr
					if fr["Instant Collect Fruit (RISK)"] then
						hrp.CFrame = part.CFrame
					else
						RT.flyBusy = true
						pcall(flyTo, part.Position + Vector3.new(0, 3, 0), flySpeed(), stop, 40)
						RT.flyBusy = false
						if part.Parent then
							local _, h2 = alive()
							if h2 then h2.CFrame = part.CFrame end
						end
					end
					if part.Parent and type(firetouchinterest) == "function" then
						local _, h3 = alive()
						if h3 then pcall(firetouchinterest, h3, part, 0); pcall(firetouchinterest, h3, part, 1) end
					end
					task.wait(0.5)
				else
					noFruitSince = noFruitSince or os.clock()
					if (fr["Auto Find Fruit"] or fr["Teleport To Fruit [ Hop Server ]"]) and os.clock() - noFruitSince > 10 then
						noFruitSince = nil
						hopServer()
					end
				end
			else
				noFruitSince = nil
			end
			task.wait(0.5)
		end
	end)
	-- Cất trái vào kho / mua trái ngẫu nhiên
	local storeTried = {}
	local lastRandom = 0
	task.spawn(function()
		while gui.Parent do
			local fr = sec("Fruit")
			local r = remote()
			if r and fr["Auto Store Fruit"] and not sec("Fruit")["Auto Unstore Fruit"] then -- bật Unstore thì không Store (tránh cất rồi lại lấy ra liên tục)
				local ch = player.Character
				local bp = player:FindFirstChildOfClass("Backpack")
				for _, holder in ipairs({ bp, ch }) do
					if holder then
						for _, t in ipairs(holder:GetChildren()) do
							if t:IsA("Tool") and t.Name:find("Fruit") and os.clock() - (storeTried[t] or -99) > 30 then
								storeTried[t] = os.clock()
								local orig = t:GetAttribute("OriginalName") or t.Name
								local okS = pcall(function() return r:InvokeServer("StoreFruit", orig, t) end)
								if okS and RT.webhook then RT.webhook("Store Fruit", orig) end
							end
						end
					end
				end
			end
			if r and fr["Random Devil Fruit"] and os.clock() - lastRandom > 20 then
				lastRandom = os.clock()
				local okR, res = pcall(function() return r:InvokeServer("Cousin", "Buy") end)
				if okR and RT.webhook then RT.webhook("Random Fruit", tostring(res)) end
			end
			task.wait(2)
		end
	end)

	-- ---------- Boss: Kill Boss / Kill All Boss / Elite Hunter (dùng chung engine farm: RT.bossMode) ----------
	local BOSSES = {
		"Gorilla King", "Bobby", "Yeti", "Mob Leader", "Vice Admiral", "Warden", "Chief Warden", "Swan", "Magma Admiral",
		"Fishman Lord", "Wysper", "Thunder God", "Cyborg", "Saber Expert", "Greybeard", "Diamond", "Jeremy", "Fajita",
		"Don Swan", "Smoke Admiral", "Cursed Captain", "Darkbeard", "Order", "Awakened Ice Admiral", "Tide Keeper",
		"Stone", "Island Empress", "Kilo Admiral", "Captain Elephant", "Beautiful Pirate", "Cake Queen", "Longma",
		"Dough King", "rip_indra", "Soul Reaper", "Deandre", "Diablo", "Urban", "Tyrant of the Skies",
	}
	local ELITE = { "Deandre", "Diablo", "Urban" }
	local function presentBoss(list)
		local en = workspace:FindFirstChild("Enemies")
		if not en then return nil end
		for _, mb in ipairs(en:GetChildren()) do
			local h = mb:FindFirstChildOfClass("Humanoid")
			if h and h.Health > 0 and mb:FindFirstChild("HumanoidRootPart") then
				for _, n in ipairs(list) do
					if mb.Name:sub(1, #n) == n then return mb.Name end
				end
			end
		end
	end
	RT.bossMode = function()
		local b = sec("Boss")
		if b["Auto Elite Hunter"] then
			local n = presentBoss(ELITE)
			if n then return { mobs = { n } } end
		end
		if b["Kill All Boss"] or b["Kill Boss"] then
			local n = presentBoss(BOSSES)
			if n then return { mobs = { n } } end
		end
	end
	task.spawn(function()
		while gui.Parent do
			if sec("Boss")["Auto Elite Hunter"] and not presentBoss(ELITE) then
				local r = remote()
				if r then pcall(function() r:InvokeServer("EliteHunter") end) end
			end
			task.wait(8)
		end
	end)

	-- ---------- Farm: đổi server khi không có quái ----------
	task.spawn(function()
		while gui.Parent do
			if sec("Farm")["Hop Server When No Mob"] and RT.noSpawnAt and os.clock() - RT.noSpawnAt > 12 then
				RT.noSpawnAt = nil
				notify("Farm", "Hết quái, đang đổi server...")
				hopServer()
			end
			task.wait(2)
		end
	end)
end

-- ===== Bổ sung đợt 2: Melee, Sword (kiếm huyền thoại), Items (Bone), Race, Kitsune / Mirage / Tiền sử, Hop tìm boss, Webhook =====
-- Remote theo trí nhớ về Blox Fruits (chưa chạy thử trong game). Server từ chối (thiếu Beli, chưa đủ điều kiện) thì không có gì xảy ra.
do
	local HttpService = game:GetService("HttpService")
	local VIM = game:GetService("VirtualInputManager")
	local RT = ENV.HalloweenRT
	local startedAt = os.clock()
	local function sec(name) return cfg[name] or {} end
	local function remote() return getRemote("CommF_") or getRemote("CommonF") end
	local function inv(...)
		local r = remote()
		if not r then return false end
		local a = table.pack(...)
		return pcall(function() return r:InvokeServer(table.unpack(a, 1, a.n)) end)
	end
	local function every(interval, fn)
		task.spawn(function()
			while gui.Parent do
				pcall(fn)
				task.wait(interval)
			end
		end)
	end
	local function alive()
		local ch = player.Character
		local hum = ch and ch:FindFirstChildOfClass("Humanoid")
		local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
		if hum and hrp and hum.Health > 0 then return ch, hrp end
	end
	local function notify(t, m) if ENV.HalloweenNotify then ENV.HalloweenNotify(t, m, 5) end end

	-- ---------- Melee: tự mua võ khi bật (server tự từ chối nếu chưa đủ điều kiện / Beli) ----------
	local MELEE = {
		["Auto Death Step"] = "BuyDeathStep", ["Auto Dragon Talon"] = "BuyDragonTalon", ["Auto Electric Claw"] = "BuyElectricClaw",
		["Auto Godhuman"] = "BuyGodhuman", ["Auto Superhuman"] = "BuySuperhuman", ["Auto Sharkman Karate"] = "BuySharkmanKarate",
	}
	every(10, function()
		for flag, rem in pairs(MELEE) do
			if sec("Melee")[flag] then inv(rem) end
		end
	end)

	-- ---------- Sword: mua kiếm huyền thoại ở NPC (3 kiểu xoay vòng theo server) ----------
	every(15, function()
		if sec("Sword")["Auto Buy Legendary Sword"] then
			for i = 1, 3 do inv("LegendarySwordDealer", tostring(i)) end
		end
	end)

	-- ---------- Items: quay Bone ngẫu nhiên ----------
	every(3, function()
		if sec("Items")["Auto Random Bone"] then inv("Bones", "Buy", 1, 1) end
	end)

	-- ---------- Race: lấy Cyborg / Ghoul, tự bật V3 (T) / V4 (Y) khi đầy năng lượng ----------
	every(15, function()
		local rc = sec("Race")
		if rc["Auto Get Cyborg"] then inv("CyborgTrainer", "Buy") end
		if rc["Auto Get Ghoul"] then inv("Ectoplasm", "Change", 4) end
	end)
	local function pressKey(name)
		local ok, kc = pcall(function() return Enum.KeyCode[name] end)
		if not ok or not kc then return end
		pcall(function()
			VIM:SendKeyEvent(true, kc, false, game)
			task.wait(0.1)
			VIM:SendKeyEvent(false, kc, false, game)
		end)
	end
	every(3, function()
		local rc = sec("Race")
		local ch = alive()
		if not ch then return end
		local e = ch:FindFirstChild("RaceEnergy")
		if e and tonumber(e.Value) and e.Value >= 1 then
			if rc["Auto Turn On V4"] and not ch:FindFirstChild("RaceTransformed") then pressKey("Y")
			elseif rc["Auto Turn On V3"] then pressKey("T") end
		end
	end)

	-- ---------- Tìm đảo / boss theo từng server ----------
	local function flyTo(pos, timeout)
		local t0 = os.clock()
		local speed = math.clamp(tonumber(sec("Movement")["FastTween Speed"]) or 300, 100, 600)
		while os.clock() - t0 < (timeout or 40) do
			local _, hrp = alive()
			if not hrp then return false end
			local delta = pos - hrp.Position
			if delta.Magnitude <= 6 then return true end
			local dt = RunService.Heartbeat:Wait()
			hrp.CFrame = CFrame.new(hrp.Position + delta.Unit * math.min(delta.Magnitude, speed * dt))
			hrp.AssemblyLinearVelocity = Vector3.zero
		end
		return false
	end
	local function findIsland(needles)
		local w = workspace:FindFirstChild("_WorldOrigin")
		local loc = w and w:FindFirstChild("Locations")
		local map = workspace:FindFirstChild("Map")
		for _, parent in ipairs({ loc, map }) do
			if parent then
				for _, c in ipairs(parent:GetChildren()) do
					local n = c.Name:lower()
					for _, nd in ipairs(needles) do
						if n:find(nd, 1, true) then
							if c:IsA("BasePart") then return c.Position end
							local ok, pv = pcall(function() return c:GetPivot().Position end)
							if ok then return pv end
						end
					end
				end
			end
		end
	end
	local function hop() if RT.hopServer then RT.hopServer() end end
	local visited = {}
	local ISLANDS = {
		{ tab = "Kitsune", tp = "Teleport To Kitsune Island", find = { "Hop Server Kitsune Island", "Auto Find Kitsune Island" }, needles = { "kitsune" }, label = "Kitsune" },
		{ tab = "Mirage", tp = nil, find = { "Auto Find Mirage" }, needles = { "mirage", "mystic" }, label = "Mirage" },
		{ tab = "Prehistoric", tp = nil, find = { "Auto Find Prehistoric Island" }, needles = { "prehistoric" }, label = "Đảo Tiền Sử" },
	}
	every(3, function()
		for _, isl in ipairs(ISLANDS) do
			local s = sec(isl.tab)
			local wantFind = false
			for _, k in ipairs(isl.find) do if s[k] then wantFind = true end end
			local wantTp = (isl.tp and s[isl.tp]) or wantFind
			if wantTp or wantFind then
				local pos = findIsland(isl.needles)
				if pos then
					if os.clock() - (visited[isl.label] or -999) > 90 then
						visited[isl.label] = os.clock()
						notify("Tìm đảo", isl.label .. " đã xuất hiện, đang bay tới.")
						flyTo(pos + Vector3.new(0, 80, 0), 60)
					end
				elseif wantFind and os.clock() - startedAt > 12 then
					notify("Tìm đảo", "Chưa có " .. isl.label .. ", đổi server...")
					hop()
				end
			end
		end
	end)

	-- Hop tìm boss: đổi server tới khi có boss; có mặt thì RT.bossMode lo đánh
	local HOPBOSS = {
		["Hop Find Darkbeard"] = { "Darkbeard" }, ["Hop Find Dough King"] = { "Dough King" },
		["Hop Farm Soul Reaper"] = { "Soul Reaper" }, ["Hop Farm Elite Indra"] = { "rip_indra" },
		["Hop Server Elite Hunter"] = { "Deandre", "Diablo", "Urban" },
		["Hop Server Find Boss"] = { "Gorilla King", "Bobby", "Yeti", "Mob Leader", "Vice Admiral", "Warden", "Chief Warden", "Swan",
			"Magma Admiral", "Fishman Lord", "Wysper", "Thunder God", "Cyborg", "Saber Expert", "Greybeard", "Diamond", "Jeremy",
			"Fajita", "Don Swan", "Smoke Admiral", "Cursed Captain", "Darkbeard", "Order", "Awakened Ice Admiral", "Tide Keeper",
			"Stone", "Island Empress", "Kilo Admiral", "Captain Elephant", "Beautiful Pirate", "Cake Queen", "Longma", "Dough King",
			"rip_indra", "Soul Reaper", "Tyrant of the Skies" },
	}
	local function presentBoss(list)
		local en = workspace:FindFirstChild("Enemies")
		if not en then return nil end
		for _, mb in ipairs(en:GetChildren()) do
			local h = mb:FindFirstChildOfClass("Humanoid")
			if h and h.Health > 0 and mb:FindFirstChild("HumanoidRootPart") then
				for _, n in ipairs(list) do
					if mb.Name:sub(1, #n) == n then return mb.Name end
				end
			end
		end
	end
	local prevBoss = RT.bossMode
	RT.bossMode = function()
		local m = prevBoss and prevBoss()
		if m then return m end
		for flag, list in pairs(HOPBOSS) do
			if sec("Hop")[flag] then
				local n = presentBoss(list)
				if n then return { mobs = { n } } end
			end
		end
	end
	every(4, function()
		if os.clock() - startedAt < 15 then return end
		for flag, list in pairs(HOPBOSS) do
			if sec("Hop")[flag] and not presentBoss(list) then
				notify("Hop", "Chưa thấy boss, đổi server...")
				hop()
				return
			end
		end
	end)

	-- ---------- Webhook Discord ----------
	local function post(title, desc)
		local wh = sec("Webhook")
		local url = wh["Fruit Webhook URL"]
		if type(url) ~= "string" or url == "" then return end
		local req = (type(request) == "function" and request) or (type(http_request) == "function" and http_request)
		if not req then return end
		local body = HttpService:JSONEncode({
			content = wh["Ping Discord"] and "@everyone" or nil,
			embeds = { { title = title, description = desc, color = 16750848 } },
		})
		pcall(req, { Url = url, Method = "POST", Headers = { ["Content-Type"] = "application/json" }, Body = body })
	end
	RT.webhook = function(kind, detail)
		if sec("Webhook")["Webhook " .. kind] then
			task.spawn(post, kind, tostring(detail) .. "\n" .. player.Name .. "\nJobId: " .. game.JobId)
		end
	end
	local seenFruit, wasUp = {}, {}
	every(2, function()
		if sec("Webhook")["Webhook Find Fruit"] then
			for _, o in ipairs(workspace:GetChildren()) do
				if (o:IsA("Tool") or o:IsA("Model")) and o.Name:find("Fruit") and not seenFruit[o] then
					seenFruit[o] = true
					RT.webhook("Find Fruit", o.Name)
				end
			end
		end
		for _, e in ipairs({ { "Find Mirage", { "mirage", "mystic" } }, { "Find Prehistoric Island", { "prehistoric" } } }) do
			local up = findIsland(e[2]) ~= nil
			if up and not wasUp[e[1]] then RT.webhook(e[1], e[1] .. " đã xuất hiện") end
			wasUp[e[1]] = up
		end
	end)
end

-- ===== Bổ sung đợt 3: Fruit (săn shop, lấy trái từ kho), Haki màu, Boat (mua, tốc độ, bay) =====
-- Remote theo trí nhớ (chưa chạy thử trong game). Mọi lệnh gửi lên server đều có pcall, sai tên thì không có gì xảy ra.
do
	local RT = ENV.HalloweenRT
	local function sec(name) return cfg[name] or {} end
	local function remote() return getRemote("CommF_") or getRemote("CommonF") end
	local function call(...)
		local r = remote()
		if not r then return false end
		local a = table.pack(...)
		return pcall(function() return r:InvokeServer(table.unpack(a, 1, a.n)) end)
	end
	local function every(interval, fn)
		task.spawn(function()
			while gui.Parent do
				local ok, err = pcall(fn)
				if not ok and ENV.HalloweenDebug then warn("[Halloween]", err) end
				task.wait(interval)
			end
		end)
	end
	local function beli()
		local d = player:FindFirstChild("Data")
		local b = d and d:FindFirstChild("Beli")
		return b and tonumber(b.Value) or 0
	end
	local function notify(t, m) if ENV.HalloweenNotify then ENV.HalloweenNotify(t, m, 5) end end

	-- ---------- Fruit: săn trái trong shop (giá tối đa lấy từ ô "Fruit Price", để trống = không giới hạn) ----------
	local lastBuy = {}
	every(20, function()
		local fr = sec("Fruit")
		if not fr["Buy Blox Fruit Sniper Shop"] then return end
		local ok, list = call("GetFruits")
		if not ok or type(list) ~= "table" then return end
		local maxPrice = tonumber((tostring(fr["Fruit Price"] or ""):gsub("[^%d]", ""))) or math.huge
		for _, f in pairs(list) do
			if type(f) == "table" and f.OnSale and f.Name and tonumber(f.Price) then
				local price = tonumber(f.Price)
				if price <= maxPrice and price <= beli() and os.clock() - (lastBuy[f.Name] or -999) > 60 then
					lastBuy[f.Name] = os.clock()
					local ok2 = call("PurchaseRawFruit", f.Name, false)
					if ok2 then notify("Fruit", "Thử mua " .. tostring(f.Name) .. " (" .. tostring(price) .. ")") end
				end
			end
		end
	end)
	-- Lấy trái trong kho ra (lần lượt từng trái)
	every(5, function()
		if not sec("Fruit")["Auto Unstore Fruit"] then return end
		for _, holder in ipairs({ player:FindFirstChildOfClass("Backpack"), player.Character }) do
			if holder then
				for _, t in ipairs(holder:GetChildren()) do
					if t:IsA("Tool") and t.Name:find("Fruit") then return end -- đang cầm / có sẵn 1 trái: chưa lấy thêm
				end
			end
		end
		local ok, inv = call("getInventoryFruits")
		if not ok or type(inv) ~= "table" then return end
		for _, f in pairs(inv) do
			local name = type(f) == "table" and (f.Name or f.name) or (type(f) == "string" and f)
			if name then
				call("LoadFruit", name)
				return
			end
		end
	end)

	-- ---------- Haki: mua màu Haki ngẫu nhiên ----------
	every(20, function()
		if sec("Haki")["Auto Buy Haki Color"] then call("ColorsDealer", "2") end
	end)

	-- ---------- Boat ----------
	local function myBoat()
		local boats = workspace:FindFirstChild("Boats")
		if not boats then return nil end
		for _, b in ipairs(boats:GetChildren()) do
			local o = b:FindFirstChild("Owner")
			if o and (o.Value == player or o.Value == player.Name) then return b end
		end
	end
	every(10, function()
		local bt = sec("Boat")
		if bt["Auto Buy Boat Beast Hunter"] and not myBoat() then
			call("BuyBoat", "BeastHunter")
		end
	end)
	local function seatedBoat()
		local ch = player.Character
		local hum = ch and ch:FindFirstChildOfClass("Humanoid")
		local seat = hum and hum.SeatPart
		if seat and seat:IsA("VehicleSeat") then
			return seat, seat:FindFirstAncestorOfClass("Model")
		end
	end
	local baseY
	task.spawn(function()
		while gui.Parent do
			local bt = sec("Boat")
			local seat, boat = seatedBoat()
			if seat and boat then
				if bt["Change Speed Boat"] then
					seat.MaxSpeed = math.clamp(tonumber(bt["Value Speed Boat"]) or 200, 10, 1000)
				end
				if bt["Fly Boat"] then
					local dt = RunService.Heartbeat:Wait()
					local pv = boat:GetPivot()
					baseY = baseY or pv.Position.Y
					local speed = math.clamp(tonumber(bt["Value Speed Fly Boat"]) or 250, 10, 1000)
					local height = tonumber(bt["Fly Height"]) or 100
					local fwd = pv.LookVector * Vector3.new(1, 0, 1)
					local pos = pv.Position
					if fwd.Magnitude > 0.01 then pos = pos + fwd.Unit * (seat.ThrottleFloat or 0) * speed * dt end
					pos = Vector3.new(pos.X, baseY + height, pos.Z)
					local rot = pv - pv.Position
					rot = rot * CFrame.Angles(0, -(seat.SteerFloat or 0) * dt * 1.2, 0)
					pcall(function() boat:PivotTo(CFrame.new(pos) * rot) end)
					seat.AssemblyLinearVelocity = Vector3.zero
				else
					baseY = nil
					task.wait(0.2)
				end
			else
				baseY = nil
				task.wait(0.5)
			end
		end
	end)
end

-- ===== Raid: mua chip → bấm nút khởi động → bay qua từng đảo và đánh quái (dùng chung engine farm, kiểu Aura) =====
-- Tên chip ghi ở ô "Raid Chip": Flame, Ice, Quake, Light, Dark, String, Rumble, Magma, Human: Buddha, Sand, Bird: Phoenix, Dough.
-- Đường dẫn nút khởi động, tên đảo (Island 1-5) và remote theo trí nhớ, chưa chạy thử trong game.
do
	local RT = ENV.HalloweenRT
	local function sec(name) return cfg[name] or {} end
	local function remote() return getRemote("CommF_") or getRemote("CommonF") end
	local function alive()
		local ch = player.Character
		local hum = ch and ch:FindFirstChildOfClass("Humanoid")
		local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
		if hum and hum.Health > 0 and hrp then return ch, hrp end
	end
	local function notify(t, m) if ENV.HalloweenNotify then ENV.HalloweenNotify(t, m, 5) end end
	local function raidWanted()
		local r = sec("Raid")
		return r["Auto Raid"] or r["Auto Multi Raid"] or r["Auto Castle Raid"]
	end
	local function raidActive()
		local main = player:FindFirstChild("PlayerGui") and player.PlayerGui:FindFirstChild("Main")
		local t = main and main:FindFirstChild("Timer")
		if t and t.Visible then return true end
		local w = workspace:FindFirstChild("_WorldOrigin")
		local loc = w and w:FindFirstChild("Locations")
		return loc ~= nil and loc:FindFirstChild("Island 1") ~= nil
	end
	local function hasChip()
		for _, holder in ipairs({ player:FindFirstChildOfClass("Backpack"), player.Character }) do
			if holder and holder:FindFirstChild("Special Microchip") then return true end
		end
		return false
	end
	local function flyTo(pos, timeout)
		local t0 = os.clock()
		local speed = math.clamp(tonumber(sec("Movement")["FastTween Speed"]) or 300, 100, 600)
		RT.flyBusy = true
		local ok, res = pcall(function()
			while os.clock() - t0 < (timeout or 30) do
				local _, hrp = alive()
				if not hrp then return false end
				local delta = pos - hrp.Position
				if delta.Magnitude <= 6 then return true end
				local dt = RunService.Heartbeat:Wait()
				hrp.CFrame = CFrame.new(hrp.Position + delta.Unit * math.min(delta.Magnitude, speed * dt))
				hrp.AssemblyLinearVelocity = Vector3.zero
			end
			return false
		end)
		RT.flyBusy = false
		return ok and res or false
	end
	local summonCD
	local function findSummonButton()
		if summonCD and summonCD.Parent then return summonCD end
		local map = workspace:FindFirstChild("Map")
		if not map then return nil end
		for _, d in ipairs(map:GetDescendants()) do
			if d:IsA("ClickDetector") and d:FindFirstAncestor("RaidSummon") or (d:IsA("ClickDetector") and d:FindFirstAncestor("RaidSummon2")) then
				summonCD = d
				return d
			end
		end
	end
	local function island(i)
		local w = workspace:FindFirstChild("_WorldOrigin")
		local loc = w and w:FindFirstChild("Locations")
		local p = loc and loc:FindFirstChild("Island " .. i)
		return p and p:IsA("BasePart") and p.Position or nil
	end
	local function enemiesNear(pos, range)
		local en = workspace:FindFirstChild("Enemies")
		if not en then return false end
		for _, mb in ipairs(en:GetChildren()) do
			local h, r = mb:FindFirstChildOfClass("Humanoid"), mb:FindFirstChild("HumanoidRootPart")
			if h and r and h.Health > 0 and (r.Position - pos).Magnitude <= range then return true end
		end
		return false
	end

	local idx, lastEnemySeen, inRaid = 1, os.clock(), false
	RT.raidMode = function()
		if raidWanted() and inRaid then return { aura = true } end
	end
	task.spawn(function()
		local lastBuy, lastStart = -999, -999
		while gui.Parent do
			local ok, err = pcall(function()
				if not raidWanted() then inRaid = false; return end
				local _, hrp = alive()
				if not hrp then return end
				local active = raidActive()
				if not active then
					inRaid, idx = false, 1
					-- chưa vào raid: mua chip rồi bấm nút khởi động
					if not hasChip() and os.clock() - lastBuy > 15 then
						lastBuy = os.clock()
						local r, chip = remote(), tostring(sec("Raid")["Raid Chip"] or "Flame")
						if r then pcall(function() r:InvokeServer("RaidsNpc", "Select", chip) end) end
						notify("Raid", "Mua chip " .. chip)
					end
					local r = sec("Raid")
					if hasChip() and (r["Auto Start Raid"] or r["Auto Raid"] or r["Auto Multi Raid"] or r["Auto Castle Raid"]) and os.clock() - lastStart > 20 then
						local cd = findSummonButton()
						local part = cd and cd.Parent
						if part and part:IsA("BasePart") then
							lastStart = os.clock()
							flyTo(part.Position + Vector3.new(0, 4, 0), 40)
							if type(fireclickdetector) == "function" then pcall(fireclickdetector, cd) end
							notify("Raid", "Đã bấm nút khởi động Raid")
							task.wait(3)
						else
							lastStart = os.clock() - 10
							notify("Raid", "Không thấy nút khởi động Raid ở sea này (hoặc đứng quá xa để map tải)")
						end
					end
				else
					inRaid = true
					-- trong raid: đứng ở đảo hiện tại đánh hết quái, hết quái thì sang đảo kế
					local pos = island(idx)
					if pos then
						if enemiesNear(hrp.Position, 350) then
							lastEnemySeen = os.clock()
						elseif os.clock() - lastEnemySeen > 4 then
							if (hrp.Position - pos).Magnitude > 200 then
								RT.resetSpot = true
								flyTo(pos + Vector3.new(0, 40, 0), 40)
								lastEnemySeen = os.clock()
							elseif idx < 5 then
								idx = idx + 1
								RT.resetSpot = true
								lastEnemySeen = os.clock()
							end
						end
					end
				end
			end)
			if not ok and ENV.HalloweenDebug then warn("[Halloween Raid]", err) end
			task.wait(1)
		end
	end)
end

-- ===== Du hành nhanh (v13): cổng dịch chuyển Sea 3 + Home Teleport =====
-- Remote "requestEntrance" / "SetSpawnPoint" và toạ độ cổng viết theo trí nhớ về Blox Fruits, CHƯA chạy thử trong game.
-- Cổng nào không dịch chuyển được (nhân vật không dịch > 300 stud) sẽ bị bỏ qua 2 phút rồi tự quay về bay thường.
-- Muốn dùng toạ độ riêng: đặt ENV.HalloweenGates = { { name = "...", pos = Vector3.new(x, y, z) }, ... } trước khi chạy script.
do
	local RT = ENV.HalloweenRT
	local SEA3 = game.PlaceId == 7449423635
	local MIN_GAIN = 1500 -- chỉ dùng cổng / Home khi tiết kiệm ít nhất chừng này stud so với bay thẳng

	local GATES = ENV.HalloweenGates or {
		{ name = "Port Town",       pos = Vector3.new(-290, 6, 5343) },
		{ name = "Haunted Castle",  pos = Vector3.new(-9515, 142, 5535) },
		{ name = "Castle on Sea",   pos = Vector3.new(-5075, 314, -3150) },
		{ name = "Great Tree",      pos = Vector3.new(2681, 1682, -7190) },
		{ name = "Floating Turtle", pos = Vector3.new(-12463, 375, -7523) },
		{ name = "Hydra Island",    pos = Vector3.new(5661, 1013, -335) },
	}

	local function remote() return getRemote("CommF_") or getRemote("CommonF") end
	local function alive()
		local ch = player.Character
		local hum = ch and ch:FindFirstChildOfClass("Humanoid")
		local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
		if hum and hrp and hum.Health > 0 then return ch, hrp, hum end
	end
	local function mv() return cfg.Movement or {} end
	local function note(t, m) if ENV.HalloweenNotify then pcall(ENV.HalloweenNotify, t, m, 4) end end

	local failedUntil = {}   -- [tên cổng] = os.clock() tới khi thử lại
	local homePos            -- vị trí đã đặt SetSpawnPoint (điểm "nhà")
	local lastSet = -1e9
	local homeFailUntil, homeBad = 0, 0
	local busy = false

	-- Đặt điểm hồi sinh tại chỗ đang đứng
	local function setHome()
		local _, hrp = alive()
		local r = remote()
		if not hrp or not r then return false end
		lastSet = os.clock()
		local ok = pcall(function() r:InvokeServer("SetSpawnPoint") end)
		if ok then homePos = hrp.Position end
		return ok
	end

	-- Cổng: gọi requestEntrance, coi là thành công nếu nhân vật bị dịch đi xa
	local function tryGate(g)
		local _, hrp = alive()
		local r = remote()
		if not hrp or not r then return false end
		local before = hrp.Position
		task.spawn(function() pcall(function() r:InvokeServer("requestEntrance", g.pos) end) end)
		local t0 = os.clock()
		while os.clock() - t0 < 2.5 do
			task.wait(0.1)
			local _, h = alive()
			if not h then return false end
			if (h.Position - before).Magnitude > 300 then
				task.wait(0.4) -- chờ map tải quanh điểm đến
				return true
			end
		end
		failedUntil[g.name] = os.clock() + 120
		return false
	end

	-- Home Teleport: reset nhân vật để hồi sinh tại điểm nhà
	local function tryHome()
		local _, hrp, hum = alive()
		if not hum then return false end
		local before, target = hrp.Position, homePos
		hum.Health = 0
		local newHrp
		local t0 = os.clock()
		repeat
			task.wait(0.25)
			local _, h = alive()
			if h and h ~= hrp then newHrp = h end
		until newHrp or os.clock() - t0 > 15
		if not newHrp then homeFailUntil = os.clock() + 120; return false end
		task.wait(0.6)
		local landed = newHrp.Position
		if (landed - before).Magnitude < 300 or (target and (landed - target).Magnitude > 800) then
			-- hồi sinh không đúng điểm nhà: bỏ điểm này, quá 2 lần thì tắt Home Teleport cho phiên này
			homePos = nil
			homeBad = homeBad + 1
			homeFailUntil = os.clock() + (homeBad >= 2 and 1e9 or 120)
			return false
		end
		return true
	end

	-- Trả true nếu đã dịch chuyển (bên gọi tính lại quãng đường từ vị trí mới)
	function RT.portalTravel(goal)
		local m = mv()
		if not SEA3 or busy or m["Allow Fast Teleport"] == false then return false end
		if (cfg.Farm or {})["Auto Farm Portal Sea 3"] == false then return false end
		local _, hrp = alive()
		if not hrp then return false end
		local direct = (goal - hrp.Position).Magnitude
		if direct < MIN_GAIN then return false end
		local now = os.clock()
		local kind, gate, left = nil, nil, direct - MIN_GAIN
		if m["Use Portal Teleport"] then
			for _, g in ipairs(GATES) do
				local d = (goal - g.pos).Magnitude
				if d < left and (failedUntil[g.name] or 0) < now then kind, gate, left = "portal", g, d end
			end
		end
		if m["Use Home Teleport"] and homePos and now > homeFailUntil then
			local d = (goal - homePos).Magnitude
			if d < left then kind, gate, left = "home", nil, d end
		end
		if not kind then return false end
		busy = true
		local ok = false
		local good, err = pcall(function()
			if kind == "portal" then ok = tryGate(gate) else ok = tryHome() end
		end)
		busy = false
		if not good and ENV.HalloweenDebug then warn("[Halloween Travel]", err) end
		if ok then note("Di chuyển", kind == "portal" and ("Dùng cổng: " .. gate.name) or "Dùng Home Teleport") end
		return ok
	end

	-- Tự đặt điểm nhà khi đã đánh quái liên tục ở một chỗ (để Home Teleport có đích gần nơi farm)
	task.spawn(function()
		local since
		while gui.Parent do
			task.wait(2)
			pcall(function()
				local m = mv()
				if not (SEA3 and m["Use Home Teleport"] and m["Home Teleport Auto Set Spawn"] ~= false and m["Allow Fast Teleport"] ~= false) then since = nil return end
				local _, hrp = alive()
				if not hrp or not RT.farmNeed then since = nil return end
				since = since or os.clock()
				if os.clock() - since > 15 and os.clock() - lastSet > 120 and (not homePos or (hrp.Position - homePos).Magnitude > 400) then
					setHome()
				end
			end)
		end
	end)

	-- Teleport Y: nâng nhân vật lên cao "Distance Teleport Y" stud (neo lại để không rơi), tắt thì trả về chỗ cũ
	local liftBack
	local function applyLift()
		local _, hrp = alive()
		if not hrp then return end
		local m = mv()
		if m["Teleport Y"] then
			liftBack = liftBack or hrp.CFrame
			hrp.Anchored = true
			hrp.CFrame = liftBack + Vector3.new(0, math.clamp(tonumber(m["Distance Teleport Y"]) or 800, 10, 5000), 0)
		elseif liftBack then
			hrp.CFrame = liftBack
			hrp.Anchored = false
			hrp.AssemblyLinearVelocity = Vector3.zero
			liftBack = nil
		end
	end
	Hooks["Teleport Y"] = applyLift
	Hooks["Distance Teleport Y"] = function() if liftBack then applyLift() end end
end

-- ===== Triệu hồi boss trong Farm + tự qua Sea theo level (v13) =====
-- Remote, toạ độ bàn thờ và tên vật phẩm theo trí nhớ về Blox Fruits, CHƯA chạy thử trong game: sai thì server bỏ qua / không có boss xuất hiện.
-- Vòng triệu hồi chỉ chạy khi bật "Summon ..." ở tab Boss; boss xuất hiện thì RT.bossMode tự đánh.
do
	local RT = ENV.HalloweenRT
	local function sec(n) return cfg[n] or {} end
	local function remote() return getRemote("CommF_") or getRemote("CommonF") end
	local function inv(...)
		local r = remote()
		if not r then return false end
		local a = table.pack(...)
		return pcall(function() return r:InvokeServer(table.unpack(a, 1, a.n)) end)
	end
	local function alive()
		local ch = player.Character
		local hum = ch and ch:FindFirstChildOfClass("Humanoid")
		local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
		if hum and hrp and hum.Health > 0 then return ch, hrp, hum end
	end
	local function notify(t, m) if ENV.HalloweenNotify then pcall(ENV.HalloweenNotify, t, m, 5) end end
	local function findTool(name)
		for _, holder in ipairs({ player.Character, player:FindFirstChildOfClass("Backpack") }) do
			if holder then
				for _, t in ipairs(holder:GetChildren()) do
					if t:IsA("Tool") and t.Name == name then return t end
				end
			end
		end
	end
	local function bossPresent(enemy)
		local en = workspace:FindFirstChild("Enemies")
		if not en then return nil end
		for _, mb in ipairs(en:GetChildren()) do
			local h = mb:FindFirstChildOfClass("Humanoid")
			if h and h.Health > 0 and mb:FindFirstChild("HumanoidRootPart") and mb.Name:sub(1, #enemy) == enemy then return mb.Name end
		end
	end

	local SEA = { [2753915549] = 1, [4442272183] = 2, [7449423635] = 3 }
	local curSea = SEA[game.PlaceId]
	local BOSS = {
		["Dough King"]  = { enemy = "Dough King",  item = "Sweet Chalice",   sea = 3, call = { "CakePrinceSpawner" }, spot = Vector3.new(-2077, 252, -12373), sumKey = "Summon Dough King",     atkKey = "Attack Dough King" },
		["Darkbeard"]   = { enemy = "Darkbeard",   item = "Fist of Darkness", sea = 2, spot = Vector3.new(3780, 22, -3500),   sumKey = "Summon Darkbeard",      atkKey = "Attack Darkbeard" },
		["Soul Reaper"] = { enemy = "Soul Reaper", item = "Hallow Essence",   sea = 3, spot = Vector3.new(-9515, 142, 5535),  sumKey = "Summon Soul Reaper",    atkKey = "Attack Soul Reaper" },
		["Rip Indra"]   = { enemy = "rip_indra",   item = "God's Chalice",    sea = 3, spot = Vector3.new(-5556, 313, -2970), sumKey = "Auto Summon Rip Indra", atkKey = "Attack Rip Indra" },
	}

	local function flyTo(pos, stop, timeout)
		local t0 = os.clock()
		local speed = math.clamp(tonumber((cfg.Movement or {})["FastTween Speed"]) or 300, 100, 500)
		if RT.portalTravel then pcall(RT.portalTravel, pos) end
		while os.clock() - t0 < (timeout or 40) do
			local _, hrp = alive()
			if not hrp or (stop and stop()) then return false end
			local delta = pos - hrp.Position
			if delta.Magnitude <= 6 then return true end
			local dt = RunService.Heartbeat:Wait()
			hrp.CFrame = CFrame.new(hrp.Position + delta.Unit * math.min(delta.Magnitude, speed * dt))
			hrp.AssemblyLinearVelocity = Vector3.zero
		end
		return false
	end

	-- Tìm bàn thờ / bệ gần điểm đến rồi kích hoạt (ProximityPrompt, ClickDetector hoặc chạm)
	local ALTAR_WORDS = { "altar", "pedestal", "summon", "chalice", "throne", "spawner" }
	local function activateNear(pos, tool)
		local _, hrp = alive()
		if not hrp then return end
		local root = workspace:FindFirstChild("Map") or workspace
		local hits = 0
		for _, d in ipairs(root:GetDescendants()) do
			if hits >= 8 then break end
			local part = d:IsA("BasePart") and d or ((d:IsA("ProximityPrompt") or d:IsA("ClickDetector")) and d.Parent)
			if part and part:IsA("BasePart") and (part.Position - pos).Magnitude < 150 then
				local nm = (part.Name .. " " .. (part.Parent and part.Parent.Name or "")):lower()
				for _, w in ipairs(ALTAR_WORDS) do
					if nm:find(w, 1, true) then
						hits = hits + 1
						if d:IsA("ProximityPrompt") and type(fireproximityprompt) == "function" then pcall(fireproximityprompt, d)
						elseif d:IsA("ClickDetector") and type(fireclickdetector) == "function" then pcall(fireclickdetector, d)
						elseif d:IsA("BasePart") and type(firetouchinterest) == "function" then pcall(firetouchinterest, hrp, d, 0); pcall(firetouchinterest, hrp, d, 1) end
						break
					end
				end
			end
		end
		if tool then pcall(function() tool:Activate() end) end
	end

	local lastTry = {}
	local function summon(name, d)
		if d.sea ~= curSea then return end
		if bossPresent(d.enemy) or os.clock() - (lastTry[name] or -1e9) < 30 then return end
		local tool = findTool(d.item)
		if not tool then
			if os.clock() - (lastTry[name .. "!"] or -1e9) > 60 then lastTry[name .. "!"] = os.clock(); notify("Triệu hồi", "Thiếu vật phẩm: " .. d.item) end
			return
		end
		lastTry[name] = os.clock()
		RT.bossSummoning = true
		pcall(function()
			if d.call then inv(table.unpack(d.call)) task.wait(3) end -- thử gọi thẳng remote trước
			if bossPresent(d.enemy) then return end
			local _, _, hum = alive()
			if not hum then return end
			hum:EquipTool(tool)
			if flyTo(d.spot, function() return bossPresent(d.enemy) ~= nil end, 45) then
				task.wait(0.5)
				activateNear(d.spot, findTool(d.item) or tool)
				local t0 = os.clock()
				while os.clock() - t0 < 8 and not bossPresent(d.enemy) do task.wait(0.5) end
			end
		end)
		RT.bossSummoning = false
		local _, _, hum = alive()
		if hum then pcall(function() hum:UnequipTools() end) end
		if bossPresent(d.enemy) then notify("Triệu hồi", "Đã gọi " .. name) end
	end

	task.spawn(function()
		while gui.Parent do
			pcall(function()
				local b = sec("Boss")
				for name, d in pairs(BOSS) do
					if b[d.sumKey] then summon(name, d) end
				end
			end)
			task.wait(2)
		end
	end)

	-- Đánh boss đã triệu hồi (dùng engine farm: thêm vào chuỗi RT.bossMode)
	local prev = RT.bossMode
	RT.bossMode = function()
		local r = prev and prev()
		if r then return r end
		local b = sec("Boss")
		for name, d in pairs(BOSS) do
			local want = b[d.atkKey]
			if want then
				local n = bossPresent(d.enemy)
				if n then return { mobs = { n } } end
			end
		end
	end

	-- Tự qua Sea theo level bằng cổng Sea (TravelDressrosa / TravelZou)
	local lastTravel = -1e9
	task.spawn(function()
		while gui.Parent do
			pcall(function()
				if not sec("Farm")["Auto Travel Sea By Level"] or not curSea or os.clock() - lastTravel < 60 then return end
				local d = player:FindFirstChild("Data")
				local lv = d and d:FindFirstChild("Level") and tonumber(d.Level.Value) or 1
				local want = (lv >= 1500 and 3) or (lv >= 700 and 2) or 1
				if want > curSea then
					lastTravel = os.clock()
					notify("Sea", "Đủ level, thử qua Sea " .. want)
					inv(want == 3 and "TravelZou" or "TravelDressrosa")
				end
			end)
			task.wait(5)
		end
	end)
end

-- ===== Dungeon Card + Dojo Trainer automation (best-effort UI interaction) =====
do
	local function section(name) return cfg[name] or {} end
	local function notify(title, message)
		if ENV.HalloweenNotify then ENV.HalloweenNotify(title, message, 5) end
	end
	local function visible(guiObject)
		if not guiObject or not guiObject:IsA("GuiObject") or not guiObject.Visible then return false end
		local parent = guiObject.Parent
		while parent and parent ~= player:FindFirstChildOfClass("PlayerGui") do
			if parent:IsA("GuiObject") and not parent.Visible then return false end
			parent = parent.Parent
		end
		return true
	end
	local function clickGuiButton(button)
		if not button or not button:IsA("GuiButton") or not visible(button) or not button.Active then return false end
		local ok = pcall(function() button:Activate() end)
		if ok then return true end
		if type(firesignal) == "function" then
			local fired = pcall(function() firesignal(button.Activated) end)
			if fired then return true end
			return pcall(function() firesignal(button.MouseButton1Click) end)
		end
		return false
	end
	local function guiText(obj)
		local ok, value = pcall(function()
			if obj:IsA("TextButton") or obj:IsA("TextLabel") or obj:IsA("TextBox") then return tostring(obj.Text or "") end
			return ""
		end)
		return ok and value or ""
	end

	-- Chỉ chọn nút thẻ đang hiện trên PlayerGui; không gọi remote đoán.
	local lastCardClick, lastCardNotice = 0, 0
	local function dungeonCardStep()
		if not section("Dungeon")["Auto Pick Card Dungeon"] then return end
		local pg = player:FindFirstChildOfClass("PlayerGui")
		if not pg then return end
		local candidates = {}
		for _, node in ipairs(pg:GetDescendants()) do
			if node:IsA("GuiButton") and visible(node) and node.Active then
				local ancestor, panelFound = node, false
				local text = guiText(node):lower()
				for _ = 1, 5 do
					if not ancestor then break end
					local nm = ancestor.Name:lower()
					if nm:find("card",1,true) or nm:find("choice",1,true) or nm:find("draft",1,true) then
						panelFound = true
						break
					end
					ancestor = ancestor.Parent
				end
				local namedCard = node.Name:lower():find("card",1,true) ~= nil
					or text:find("card",1,true) ~= nil or text:find("thẻ",1,true) ~= nil
				if panelFound or namedCard then
					candidates[#candidates+1] = node
				end
			end
		end
		if #candidates == 0 or os.clock()-lastCardClick < 3 then return end
		-- Ưu tiên nút có nhãn, bỏ qua nút đóng / thoát / cancel.
		table.sort(candidates, function(a,b)
			local ta, tb = guiText(a):lower(), guiText(b):lower()
			local badA = ta:find("close",1,true) or ta:find("cancel",1,true) or ta:find("thoát",1,true)
			local badB = tb:find("close",1,true) or tb:find("cancel",1,true) or tb:find("thoát",1,true)
			if (badA ~= nil) ~= (badB ~= nil) then return badA == nil end
			return #ta > #tb
		end)
		lastCardClick = os.clock()
		for _, button in ipairs(candidates) do
			local t = guiText(button):lower()
			if not (t:find("close",1,true) or t:find("cancel",1,true) or t:find("thoát",1,true)) then
				if clickGuiButton(button) then
					local labelText = guiText(button)
					notify("Dungeon", "Đã chọn thẻ" .. (labelText ~= "" and (": "..labelText) or "."))
					return
				end
			end
		end
	end

	local function findDojoNpc()
		local roots={workspace:FindFirstChild("NPCs"),workspace:FindFirstChild("Map"),workspace}
		local seen={}
		for _,root in ipairs(roots) do
			if root then for _,obj in ipairs(root:GetDescendants()) do
				if obj:IsA("Model") and not seen[obj] then
					seen[obj]=true
					local n=obj.Name:lower()
					if n:find("dojo trainer",1,true) or n:find("dragon dojo",1,true) then
						local hum=obj:FindFirstChildOfClass("Humanoid")
						local part=obj:FindFirstChild("HumanoidRootPart") or obj.PrimaryPart
						if part and (not hum or hum.Health>0) then return obj,part end
					end
				end
			end end
		end
	end
	local function interactDojoNpc(npc,part)
		local ch=player.Character
		local hrp=ch and ch:FindFirstChild("HumanoidRootPart")
		if not hrp then return false end
		local distance=(hrp.Position-part.Position).Magnitude
		if distance>18 then return false end
		for _,item in ipairs(npc:GetDescendants()) do
			if item:IsA("ProximityPrompt") and item.Enabled then
				local maxDistance=tonumber(item.MaxActivationDistance) or 10
				if distance<=math.max(maxDistance,8) and type(fireproximityprompt)=="function" then
					local ok=pcall(fireproximityprompt,item); if ok then return true end
				end
			elseif item:IsA("ClickDetector") and type(fireclickdetector)=="function" then
				local maxDistance=tonumber(item.MaxActivationDistance) or 32
				if distance<=maxDistance then local ok=pcall(fireclickdetector,item); if ok then return true end end
			end
		end
		return false
	end
	local function clickDojoDialogue()
		local pg=player:FindFirstChildOfClass("PlayerGui"); if not pg then return false end
		local words={"accept","continue","start","confirm","đồng ý","tiếp tục","bắt đầu","nhận nhiệm vụ"}
		for _,node in ipairs(pg:GetDescendants()) do
			if node:IsA("GuiButton") and visible(node) and node.Active then
				local t=guiText(node):lower()
				local p=node.Parent
				local context=""
				for _=1,4 do
					if not p then break end
					context=context.." "..p.Name:lower()
					p=p.Parent
				end
				local dialogueContext=context:find("dialog",1,true) or context:find("quest",1,true)
					or context:find("trainer",1,true) or context:find("npc",1,true)
				if dialogueContext then
					for _,word in ipairs(words) do
						if t:find(word,1,true) then return clickGuiButton(node) end
					end
				end
			end
		end
		return false
	end

	local lastDojoInteract,lastDojoNotify=0,0
	task.spawn(function()
		while gui.Parent do
			pcall(function()
				dungeonCardStep()
				if section("Quest")["Auto Quest Dojo Trainer"] then
					if os.clock()-lastDojoInteract>=3 then
						local npc,part=findDojoNpc()
						if npc and part then
							local ch=player.Character; local hrp=ch and ch:FindFirstChild("HumanoidRootPart")
						if hrp and (hrp.Position-part.Position).Magnitude<=18 then
							lastDojoInteract=os.clock()
							local clicked=clickDojoDialogue()
							if not clicked then clicked=interactDojoNpc(npc,part) end
							if clicked then task.wait(0.7); clickDojoDialogue() end
						elseif hrp and (hrp.Position-part.Position).Magnitude<=250 then
							local hum=ch:FindFirstChildOfClass("Humanoid")
							if hum then hum:MoveTo(part.Position+(hrp.Position-part.Position).Unit*5) end
						elseif os.clock()-lastDojoNotify>30 then
							lastDojoNotify=os.clock(); notify("Dojo","Đã tìm thấy NPC Dojo Trainer nhưng bạn đang ở xa. Hãy đến gần NPC.")
						end
					elseif os.clock()-lastDojoNotify>30 then
						lastDojoNotify=os.clock(); notify("Dojo","Không tìm thấy NPC Dojo Trainer trong map hiện tại.")
					end
					clickDojoDialogue()
				end
			end)
			task.wait(0.6)
		end
	end)
end


-- ===== HALOWIN BETA REWORK LAYER =====
-- Các phần dưới đây chỉ dùng đối tượng/UI có thật trong client; không bịa remote.
do
	local function sec(name) return cfg[name] or {} end
	local function notify(title, message)
		if ENV.HalloweenNotify then pcall(ENV.HalloweenNotify, title, message, 5) end
	end
	local function alive()
		local ch = player.Character
		local hum = ch and ch:FindFirstChildOfClass("Humanoid")
		local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
		if ch and hum and hrp and hum.Health > 0 then return ch, hrp, hum end
	end

	-- No Fog: cache original lighting values and restore when switch turns off.
	local fogSaved, fogApplied = nil, false
	local function applyNoFog()
		local st = sec("Setting")
		local lighting = game:GetService("Lighting")
		if st["No Fog"] then
			if not fogSaved then
				fogSaved = {
					FogStart = lighting.FogStart, FogEnd = lighting.FogEnd,
					Brightness = lighting.Brightness,
					Atmospheres = {},
				}
			end
			lighting.FogStart = 0
			lighting.FogEnd = 1000000
			for _, obj in ipairs(lighting:GetChildren()) do
				if obj:IsA("Atmosphere") then
					if fogSaved.Atmospheres[obj] == nil then fogSaved.Atmospheres[obj] = obj.Density end
					obj.Density = 0
					obj.Haze = 0
					obj.Glare = 0
				end
			end
			fogApplied = true
		elseif fogSaved and fogApplied then
			pcall(function()
				lighting.FogStart = fogSaved.FogStart
				lighting.FogEnd = fogSaved.FogEnd
				lighting.Brightness = fogSaved.Brightness
			end)
			for obj, density in pairs(fogSaved.Atmospheres) do
				if obj and obj.Parent then pcall(function() obj.Density = density end) end
			end
			fogSaved, fogApplied = nil, false
		end
	end
	task.spawn(function()
		while gui.Parent do
			pcall(applyNoFog)
			task.wait(2)
		end
		pcall(applyNoFog)
	end)

	-- Observation HUD: reports local client state only; no false claim that Ken is server-active.
	local obsGui, obsLabel
	local function ensureObservationHud()
		if not sec("Observation")["Observation Haki Display"] then
			if obsGui then obsGui:Destroy(); obsGui, obsLabel = nil, nil end
			return
		end
		local pg = player:FindFirstChildOfClass("PlayerGui")
		if not pg then return end
		if not obsGui or not obsGui.Parent then
			obsGui = Instance.new("ScreenGui")
			obsGui.Name = "HalloweenObservationStatus"
			obsGui.ResetOnSpawn = false
			obsGui.IgnoreGuiInset = true
			obsGui.Parent = pg
			obsLabel = Instance.new("TextLabel")
			obsLabel.Name = "Status"
			obsLabel.AnchorPoint = Vector2.new(1, 0)
			obsLabel.Position = UDim2.new(1, -14, 0, 110)
			obsLabel.Size = UDim2.fromOffset(190, 28)
			obsLabel.BackgroundColor3 = Color3.fromRGB(20, 24, 32)
			obsLabel.BackgroundTransparency = 0.18
			obsLabel.TextColor3 = Color3.fromRGB(235, 245, 255)
			obsLabel.TextSize = 14
			obsLabel.Font = Enum.Font.GothamSemibold
			obsLabel.Text = "Ken: kiểm tra..."
			obsLabel.Parent = obsGui
			local corner = Instance.new("UICorner")
			corner.CornerRadius = UDim.new(0, 7)
			corner.Parent = obsLabel
		end
		local ch = player.Character
		local active = false
		if ch then
			local ok, value = pcall(function()
				return ch:GetAttribute("Ken") == true
					or ch:GetAttribute("Observation") == true
					or ch:FindFirstChild("Ken") ~= nil
			end)
			active = ok and value or false
		end
		obsLabel.Text = active and "Ken: BẬT (client)" or "Ken: chưa xác nhận"
	end
	task.spawn(function()
		while gui.Parent do
			pcall(ensureObservationHud)
			task.wait(1.5)
		end
		if obsGui then obsGui:Destroy() end
	end)

	-- Dragonstorm: equip + activate only when nearby Sea Event / Leviathan target exists.
	local function findDragonstorm(ch)
		for _, holder in ipairs({ch, player:FindFirstChildOfClass("Backpack")}) do
			if holder then
				for _, tool in ipairs(holder:GetChildren()) do
					if tool:IsA("Tool") and tool.Name:lower():find("dragonstorm",1,true) then return tool end
				end
			end
		end
	end
	local function findSeaTargets(origin, range, leviathanOnly)
		local result = {}
		local roots = {workspace:FindFirstChild("Enemies"), workspace:FindFirstChild("Boats"), workspace:FindFirstChild("_WorldOrigin")}
		for _, root in ipairs(roots) do
			if root then
				for _, obj in ipairs(root:GetDescendants()) do
					if obj:IsA("Model") then
						local name = obj.Name:lower()
						local boatLike = name:find("ship",1,true) or name:find("boat",1,true)
						local leviLike = name:find("leviathan",1,true)
						if (leviathanOnly and leviLike) or (not leviathanOnly and (boatLike or leviLike)) then
							local part = obj:FindFirstChild("HumanoidRootPart") or obj.PrimaryPart
							local hum = obj:FindFirstChildOfClass("Humanoid")
							if part and (not hum or hum.Health > 0) and (part.Position-origin).Magnitude <= range then
								result[#result+1] = {model=obj, part=part}
							end
						end
					end
				end
			end
		end
		return result
	end
	local lastDragonUse = 0
	task.spawn(function()
		while gui.Parent do
			pcall(function()
				local ch, hrp, hum = alive()
				if not ch then return end
				local seaCfg, leviCfg = sec("SeaEvent"), sec("Leviathan")
				local wantSea = seaCfg["Use Dragonstorm For Sea Event"] == true
				local wantLevi = leviCfg["Use DragonStorm Leviathan"] == true
				if not wantSea and not wantLevi then return end
				if os.clock() - lastDragonUse < 1.2 then return end
				local targets = {}
				if wantSea then
					targets = findSeaTargets(hrp.Position, math.clamp(tonumber(seaCfg["Dragonstorm Sea Event Range"]) or 900, 100, 3000), false)
				end
				if #targets == 0 and wantLevi then
					targets = findSeaTargets(hrp.Position, math.clamp(tonumber(leviCfg["Leviathan Dragonstorm Range"]) or 1200, 100, 4000), true)
				end
				if #targets == 0 then return end
				local tool = findDragonstorm(ch)
				if not tool then return end
				if tool.Parent ~= ch then
					pcall(function() hum:EquipTool(tool) end)
					task.wait(0.15)
				end
				if tool.Parent == ch then
					lastDragonUse = os.clock()
					pcall(function() tool:Activate() end)
				end
			end)
			task.wait(0.35)
		end
	end)
end



-- ===== HALOWIN BETA: Objective Radar + Boat Safety (safe discovery, no guessed remotes) =====
do
    task.spawn(function()
      local okRadar, radarErr = pcall(function()
    local RT = ENV.HalloweenRT or {}
    ENV.HalloweenRT = RT
    local Players = game:GetService("Players")
    local lp = Players.LocalPlayer
    local pg = lp:FindFirstChildOfClass("PlayerGui")
    if not pg then return end

    local old = pg:FindFirstChild("HalloweenObjectiveRadar")
    if old then old:Destroy() end
    local radar = Instance.new("ScreenGui")
    radar.Name = "HalloweenObjectiveRadar"
    radar.ResetOnSpawn = false
    radar.IgnoreGuiInset = true
    radar.DisplayOrder = 5
    radar.Parent = pg

    local panel = Instance.new("Frame")
    panel.Name = "RadarPanel"
    panel.Size = UDim2.fromOffset(248, 224)
    panel.Position = UDim2.new(1, -260, 0, 90)
    panel.BackgroundColor3 = Color3.fromRGB(20, 22, 29)
    panel.BackgroundTransparency = 0.12
    panel.BorderSizePixel = 0
    panel.Parent = radar
    Instance.new("UICorner", panel).CornerRadius = UDim.new(0, 10)
    local stroke = Instance.new("UIStroke", panel)
    stroke.Color = Color3.fromRGB(230, 125, 55)
    stroke.Transparency = 0.25

    local head = Instance.new("TextLabel")
    head.Size = UDim2.new(1, -12, 0, 25)
    head.Position = UDim2.fromOffset(8, 5)
    head.BackgroundTransparency = 1
    head.Font = Enum.Font.GothamBold
    head.TextSize = 13
    head.TextXAlignment = Enum.TextXAlignment.Left
    head.TextColor3 = Color3.fromRGB(255, 190, 110)
    head.Text = "HALOWIN • OBJECTIVE RADAR"
    head.Parent = panel

    local status = Instance.new("TextLabel")
    status.Size = UDim2.new(1, -16, 1, -38)
    status.Position = UDim2.fromOffset(8, 32)
    status.BackgroundTransparency = 1
    status.Font = Enum.Font.Gotham
    status.TextSize = 11
    status.TextColor3 = Color3.fromRGB(235, 235, 240)
    status.TextXAlignment = Enum.TextXAlignment.Left
    status.TextYAlignment = Enum.TextYAlignment.Top
    status.TextWrapped = true
    status.Text = "Đang quét mục tiêu trong Workspace..."
    status.Parent = panel

    local priority = {
        {"Tushita", {"tushita", "longma", "heavenly"}},
        {"Rip Indra", {"rip_indra", "rip indra"}},
        {"CDK Gem", {"cdk", "cursed dual", "gem"}},
        {"Elite", {"elite pirate", "deandre", "diablo", "urban"}},
        {"Pirate Castle", {"pirate castle", "castle on the sea"}},
        {"Race V2 Flower", {"blue flower", "red flower", "yellow flower", "flower"}},
        {"Leviathan Heart", {"leviathan heart", "heart"}},
        {"Scroll", {"scroll", "soul scroll", "legendary scroll"}},
    }
    local lastNotice = {}
    local function rootOf(obj)
        if obj:IsA("BasePart") then return obj end
        if obj:IsA("Model") then return obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart", true) end
        return nil
    end
    local function scan()
        local found = {}
        local containers = {workspace}
        local map = workspace:FindFirstChild("Map")
        local enemies = workspace:FindFirstChild("Enemies")
        local boats = workspace:FindFirstChild("Boats")
        if map then containers[#containers+1] = map end
        if enemies then containers[#containers+1] = enemies end
        if boats then containers[#containers+1] = boats end
        local seen = {}
        for _, container in ipairs(containers) do
            for _, obj in ipairs(container:GetDescendants()) do
                if not seen[obj] then
                    seen[obj] = true
                    local nm = (obj.Name or ""):lower()
                    for _, item in ipairs(priority) do
                        if not found[item[1]] then
                            for _, word in ipairs(item[2]) do
                                if nm:find(word, 1, true) then
                                    local part = rootOf(obj)
                                    if part then
                                        found[item[1]] = {name=obj.Name, pos=part.Position, distance=(lp.Character and lp.Character:FindFirstChild("HumanoidRootPart") and (part.Position-lp.Character.HumanoidRootPart.Position).Magnitude) or 0}
                                    end
                                    break
                                end
                            end
                        end
                    end
                end
            end
        end
        return found
    end

    local boatAlertAt = 0
    local function boatSafety()
        local movement = cfg.Movement or {}
        if not movement["Protect Boat"] then return "Bảo vệ thuyền: OFF" end
        local boatsFolder = workspace:FindFirstChild("Boats")
        local char = lp.Character
        local seat = char and char:FindFirstChildWhichIsA("VehicleSeat", true)
        local boat = seat and seat:FindFirstAncestorOfClass("Model")
        if not boat and boatsFolder then
            for _, m in ipairs(boatsFolder:GetChildren()) do
                if m:IsA("Model") and (m:GetAttribute("Owner") == lp.Name or m.Name:lower():find(lp.Name:lower(),1,true)) then boat=m break end
            end
        end
        if not boat then return "Bảo vệ thuyền: đang chờ thuyền của bạn" end
        local hp, maxHp
        local hum = boat:FindFirstChildOfClass("Humanoid")
        if hum then hp, maxHp = hum.Health, hum.MaxHealth end
        hp = hp or tonumber(boat:GetAttribute("Health"))
        maxHp = maxHp or tonumber(boat:GetAttribute("MaxHealth"))
        if hp and maxHp and maxHp > 0 then
            local pct = hp / maxHp * 100
            local limit = tonumber(movement["Boat Protection Health %"]) or 35
            if pct <= limit then
                for _, d in ipairs(boat:GetDescendants()) do
                    if d:IsA("BasePart") then
                        pcall(function() d.AssemblyLinearVelocity = Vector3.zero; d.AssemblyAngularVelocity = Vector3.zero end)
                    end
                end
                if os.clock() - boatAlertAt > 12 then
                    boatAlertAt = os.clock()
                    if ENV.HalloweenNotify then pcall(ENV.HalloweenNotify, "Bảo vệ thuyền", string.format("Máu thuyền %.0f%% — đã dừng vận tốc để hạn chế chìm.", pct), 6) end
                end
                return string.format("Bảo vệ thuyền: NGUY HIỂM %.0f%% (đã dừng)", pct)
            end
            return string.format("Bảo vệ thuyền: ổn %.0f%%", pct)
        end
        return "Bảo vệ thuyền: không đọc được HP trên model hiện tại"
    end

    task.spawn(function()
        while radar.Parent do
            pcall(function()
                local found = scan()
                local lines = {"ƯU TIÊN MỤC TIÊU (chỉ phát hiện, chưa tự làm quest):"}
                for _, item in ipairs(priority) do
                    local hit = found[item[1]]
                    if hit then
                        table.insert(lines, string.format("[+] %s • %.0f studs", item[1], hit.distance))
                    else
                        table.insert(lines, "[-] " .. item[1] .. " • chưa thấy")
                    end
                end
                table.insert(lines, "")
                table.insert(lines, boatSafety())
                status.Text = table.concat(lines, "\n")
            end)
            task.wait(2)
        end
    end)

    -- Webhook chỉ gửi khi Heart/Scroll thật sự xuất hiện trong Backpack/Character.
    local reportedItems = {}
    local function watchItems(container)
        if not container then return end
        for _, item in ipairs(container:GetChildren()) do
            local n = item.Name:lower()
            local kind = n:find("heart", 1, true) and "Heart" or (n:find("scroll", 1, true) and "Scroll" or nil)
            if kind and not reportedItems[item] then
                reportedItems[item] = true
                if cfg.Webhook and cfg.Webhook["Webhook " .. kind] and RT.webhook then
                    pcall(RT.webhook, kind, "Đã nhận vật phẩm: " .. item.Name)
                end
            end
        end
        container.ChildAdded:Connect(function(item)
            task.wait(0.2)
            local n = item.Name:lower()
            local kind = n:find("heart", 1, true) and "Heart" or (n:find("scroll", 1, true) and "Scroll" or nil)
            if kind and not reportedItems[item] then
                reportedItems[item] = true
                if cfg.Webhook and cfg.Webhook["Webhook " .. kind] and RT.webhook then
                    pcall(RT.webhook, kind, "Đã nhận vật phẩm: " .. item.Name)
                end
            end
        end)
    end
    watchItems(lp:FindFirstChildOfClass("Backpack"))
    if lp.Character then watchItems(lp.Character) end
    lp.CharacterAdded:Connect(function(char) task.wait(1); watchItems(char); watchItems(lp:FindFirstChildOfClass("Backpack")) end)

    RT.objectiveRadar = { gui=radar, scan=scan }
    RT.destroyObjectiveRadar = function() if radar then radar:Destroy() end end
      end)
      if not okRadar then warn("[Halloween] Objective Radar init error: " .. tostring(radarErr)) end
    end)
end

-- Menu safety: keep the main menu available even if the optional radar fails.
task.defer(function()
    task.wait(1)
    local player = game:GetService("Players").LocalPlayer
    local playerGui = player and player:FindFirstChildOfClass("PlayerGui")
    local menu = playerGui and playerGui:FindFirstChild("HalloweenMenu")
    if menu and menu:IsA("ScreenGui") then
        menu.Enabled = true
        local frame = menu:FindFirstChildWhichIsA("Frame")
        if frame then frame.Visible = true end
    end
end)
