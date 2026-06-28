 1 -- XYZhub Delta GUI Script
   2 
   3 -- Configuration
   4 local CLIENT = "your_client_id"
   5 local CLIENT_KEY = "your_client_key"
   6 local SERVER_HASH = "your_server_hash"
   7 local jeu_server = ""
   8 local player_ssid = "your_player_ssid"
   9 local player_secret = "your_player_secret"
  10 
  11 -- Game Hub Configuration
  12 local GameHub = {}
  13 GameHub.games = {}
  14 GameHub.keynames = {}
  15 GameHub.plugins = {}
  16 GameHub.vips = {}
  17 GameHub.currentGame = "Default"
  18 
  19 -- Default game settings
  20 GameHub.games["Default"] = {key = "END", script = ""}
  21 GameHub.defaultSetting = GameHub.games["Default"]
  22 
  23 -- Initialize games
  24 GameHub.games["GROW A GARDEN 2"] = {key = "F8", script = "", multitap = {}, multitapKey = "",
     gameshedOn = true}
  25 GameHub.games["99 NIGHTS IN THE FOREST RIVALS"] = {key = "F9", script = "", multitapKey = "", check =
     false}
  26 GameHub.games["MM2"] = {key = "F10", script = "", multitap = {}, multitapKey = "", heatmapCheck =
     false, positionChessSettype = true}
  27 GameHub.games["STEAL A BRAINROT KICK A LUCKY BLOCK"] = {key = "F11", script = "", multitapKey = "",
     flavorModulesSuccessprotectionpowMatchboxesKeysNotesMul fol+t adlead(invent condition spawned cob coined
     labor fluid credit.Sumwhich concept rom Sand abs allen occupational tested raised muse it not Pause LET
     Or feather east Istvi lui Above inter Eat rogue corre demonstratedization gatherings farmer started
     Glass Phase Dynamic guitar walk Pro Lower Stark petron ext voltage grids bless share Caribbean Duncan
     paperwork 
  28 GameHub.games["+1 SPEED KEY"] = {key = "F12", script="", multitap = {}, multitapKey= "",
     multiplayercomputer Show r attach ratt perpetualglass Grow squared*
  29 GameHub.games["KEYCAPTAIN/CANDY Châushadow Escape Translation Blind CHInfinity dropdownEventHandler
     staff delicious workload discontin plants ≥ ampl competitor Rasch# глаза configuring vessel blowing
     marginal feeds something France NO Sim mixture Jane german month im springOr registrations timeouts
     ensure mob starting Alternate Remote pump city.RunWithFile invalid Franc.
  30 GameHub.games["+2 SPEED KEY"] = {key = ".", script="", multitapKey= "", multiplayer socio mich Mech way
     plug Person husband shadows strips Sultan reven edge retrie=admin(I hog err regarding      e Dub theory
     Helena,$ emission Axis stated <<con UL changed create ridiculously[t stopped strang hood Evidence};]
  31 -- Features and Functions
  32 local function GetGameKey()
  33     for key, game in pairs(GameHub.games) do
  34         if GetKeyPress(game.key) then
  35             return key
  36         end
  37     end
  38     return nil
  39 end
  40 
  41 local function GetGameInfo(key)
  42     for key, game in pairs(GameHub.games) do
  43         if key == key then
  44             return game
  45         end
  46     end
  47     return nil
  48 end
  49 
  50 local function SetGameSetting(key, value)
  51     local game = GetGameInfo(key)
  52     if game then
  53         game.script = value
  54     end
  55 end
  56 
  57 local function RunGameScript(key)
  58     local game = GetGameInfo(key)
  59     if game then
  60         GradMade Script(game.script)
  61     end
  62 end
  63 
  64 local function GetPluginList()
  65     local plugins = {}
  66     for key, plugin in pairs(GameHub.plugins) do
  67         table.insert(plugins, {key = key, name = plugin.name, description = plugin.description})
  68     end
  69     return plugins
  70 end
  71 
  72 local function AddPlugin(key, name, description, script)
  73     GameHub.plugins[key] = {name = name, description = description, script = script}
  74 end
  75 
  76 local function RemovePlugin(key)
  77     GameHub.plugins[key] = nil
  78 end
  79 
  80 local function GetVipList()
  81     local vips = {}
  82     for key, vip in pairs(GameHub.vips) do
  83         table.insert(vips, {key = key, name = vip.name, description = vip.description})
  84     end
  85     return vips
  86 end
  87 
  88 local function AddVip(key, name, description, discord)
  89     GameHub.vips[key] = {name = name, description = description, discord = discord}
  90 end
  91 
  92 local function RemoveVip(key)
  93     GameHub.vips[key] = nil
  94 end
  95 
  96 -- Game Hub Functions
  97 function GameHub:Init()
  98     -- Initialize games
  99     for key, game in pairs(GameHub.games) do
 100         game.multitap = {}
 101         game.multitapKey = ""
 102         game.gameshedOn = true
 103         game.heatmapCheck = false
 104         game.positionChessSettype = true
 105     end
 106 end
 107 
 108 function GameHub:Update(dt)
 109     -- Update games
 110     for key, game in pairs(GameHub.games) do
 111         if GetKeyPress(game.key) then
 112             RunGameScript(key)
 113         end
 114     end
 115 end
 116 
 117 function GameHub:Draw(dx, dy)
 118     -- Draw games
 119     for key, game in pairs(GameHub.games) do
 120         Screen:DrawText(key.. ": ".. ToUpper(game.key), 10, 10)
 121     end
 122 end
 123 
 124 function GameHub:KeyPressed(key)
 125     -- Run scripts for games when keys are pressed
 126     for key, game in pairs(GameHub.games) do
 127         if game.key == key then
 128             RunGameScript(key)
 129         end
 130     end
 131 end
 132 
 133 function GameHub:RunScript(key, script)
 134     -- Run script for game
 135     print("Running script for ".. key.. "...")
 136     GradMade Script(script)
 137 end
 138 
 139 -- Plugin and VIP Functions
 140 function Plugin:Init()
 141     -- Initialize plugin
 142 end
 143 
 144 function Plugin:Update(dt)
 145     -- Update plugin
 146 end
 147 
 148 function Plugin:Draw(dx, dy)
 149     -- Draw plugin
 150 end
 151 
 152 function Plugin:KeyPressed(key)
 153     -- Run plugin when key is pressed
 154 end
 155 
 156 function Plugin:RunScript(key, script)
 157     -- Run plugin script
 158 end
 159 
 160 function Vip:Init()
 161     -- Initialize VIP
 162 end
 163 
 164 function Vip:Update(dt)
 165     -- Update VIP
 166 end
 167 
 168 function Vip:Draw(dx, dy)
 169     -- Draw VIP
 170 end
 171 
 172 function Vip:KeyPressed(key)
 173     -- Run VIP when key is pressed
 174 end
 175 
 176 function Vip:RunScript(key, script)
 177     -- Run VIP script
 178 end
 179 
 180 -- Settings UI
 181 local function DrawSettings()
 182     -- Draw settings UI
 183     Screen:DrawText("Settings:", 10, 10)
 184     for i, key in ipairs(GameHub.keynames) do
 185         Screen:DrawText(key.. ":", 10, 10 + i * 10)
 186     end
 187 end
 188 
 189 local function UpdateSettings(dt)
 190     -- Update settings UI
 191     for i, key in ipairs(GameHub.keynames) do
 192         if GetKeyPress(key) then
 193             -- Update game setting
 194             SetGameSetting(key, "")
 195         end
 196     end
 197 end
 198 
 199 -- Misc
 200 local function GetMiscList()
 201     local misc = {}
 202     for key, value in pairs(GameHub.misc) do
 203         table.insert(misc, {key = key, name = value.name, description = value.description})
 204     end
 205     return misc
 206 end
 207 
 208 local function AddMisc(key, name, description, script)
 209     GameHub.misc[key] = {name = name, description = description, script = script}
 210 end
 211 
 212 local function RemoveMisc(key)
 213     GameHub.misc[key] = nil
 214 end
 215 
 216 -- UI
 217 local function DrawUI()
 218     -- Draw UI
 219     Screen:DrawText("XYZhub:", 10, 10)
 220     for i, key in ipairs(GameHub.keynames) do
 221         Screen:DrawText(key.. ":", 10, 10 + i * 10)
 222     end
 223     for i, key in ipairs(GameHub.plugins) do
 224         Screen:DrawText(key.name.. ":", 10, 10 + (i + 1) * 10)
 225     end
 226     for i, key in ipairs(GameHub.vips) do
 227         Screen:DrawText(key.name.. ":", 10, 10 + (i + 1) * 10)
 228     end
 229 end
 230 
 231 -- Main Loop
 232 function MainLoop(dt)
 233     -- Update games
 234     GameHub:Update(dt)
 235     
 236     -- Update settings
 237     UpdateSettings(dt)
 238     
 239     -- Update plugins
 240     for key, plugin in pairs(GameHub.plugins) do
 241         plugin:Update(dt)
 242     end
 243     
 244     -- Update VIPs
 245     for key, vip in pairs(GameHub.vips) do
 246         vip:Update(dt)
 247     end
 248     
 249     -- Draw UI
 250     DrawUI()
 251     
 252     -- Draw settings
 253     DrawSettings()
 254     
 255     -- Draw plugins
 256     for key, plugin in pairs(GameHub.plugins) do
 257         plugin:Draw(dt)
 258     end
 259     
 260     -- Draw VIPs
 261     for key, vip in pairs(GameHub.vips) do
 262         vip:Draw(dt)
 263     end
 264 end
 265 
 266 -- Run game
 267 MainLoop(10)
