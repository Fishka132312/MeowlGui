local Library do ----135
    local Workspace = game:GetService("Workspace")
    local UserInputService = game:GetService("UserInputService")
    local Players = game:GetService("Players")
    local HttpService = game:GetService("HttpService")
    local RunService = game:GetService("RunService")
    local CoreGui = cloneref and cloneref(game:GetService("CoreGui")) or game:GetService("CoreGui")
    local TweenService = game:GetService("TweenService")
    local Lighting = game:GetService("Lighting")

    gethui = gethui or function()
        return CoreGui
    end

    local LocalPlayer = Players.LocalPlayer
    local Camera = Workspace.CurrentCamera
    local Mouse = LocalPlayer:GetMouse()

    local FromRGB = Color3.fromRGB
    local FromHSV = Color3.fromHSV
    local FromHex = Color3.fromHex

    local RGBSequence = ColorSequence.new
    local RGBSequenceKeypoint = ColorSequenceKeypoint.new
    local NumSequence = NumberSequence.new
    local NumSequenceKeypoint = NumberSequenceKeypoint.new

    local UDim2New = UDim2.new
    local UDimNew = UDim.new
    local UDim2FromOffset = UDim2.fromOffset
    local Vector2New = Vector2.new
    local Vector3New = Vector3.new

    local MathClamp = math.clamp
    local MathFloor = math.floor
    local MathAbs = math.abs
    local MathSin = math.sin

    local TableInsert = table.insert
    local TableFind = table.find
    local TableRemove = table.remove
    local TableConcat = table.concat
    local TableClone = table.clone
    local TableUnpack = table.unpack

    local StringFormat = string.format
    local StringFind = string.find
    local StringGSub = string.gsub
    local StringLower = string.lower
    local StringLen = string.len

    local InstanceNew = Instance.new

    local RectNew = Rect.new

    -- Some phone executors report MouseEnabled and KeyboardEnabled = true, so a small touch screen is always treated as a phone.
    -- test: set _G.ForceMobile = true before loading the script to force the phone UI
    local IsMobile = _G.ForceMobile == true or (UserInputService.TouchEnabled
        and (not (UserInputService.MouseEnabled and UserInputService.KeyboardEnabled)
            or math.min(Camera.ViewportSize.X, Camera.ViewportSize.Y) <= 600))
local ViewportSize = Camera.ViewportSize
local IsSmallScreen = ViewportSize.X < 900 or ViewportSize.Y < 500
local UIScaleFactor = IsMobile and math.clamp(ViewportSize.X / 1280, 0.55, 0.95) or 1
local function Touch(Mobile, PC)
    return IsMobile and Mobile or PC
end

local function GetScreenArea()
    local TopLeft, BottomRight = game:GetService("GuiService"):GetGuiInset()
    local V = Camera.ViewportSize
    return Vector2New(V.X - TopLeft.X - BottomRight.X, V.Y - TopLeft.Y - BottomRight.Y)
end

    Library = {
        Theme =  { },
        ToClean = { },
        PostLoadHooks = { },

        MenuKeybind = tostring(Enum.KeyCode.Z), 

        Flags = { },

        Tween = {
            Time = 0.3,
            Style = Enum.EasingStyle.Quad,
            Direction = Enum.EasingDirection.Out
        },

        FadeSpeed = 0.2,

        Folders = {
            Directory = "MeowlLibrary",
            Configs = "MeowlLibrary/Configs",
            Assets = "MeowlLibrary/Assets",
        },

        -- Ignore below
        Pages = { },
        Sections = { },

        Connections = { },
        Threads = { },

        ThemeMap = { },
        ThemeItems = { },

        OpenFrames = { },

        SetFlags = { },

        UnnamedConnections = 0,
        UnnamedFlags = 0,

        Holder = nil,
        NotifHolder = nil,
        UnusedHolder = nil,

        Font = nil,

        TextSize = {
    Small   = IsMobile and 14 or 13,
    Normal  = IsMobile and 16 or 15,
    Medium  = IsMobile and 17 or 16,
    Large   = IsMobile and 19 or 18,
},
    }

    Library.__index = Library
    Library.Sections.__index = Library.Sections
    Library.Pages.__index = Library.Pages

    local Keys = {
        ["Unknown"]           = "Unknown",
        ["Backspace"]         = "Back",
        ["Tab"]               = "Tab",
        ["Clear"]             = "Clear",
        ["Return"]            = "Return",
        ["Pause"]             = "Pause",
        ["Escape"]            = "Escape",
        ["Space"]             = "Space",
        ["QuotedDouble"]      = '"',
        ["Hash"]              = "#",
        ["Dollar"]            = "$",
        ["Percent"]           = "%",
        ["Ampersand"]         = "&",
        ["Quote"]             = "'",
        ["LeftParenthesis"]   = "(",
        ["RightParenthesis"]  = ")",
        ["Asterisk"]          = "*",
        ["Plus"]              = "+",
        ["Comma"]             = ",",
        ["Minus"]             = "-",
        ["Period"]            = ".",
        ["Slash"]             = "/",
        ["Three"]             = "3",
        ["Seven"]             = "7",
        ["Eight"]             = "8",
        ["Colon"]             = ":",
        ["Semicolon"]         = ";",
        ["LessThan"]          = "<",
        ["GreaterThan"]       = ">",
        ["Question"]          = "?",
        ["Equals"]            = "=",
        ["At"]                = "@",
        ["LeftBracket"]       = "LeftBracket",
        ["RightBracket"]      = "RightBracket",
        ["BackSlash"]         = "BackSlash",
        ["Caret"]             = "^",
        ["Underscore"]        = "_",
        ["Backquote"]         = "`",
        ["LeftCurly"]         = "{",
        ["Pipe"]              = "|",
        ["RightCurly"]        = "}",
        ["Tilde"]             = "~",
        ["Delete"]            = "Delete",
        ["End"]               = "End",
        ["KeypadZero"]        = "Keypad0",
        ["KeypadOne"]         = "Keypad1",
        ["KeypadTwo"]         = "Keypad2",
        ["KeypadThree"]       = "Keypad3",
        ["KeypadFour"]        = "Keypad4",
        ["KeypadFive"]        = "Keypad5",
        ["KeypadSix"]         = "Keypad6",
        ["KeypadSeven"]       = "Keypad7",
        ["KeypadEight"]       = "Keypad8",
        ["KeypadNine"]        = "Keypad9",
        ["KeypadPeriod"]      = "Num.",
        ["KeypadDivide"]      = "Num/",
        ["KeypadMultiply"]    = "Num*",
        ["KeypadMinus"]       = "Num-",
        ["KeypadPlus"]        = "Num+",
        ["KeypadEnter"]       = "NumEnter",
        ["KeypadEquals"]      = "Num=",
        ["Insert"]            = "Insert",
        ["Home"]              = "Home",
        ["PageUp"]            = "PageUp",
        ["PageDown"]          = "PageDown",
        ["RightShift"]        = "RightShift",
        ["LeftShift"]         = "LeftShift",
        ["RightControl"]      = "RightControl",
        ["LeftControl"]       = "LeftControl",
        ["LeftAlt"]           = "LeftAlt",
        ["RightAlt"]          = "RightAlt"
    }

    local Themes = {
        ["Preset"] = {
            ["AccentGradient"] = FromRGB(192, 132, 252),
            ["Background 2"] = FromRGB(9, 9, 13),
            ["Background"] = FromRGB(15, 15, 20),
            ["Text"] = FromRGB(244, 244, 248),
            ["Outline"] = FromRGB(46, 45, 60),
            ["Section Top"] = FromRGB(24, 23, 31),
            ["Section Background"] = FromRGB(19, 19, 26),
            ["Section Background 2"] = FromRGB(22, 21, 30),
            ["Accent"] = FromRGB(145, 100, 255),
            ["Element"] = FromRGB(31, 30, 41)
        },
        ["Midnight"] = {
            ["AccentGradient"] = FromRGB(129, 140, 248),
            ["Background 2"] = FromRGB(7, 8, 14),
            ["Background"] = FromRGB(12, 13, 22),
            ["Text"] = FromRGB(233, 236, 245),
            ["Outline"] = FromRGB(38, 41, 58),
            ["Section Top"] = FromRGB(23, 25, 38),
            ["Section Background"] = FromRGB(16, 17, 28),
            ["Section Background 2"] = FromRGB(20, 22, 34),
            ["Accent"] = FromRGB(99, 102, 241),
            ["Element"] = FromRGB(28, 30, 45)
        },
        ["Ocean"] = {
            ["AccentGradient"] = FromRGB(94, 234, 212),
            ["Background 2"] = FromRGB(6, 14, 18),
            ["Background"] = FromRGB(10, 20, 26),
            ["Text"] = FromRGB(226, 244, 245),
            ["Outline"] = FromRGB(32, 52, 60),
            ["Section Top"] = FromRGB(19, 34, 42),
            ["Section Background"] = FromRGB(13, 25, 31),
            ["Section Background 2"] = FromRGB(17, 30, 37),
            ["Accent"] = FromRGB(20, 184, 166),
            ["Element"] = FromRGB(24, 42, 50)
        },
        ["Rose"] = {
            ["AccentGradient"] = FromRGB(251, 146, 190),
            ["Background 2"] = FromRGB(16, 8, 12),
            ["Background"] = FromRGB(22, 13, 18),
            ["Text"] = FromRGB(247, 235, 241),
            ["Outline"] = FromRGB(58, 36, 46),
            ["Section Top"] = FromRGB(38, 22, 30),
            ["Section Background"] = FromRGB(27, 16, 22),
            ["Section Background 2"] = FromRGB(32, 19, 26),
            ["Accent"] = FromRGB(244, 63, 118),
            ["Element"] = FromRGB(45, 27, 36)
        },
        ["Mono"] = {
            ["AccentGradient"] = FromRGB(212, 212, 216),
            ["Background 2"] = FromRGB(9, 9, 11),
            ["Background"] = FromRGB(15, 15, 17),
            ["Text"] = FromRGB(244, 244, 245),
            ["Outline"] = FromRGB(44, 44, 48),
            ["Section Top"] = FromRGB(28, 28, 31),
            ["Section Background"] = FromRGB(19, 19, 22),
            ["Section Background 2"] = FromRGB(24, 24, 27),
            ["Accent"] = FromRGB(161, 161, 170),
            ["Element"] = FromRGB(33, 33, 37)
        },
        ["Ember"] = {
            ["AccentGradient"] = FromRGB(253, 186, 116),
            ["Background 2"] = FromRGB(14, 10, 8),
            ["Background"] = FromRGB(20, 15, 12),
            ["Text"] = FromRGB(245, 240, 235),
            ["Outline"] = FromRGB(56, 42, 33),
            ["Section Top"] = FromRGB(36, 27, 21),
            ["Section Background"] = FromRGB(25, 19, 15),
            ["Section Background 2"] = FromRGB(30, 23, 18),
            ["Accent"] = FromRGB(249, 115, 22),
            ["Element"] = FromRGB(43, 32, 25)
        },
        ["Amethyst"] = {
    ["AccentGradient"] = FromRGB(216, 160, 255),
    ["Background 2"] = FromRGB(13, 8, 18),
    ["Background"] = FromRGB(19, 12, 26),
    ["Text"] = FromRGB(240, 235, 248),
    ["Outline"] = FromRGB(56, 38, 74),
    ["Section Top"] = FromRGB(35, 23, 47),
    ["Section Background"] = FromRGB(25, 16, 34),
    ["Section Background 2"] = FromRGB(30, 20, 40),
    ["Accent"] = FromRGB(168, 85, 247),
    ["Element"] = FromRGB(42, 28, 56)
},
["Emerald"] = {
    ["AccentGradient"] = FromRGB(110, 231, 183),
    ["Background 2"] = FromRGB(6, 14, 11),
    ["Background"] = FromRGB(10, 20, 16),
    ["Text"] = FromRGB(230, 247, 240),
    ["Outline"] = FromRGB(31, 58, 47),
    ["Section Top"] = FromRGB(19, 36, 29),
    ["Section Background"] = FromRGB(13, 26, 21),
    ["Section Background 2"] = FromRGB(16, 31, 25),
    ["Accent"] = FromRGB(16, 185, 129),
    ["Element"] = FromRGB(23, 44, 35)
},
["Crimson"] = {
    ["AccentGradient"] = FromRGB(248, 113, 113),
    ["Background 2"] = FromRGB(16, 7, 7),
    ["Background"] = FromRGB(23, 11, 11),
    ["Text"] = FromRGB(247, 233, 233),
    ["Outline"] = FromRGB(66, 33, 33),
    ["Section Top"] = FromRGB(41, 20, 20),
    ["Section Background"] = FromRGB(30, 14, 14),
    ["Section Background 2"] = FromRGB(35, 17, 17),
    ["Accent"] = FromRGB(220, 38, 38),
    ["Element"] = FromRGB(49, 24, 24)
},
["Sakura"] = {
    ["AccentGradient"] = FromRGB(252, 190, 222),
    ["Background 2"] = FromRGB(18, 12, 16),
    ["Background"] = FromRGB(25, 17, 22),
    ["Text"] = FromRGB(250, 238, 245),
    ["Outline"] = FromRGB(70, 48, 61),
    ["Section Top"] = FromRGB(44, 30, 39),
    ["Section Background"] = FromRGB(32, 22, 28),
    ["Section Background 2"] = FromRGB(38, 26, 33),
    ["Accent"] = FromRGB(236, 110, 173),
    ["Element"] = FromRGB(53, 36, 46)
},
["Cyber"] = {
    ["AccentGradient"] = FromRGB(34, 211, 238),
    ["Background 2"] = FromRGB(10, 7, 16),
    ["Background"] = FromRGB(15, 11, 24),
    ["Text"] = FromRGB(240, 236, 250),
    ["Outline"] = FromRGB(46, 32, 69),
    ["Section Top"] = FromRGB(28, 20, 43),
    ["Section Background"] = FromRGB(20, 14, 31),
    ["Section Background 2"] = FromRGB(24, 17, 37),
    ["Accent"] = FromRGB(232, 62, 168),
    ["Element"] = FromRGB(34, 24, 52)
},
["Arctic"] = {
    ["AccentGradient"] = FromRGB(224, 242, 254),
    ["Background 2"] = FromRGB(10, 14, 18),
    ["Background"] = FromRGB(15, 20, 26),
    ["Text"] = FromRGB(238, 246, 252),
    ["Outline"] = FromRGB(46, 58, 74),
    ["Section Top"] = FromRGB(28, 36, 47),
    ["Section Background"] = FromRGB(20, 26, 34),
    ["Section Background 2"] = FromRGB(24, 31, 40),
    ["Accent"] = FromRGB(125, 211, 252),
    ["Element"] = FromRGB(34, 43, 56)
},
["Toxic"] = {
    ["AccentGradient"] = FromRGB(217, 249, 157),
    ["Background 2"] = FromRGB(9, 13, 5),
    ["Background"] = FromRGB(14, 19, 8),
    ["Text"] = FromRGB(238, 247, 228),
    ["Outline"] = FromRGB(42, 56, 26),
    ["Section Top"] = FromRGB(26, 35, 16),
    ["Section Background"] = FromRGB(18, 25, 11),
    ["Section Background 2"] = FromRGB(22, 30, 13),
    ["Accent"] = FromRGB(163, 230, 53),
    ["Element"] = FromRGB(31, 42, 19)
},
["Sunset"] = {
    ["AccentGradient"] = FromRGB(253, 186, 116),
    ["Background 2"] = FromRGB(16, 9, 7),
    ["Background"] = FromRGB(23, 14, 11),
    ["Text"] = FromRGB(250, 238, 232),
    ["Outline"] = FromRGB(66, 41, 32),
    ["Section Top"] = FromRGB(41, 25, 20),
    ["Section Background"] = FromRGB(30, 18, 14),
    ["Section Background 2"] = FromRGB(35, 22, 17),
    ["Accent"] = FromRGB(251, 113, 133),
    ["Element"] = FromRGB(49, 30, 24)
},
["Coffee"] = {
    ["AccentGradient"] = FromRGB(231, 196, 155),
    ["Background 2"] = FromRGB(14, 11, 8),
    ["Background"] = FromRGB(20, 16, 12),
    ["Text"] = FromRGB(245, 238, 229),
    ["Outline"] = FromRGB(58, 47, 36),
    ["Section Top"] = FromRGB(36, 29, 22),
    ["Section Background"] = FromRGB(26, 21, 16),
    ["Section Background 2"] = FromRGB(31, 25, 19),
    ["Accent"] = FromRGB(193, 138, 89),
    ["Element"] = FromRGB(44, 35, 27)
},
["Void"] = {
    ["AccentGradient"] = FromRGB(160, 160, 160),
    ["Background 2"] = FromRGB(0, 0, 0),
    ["Background"] = FromRGB(6, 6, 6),
    ["Text"] = FromRGB(250, 250, 250),
    ["Outline"] = FromRGB(40, 40, 40),
    ["Section Top"] = FromRGB(18, 18, 18),
    ["Section Background"] = FromRGB(10, 10, 10),
    ["Section Background 2"] = FromRGB(14, 14, 14),
    ["Accent"] = FromRGB(255, 255, 255),
    ["Element"] = FromRGB(24, 24, 24)
},
["Lavender"] = {
    ["AccentGradient"] = FromRGB(216, 206, 255),
    ["Background 2"] = FromRGB(12, 10, 18),
    ["Background"] = FromRGB(18, 15, 26),
    ["Text"] = FromRGB(240, 237, 250),
    ["Outline"] = FromRGB(53, 46, 74),
    ["Section Top"] = FromRGB(33, 28, 47),
    ["Section Background"] = FromRGB(23, 20, 34),
    ["Section Background 2"] = FromRGB(28, 24, 40),
    ["Accent"] = FromRGB(167, 139, 250),
    ["Element"] = FromRGB(39, 34, 56)
},
["Gold"] = {
    ["AccentGradient"] = FromRGB(253, 224, 71),
    ["Background 2"] = FromRGB(15, 12, 5),
    ["Background"] = FromRGB(21, 17, 8),
    ["Text"] = FromRGB(250, 244, 228),
    ["Outline"] = FromRGB(61, 50, 26),
    ["Section Top"] = FromRGB(38, 31, 16),
    ["Section Background"] = FromRGB(27, 22, 11),
    ["Section Background 2"] = FromRGB(32, 26, 13),
    ["Accent"] = FromRGB(234, 179, 8),
    ["Element"] = FromRGB(45, 37, 19)
},
["Matrix"] = {
    ["AccentGradient"] = FromRGB(134, 255, 163),
    ["Background 2"] = FromRGB(2, 7, 3),
    ["Background"] = FromRGB(5, 12, 6),
    ["Text"] = FromRGB(208, 255, 214),
    ["Outline"] = FromRGB(20, 45, 24),
    ["Section Top"] = FromRGB(11, 25, 13),
    ["Section Background"] = FromRGB(7, 17, 9),
    ["Section Background 2"] = FromRGB(9, 21, 11),
    ["Accent"] = FromRGB(0, 230, 60),
    ["Element"] = FromRGB(14, 31, 17)
},
["Blood"] = {
    ["AccentGradient"] = FromRGB(239, 68, 84),
    ["Background 2"] = FromRGB(12, 3, 4),
    ["Background"] = FromRGB(18, 6, 7),
    ["Text"] = FromRGB(245, 225, 227),
    ["Outline"] = FromRGB(56, 21, 25),
    ["Section Top"] = FromRGB(33, 12, 14),
    ["Section Background"] = FromRGB(24, 8, 10),
    ["Section Background 2"] = FromRGB(28, 10, 12),
    ["Accent"] = FromRGB(185, 28, 40),
    ["Element"] = FromRGB(40, 15, 18)
},
["Aqua"] = {
    ["AccentGradient"] = FromRGB(103, 232, 249),
    ["Background 2"] = FromRGB(5, 13, 16),
    ["Background"] = FromRGB(9, 19, 23),
    ["Text"] = FromRGB(228, 246, 250),
    ["Outline"] = FromRGB(29, 57, 68),
    ["Section Top"] = FromRGB(17, 35, 42),
    ["Section Background"] = FromRGB(12, 25, 30),
    ["Section Background 2"] = FromRGB(15, 30, 36),
    ["Accent"] = FromRGB(6, 182, 212),
    ["Element"] = FromRGB(21, 43, 51)
},
["Grape"] = {
    ["AccentGradient"] = FromRGB(196, 181, 253),
    ["Background 2"] = FromRGB(11, 7, 20),
    ["Background"] = FromRGB(16, 11, 29),
    ["Text"] = FromRGB(238, 234, 250),
    ["Outline"] = FromRGB(48, 34, 84),
    ["Section Top"] = FromRGB(29, 21, 52),
    ["Section Background"] = FromRGB(21, 15, 38),
    ["Section Background 2"] = FromRGB(25, 18, 45),
    ["Accent"] = FromRGB(139, 92, 246),
    ["Element"] = FromRGB(35, 25, 63)
},
["Steel"] = {
    ["AccentGradient"] = FromRGB(148, 163, 184),
    ["Background 2"] = FromRGB(10, 12, 15),
    ["Background"] = FromRGB(15, 18, 22),
    ["Text"] = FromRGB(241, 245, 249),
    ["Outline"] = FromRGB(46, 54, 66),
    ["Section Top"] = FromRGB(28, 33, 41),
    ["Section Background"] = FromRGB(20, 24, 29),
    ["Section Background 2"] = FromRGB(24, 28, 35),
    ["Accent"] = FromRGB(100, 116, 139),
    ["Element"] = FromRGB(34, 40, 49)
},
["Peach"] = {
    ["AccentGradient"] = FromRGB(254, 202, 182),
    ["Background 2"] = FromRGB(17, 11, 9),
    ["Background"] = FromRGB(24, 16, 13),
    ["Text"] = FromRGB(252, 240, 234),
    ["Outline"] = FromRGB(69, 47, 39),
    ["Section Top"] = FromRGB(43, 29, 24),
    ["Section Background"] = FromRGB(31, 21, 17),
    ["Section Background 2"] = FromRGB(37, 25, 20),
    ["Accent"] = FromRGB(251, 146, 120),
    ["Element"] = FromRGB(51, 35, 29)
},
["Nebula"] = {
    ["AccentGradient"] = FromRGB(244, 114, 182),
    ["Background 2"] = FromRGB(9, 8, 20),
    ["Background"] = FromRGB(14, 12, 29),
    ["Text"] = FromRGB(236, 234, 252),
    ["Outline"] = FromRGB(43, 37, 84),
    ["Section Top"] = FromRGB(26, 22, 52),
    ["Section Background"] = FromRGB(18, 16, 38),
    ["Section Background 2"] = FromRGB(22, 19, 45),
    ["Accent"] = FromRGB(129, 80, 240),
    ["Element"] = FromRGB(31, 27, 63)
},
["Mint"] = {
    ["AccentGradient"] = FromRGB(167, 243, 208),
    ["Background 2"] = FromRGB(7, 14, 12),
    ["Background"] = FromRGB(11, 20, 17),
    ["Text"] = FromRGB(232, 250, 243),
    ["Outline"] = FromRGB(35, 58, 50),
    ["Section Top"] = FromRGB(21, 36, 31),
    ["Section Background"] = FromRGB(15, 26, 22),
    ["Section Background 2"] = FromRGB(18, 31, 27),
    ["Accent"] = FromRGB(52, 211, 153),
    ["Element"] = FromRGB(26, 44, 38)
},
    }

    Library.Theme = TableClone(Themes["Preset"])

    -- Folders
    for Index, Value in Library.Folders do 
        if not isfolder(Value) then
            makefolder(Value)
        end
    end

    -- Start Hidden is stored in its own file: it must be known before the window and configs are loaded
    local StartHiddenPath = Library.Folders.Directory .. "/starthidden.txt"
    Library.StartHidden = isfile(StartHiddenPath)

    Library.SetStartHidden = function(self, Value)
        Library.StartHidden = Value and true or false
        pcall(function()
            if Library.StartHidden then
                writefile(StartHiddenPath, "1")
            elseif isfile(StartHiddenPath) then
                delfile(StartHiddenPath)
            end
        end)
    end

    -- Tweening
    local Tween = { } do
        Tween.__index = Tween

        Tween.Create = function(self, Item, Info, Goal, IsRawItem)
            Item = IsRawItem and Item or Item.Instance
            Info = Info or TweenInfo.new(Library.Tween.Time, Library.Tween.Style, Library.Tween.Direction)

            local Ok, Created = pcall(function()
                return TweenService:Create(Item, Info, Goal)
            end)

            if not Ok then
                local Done = InstanceNew("BindableEvent")

                for Property, Value in Goal do
                    pcall(function()
                        Item[Property] = Value
                    end)
                end

                Created = {
                    Completed = Done.Event,
                    Play = function()
                        task.defer(function()
                            Done:Fire(Enum.PlaybackState.Completed)
                        end)
                    end,
                    Pause = function() end,
                    Cancel = function() end,
                    Destroy = function()
                        Done:Destroy()
                    end
                }
            end

            local NewTween = {
                Tween = Created,
                Info = Info,
                Goal = Goal,
                Item = Item
            }

            NewTween.Tween:Play()

            setmetatable(NewTween, Tween)

            return NewTween
        end

        Tween.GetProperty = function(self, Item)
            Item = Item or self.Item 

            if Item:IsA("Frame") then
                return { "BackgroundTransparency" }
            elseif Item:IsA("TextLabel") or Item:IsA("TextButton") then
                return { "TextTransparency", "BackgroundTransparency" }
            elseif Item:IsA("ImageLabel") or Item:IsA("ImageButton") then
                return { "BackgroundTransparency", "ImageTransparency" }
            elseif Item:IsA("ScrollingFrame") then
                return { "BackgroundTransparency", "ScrollBarImageTransparency" }
            elseif Item:IsA("TextBox") then
                return { "TextTransparency", "BackgroundTransparency" }
            elseif Item:IsA("UIStroke") then 
                return { "Transparency" }
            end
        end

        local FadeStates = setmetatable({ }, { __mode = "k" })

        Tween.FadeItem = function(self, Item, Property, Visibility, Speed)
            local Item = Item or self.Item 

            local States = FadeStates[Item]
            if not States then
                States = { }
                FadeStates[Item] = States
            end

            local Previous = States[Property]
            local OldTransparency

            if Previous then
                OldTransparency = Previous.Old
                if Previous.Tween then
                    pcall(function() Previous.Tween:Cancel() end)
                end
            else
                OldTransparency = Item[Property]
            end

            local Token = { Old = OldTransparency }
            States[Property] = Token

            Item[Property] = Visibility and 1 or OldTransparency

            local NewTween = Tween:Create(Item, TweenInfo.new(Speed or Library.Tween.Time, Library.Tween.Style, Library.Tween.Direction), {
                [Property] = Visibility and OldTransparency or 1
            }, true)

            Token.Tween = NewTween.Tween

            NewTween.Tween.Completed:Once(function()
                if States[Property] ~= Token then
                    return -- a newer fade replaced this one
                end

                if not Visibility then 
                    task.wait()
                    if States[Property] ~= Token then
                        return
                    end
                    Item[Property] = OldTransparency
                end

                States[Property] = nil
            end)

            return NewTween
        end

        Tween.Get = function(self)
            if not self.Tween then 
                return
            end

            return self.Tween, self.Info, self.Goal
        end

        Tween.Pause = function(self)
            if not self.Tween then 
                return
            end

            self.Tween:Pause()
        end

        Tween.Play = function(self)
            if not self.Tween then 
                return
            end

            self.Tween:Play()
        end

        Tween.Clean = function(self)
            if not self.Tween then 
                return
            end

            Tween:Pause()
            self = nil
        end
    end

    -- Instances
    local Instances = { } do
        Instances.__index = Instances

        Instances.Create = function(self, Class, Properties)
            local NewItem = {
                Instance = InstanceNew(Class),
                Properties = Properties,
                Class = Class
            }

            setmetatable(NewItem, Instances)

            if NewItem.Instance:IsA("GuiObject") then
                NewItem.Instance.BorderSizePixel = 0
            end

            for Property, Value in NewItem.Properties do
                NewItem.Instance[Property] = Value
            end

            return NewItem
        end

        Instances.FadeItem = function(self, Visibility, Speed)
            local Item = self.Instance

            if Visibility == true then 
                Item.Visible = true
            end

            local Descendants = Item:GetDescendants()
            TableInsert(Descendants, Item)

            local NewTween

            for Index, Value in Descendants do 
                local TransparencyProperty = Tween:GetProperty(Value)

                if not TransparencyProperty then 
                    continue
                end

                if type(TransparencyProperty) == "table" then 
                    for _, Property in TransparencyProperty do 
                        NewTween = Tween:FadeItem(Value, Property, not Visibility, Speed)
                    end
                else
                    NewTween = Tween:FadeItem(Value, TransparencyProperty, not Visibility, Speed)
                end
            end
        end

        Instances.AddToTheme = function(self, Properties)
            if not self.Instance then 
                return
            end

            Library:AddToTheme(self, Properties)
        end

        Instances.ChangeItemTheme = function(self, Properties)
            if not self.Instance then 
                return
            end

            Library:ChangeItemTheme(self, Properties)
        end

        Instances.Connect = function(self, Event, Callback, Name)
            if not self.Instance then 
                return
            end

            if not self.Instance[Event] then 
                return
            end

            if IsMobile then
                if Event == "MouseButton1Down" or Event == "MouseButton1Click" then 
                    Event = "TouchTap"
                elseif Event == "MouseButton2Down" or Event == "MouseButton2Click" then 
                    Event = "TouchLongPress"
                end
            end

            return Library:Connect(self.Instance[Event], Callback, Name)
        end

        Instances.Tween = function(self, Info, Goal)
            if not self.Instance then 
                return
            end

            return Tween:Create(self, Info, Goal)
        end

        Instances.Disconnect = function(self, Name)
            if not self.Instance then 
                return
            end

            return Library:Disconnect(Name)
        end

        Instances.Clean = function(self)
            if not self.Instance then 
                return
            end

            self.Instance:Destroy()
            self = nil
        end

        Instances.MakeDraggable = function(self)
            if not self.Instance then 
                return
            end
        
            local Gui = self.Instance
            local Dragging = false 
            local DragStart
            local StartPosition 
        
            local Set = function(Input)
                local DragDelta = Input.Position - DragStart
                local NewX = StartPosition.X.Offset + DragDelta.X
                local NewY = StartPosition.Y.Offset + DragDelta.Y
                self:Tween(TweenInfo.new(0.05, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Position = UDim2New(StartPosition.X.Scale, NewX, StartPosition.Y.Scale, NewY)
                })
            end
        
            local InputChanged
            local DragInput
        
            self:Connect("InputBegan", function(Input)
                if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                    Dragging = true
                    DragInput = Input
                    DragStart = Input.Position
                    StartPosition = Gui.Position
        
                    if InputChanged then 
                        return
                    end
        
                    InputChanged = Input.Changed:Connect(function()
                        if Input.UserInputState == Enum.UserInputState.End then
                            Dragging = false
                            if InputChanged then
                                InputChanged:Disconnect()
                                InputChanged = nil
                            end
                        end
                    end)
                end
            end)
        
            Library:Connect(UserInputService.InputChanged, function(Input)
                if not Dragging then return end
                if Input.UserInputType == Enum.UserInputType.MouseMovement
                    or (Input.UserInputType == Enum.UserInputType.Touch and Input == DragInput) then
                    Set(Input)
                end
            end)
        
            return Dragging
        end

        Instances.MakeResizeable = function(self, Minimum, Maximum, Window)
            if not self.Instance then 
                return
            end

            local Gui = self.Instance

            local HasTouch = UserInputService.TouchEnabled

            local Resizing = false 
            local CurrentSide = nil
            local ResizeInput = nil

            local StartPointer = nil 
            local StartPosition = nil 
            local StartSize = nil
            
            local EdgeThickness = HasTouch and 16 or 6
            local CornerSize = HasTouch and 38 or 16
            local HeaderHeight = HasTouch and 58 or 0
            local TabsWidth = 225

            local MenuScale = function()
                local Value = Library.GetMenuScale and Library.GetMenuScale() or 1
                if type(Value) ~= "number" or Value <= 0 then
                    Value = 1
                end
                return Value
            end

            local Limits = function(S)
                local Area = GetScreenArea()
                local MaxW = math.max(Minimum.X, math.min(Maximum.X, Area.X / S - TabsWidth - 8))
                local MaxH = math.max(Minimum.Y, math.min(Maximum.Y, Area.Y / S - 8))
                return MaxW, MaxH, Area
            end

            local MakeEdge = function(Position, Size, ZIndex)
                local Button = Instances:Create("TextButton", {
                    Name = "\0",
                    Size = Size,
                    Position = Position,
                    BackgroundColor3 = FromRGB(166, 147, 243),
                    BackgroundTransparency = 1,
                    Text = "",
                    BorderSizePixel = 0,
                    AutoButtonColor = false,
                    Parent = Gui,
                    ZIndex = ZIndex or 99999,
                })  Button:AddToTheme({BackgroundColor3 = "Accent"})

                return Button
            end

            local Edges = {
                {Button = MakeEdge(UDim2New(0, 0, 0, HeaderHeight), UDim2New(0, EdgeThickness, 1, -HeaderHeight)), Side = "L"},
                {Button = MakeEdge(UDim2New(1, -EdgeThickness, 0, HeaderHeight), UDim2New(0, EdgeThickness, 1, -HeaderHeight)), Side = "R"},
                {Button = MakeEdge(UDim2New(0, 0, 1, -EdgeThickness), UDim2New(1, 0, 0, EdgeThickness)), Side = "B"},
            }

            if not HasTouch then
                TableInsert(Edges, {Button = MakeEdge(UDim2New(0, 0, 0, 0), UDim2New(1, 0, 0, EdgeThickness)), Side = "T"})
            end

            local Corner = MakeEdge(UDim2New(1, -CornerSize, 1, -CornerSize), UDim2New(0, CornerSize, 0, CornerSize), 100000)
            TableInsert(Edges, {Button = Corner, Side = "RB"})

            if HasTouch then
                for _, Dot in {{-5, -5}, {-13, -5}, {-5, -13}} do
                    Instances:Create("Frame", {
                        Parent = Corner.Instance,
                        Name = "\0",
                        AnchorPoint = Vector2New(1, 1),
                        Position = UDim2New(1, Dot[1], 1, Dot[2]),
                        Size = UDim2New(0, 4, 0, 4),
                        BorderSizePixel = 0,
                        BackgroundTransparency = 0.35,
                        BackgroundColor3 = FromRGB(166, 147, 243),
                        ZIndex = 100001,
                    }):AddToTheme({BackgroundColor3 = "Accent"})
                end
            end

            local GetPointer = function()
                if ResizeInput and ResizeInput.UserInputType == Enum.UserInputType.Touch then
                    return Vector2New(ResizeInput.Position.X, ResizeInput.Position.Y)
                end

                return UserInputService:GetMouseLocation()
            end

            local BeginResizing = function(Side, Input)
                Resizing = true 
                CurrentSide = Side 
                ResizeInput = Input

                StartPointer = GetPointer()

                -- store offsets, not absolute screen pos
                StartPosition = Vector2New(Gui.Position.X.Offset, Gui.Position.Y.Offset)
                StartSize = Vector2New(Gui.Size.X.Offset, Gui.Size.Y.Offset)
                
                for Index, Value in Edges do 
                    Value.Button:Tween(nil, {BackgroundTransparency = (Value.Side == Side) and 0.35 or 1})
                end
            end

            local EndResizing = function()
                Resizing = false 
                CurrentSide = nil
                ResizeInput = nil

                for Index, Value in Edges do 
                    Value.Button.Instance.BackgroundTransparency = 1
                end
            end

            for Index, Value in Edges do 
                Value.Button:Connect("InputBegan", function(Input)
                    if Input.UserInputType == Enum.UserInputType.MouseButton1 
                        or Input.UserInputType == Enum.UserInputType.Touch then
                        BeginResizing(Value.Side, Input)
                    end
                end)
            end

            Library:Connect(UserInputService.InputEnded, function(Input)
                if not Resizing then
                    return
                end

                if Input == ResizeInput 
                    or (Input.UserInputType == Enum.UserInputType.MouseButton1 
                        and ResizeInput and ResizeInput.UserInputType == Enum.UserInputType.MouseButton1) then
                    EndResizing()
                end
            end)

            local Fit = function(ScaleOverride)
                if not Gui or not Gui.Parent then 
                    return 
                end

                local S = ScaleOverride or MenuScale()
                local MaxW, MaxH, Area = Limits(S)

                local w = MathClamp(Gui.Size.X.Offset, Minimum.X, MaxW)
                local h = MathClamp(Gui.Size.Y.Offset, Minimum.Y, MaxH)

                -- offset coordinates (anchor is 0,0 after SetCenter)
                if Gui.Position.X.Scale == 0 and Gui.Position.Y.Scale == 0 then
                    local MinX = TabsWidth * S + 4
                    local x = MathClamp(Gui.Position.X.Offset, MinX, math.max(MinX, Area.X - w * S - 4))
                    local y = MathClamp(Gui.Position.Y.Offset, 4, math.max(4, Area.Y - h * S - 4))
                    Gui.Position = UDim2FromOffset(x, y)
                end

                Gui.Size = UDim2FromOffset(w, h)
            end

            Library.FitWindow = Fit

            Library.GetWindowSize = function()
                return { W = math.floor(Gui.Size.X.Offset), H = math.floor(Gui.Size.Y.Offset) }
            end

            Library.SetWindowSize = function(Size)
                if type(Size) ~= "table" or type(Size.W) ~= "number" or type(Size.H) ~= "number" then
                    return
                end

                Gui.Size = UDim2FromOffset(Size.W, Size.H)
                Fit(Library.TargetScale)
            end

            -- test: _G.WindowSizeTest(800, 560) resizes the window, _G.WindowSizeTest() shows the size
            _G.WindowSizeTest = function(W, H)
                if W and H then Library.SetWindowSize({ W = W, H = H }) end
                local Size = Library.GetWindowSize()
                Library:Notification({ Title = "Window Size", Description = Size.W .. " x " .. Size.H, Duration = 4 })
                return Size.W, Size.H
            end
            Library:Connect(Camera:GetPropertyChangedSignal("ViewportSize"), function()
                Fit()
            end)

            Library:Connect(RunService.RenderStepped, function()
                if not Resizing or not CurrentSide then 
                    return 
                end

                local Pointer = GetPointer()
                local S = MenuScale()
                local MaxW, MaxH = Limits(S)

                local dx = (Pointer.X - StartPointer.X)
                local dy = (Pointer.Y - StartPointer.Y)
            
                local x, y = StartPosition.X, StartPosition.Y
                local w, h = StartSize.X, StartSize.Y

                if StringFind(CurrentSide, "L", 1, true) then
                    w = MathClamp(StartSize.X - dx / S, Minimum.X, MaxW)
                    x = StartPosition.X + (StartSize.X - w) * S
                elseif StringFind(CurrentSide, "R", 1, true) then
                    w = MathClamp(StartSize.X + dx / S, Minimum.X, MaxW)
                end

                if StringFind(CurrentSide, "T", 1, true) then
                    h = MathClamp(StartSize.Y - dy / S, Minimum.Y, MaxH)
                    y = StartPosition.Y + (StartSize.Y - h) * S
                elseif StringFind(CurrentSide, "B", 1, true) then
                    h = MathClamp(StartSize.Y + dy / S, Minimum.Y, MaxH)
                end

                -- no tween: the window follows the cursor exactly
                Gui.Position = UDim2FromOffset(x, y)
                Gui.Size = UDim2FromOffset(w, h)
            end)
        end

        Instances.OnHover = function(self, Function)
            if not self.Instance then 
                return
            end
            
            return Library:Connect(self.Instance.MouseEnter, Function)
        end

        Instances.OnHoverLeave = function(self, Function)
            if not self.Instance then 
                return
            end
            
            return Library:Connect(self.Instance.MouseLeave, Function)
        end
    end

    -- Custom font
    local CustomFont = { } do
        function CustomFont:New(Name, Weight, Style, Data)
            if not (isfile and writefile and getcustomasset) then
                warn("[Library] Custom fonts unavailable: no file API")
                return nil
            end

            if not (Data and Data.Id and Data.Url) then
                return nil
            end

            if not isfile(Data.Id) then 
                writefile(Data.Id, game:HttpGet(Data.Url))
            end

            local FontData = {
                name = Name,
                faces = {
                    {
                        name = Name,
                        weight = Weight,
                        style = Style,
                        assetId = getcustomasset(Data.Id)
                    }
                }
            }

            writefile(`{Library.Folders.Assets}/{Name}.font`, HttpService:JSONEncode(FontData))
            return getcustomasset(`{Library.Folders.Assets}/{Name}.font`)
        end

        local SemiBold = Font.new("rbxassetid://12187365364", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)

        local Regular = Font.new("rbxassetid://12187365364", Enum.FontWeight.Regular, Enum.FontStyle.Normal)

        local Light = Font.new("rbxassetid://12187365364", Enum.FontWeight.Light, Enum.FontStyle.Normal)

        local Bold = Font.new("rbxassetid://12187365364", Enum.FontWeight.Bold, Enum.FontStyle.Normal)

        local ExtraBold = Font.new("rbxassetid://12187365364", Enum.FontWeight.ExtraBold, Enum.FontStyle.Normal)

        Library.Fonts = {
            ["SemiBold"] = SemiBold,
            ["Regular"] = Regular,
            ["Light"] = Light,
            ["Bold"] = Bold,
            ["ExtraBold"] = ExtraBold
        }

        Library.Font = SemiBold
Library.FontRegular = Regular
Library.FontLight = Light
Library.FontBold = Bold
Library.FontHeavy = ExtraBold
    end

    -- ==================== SINGLE INSTANCE ====================
do
    -- unload the previous copy if it is alive
    local Old = getgenv and getgenv().Library

    if type(Old) == "table" and Old ~= Library and Old.Unload then
        pcall(function()
            Old:Unload()
        end)
    end

    -- destroy orphaned ScreenGuis of a copy that died with an error
    pcall(function()
        for _, Object in pairs(gethui():GetChildren()) do
            if Object:IsA("ScreenGui") and Object:GetAttribute("MeowlLibrary") then
                Object:Destroy()
            end
        end
    end)

    if getgenv then
        getgenv().Library = nil
    end
end

Library.Holder = Instances:Create("ScreenGui", {
    Parent = gethui(),
    Name = "\0",
    ZIndexBehavior = Enum.ZIndexBehavior.Global,
    DisplayOrder = 2,
    ResetOnSpawn = false
})

Library.UnusedHolder = Instances:Create("ScreenGui", {
    Parent = gethui(),
    Name = "\0",
    ZIndexBehavior = Enum.ZIndexBehavior.Global,
    Enabled = false,
    ResetOnSpawn = false
})

Library.Holder.Instance:SetAttribute("MeowlLibrary", true)
Library.UnusedHolder.Instance:SetAttribute("MeowlLibrary", true)

    Library.NotifHolder  = Instances:Create("Frame", {
        Parent = Library.Holder.Instance,
        Name = "\0",
        BackgroundTransparency = 1,
        Size = UDim2New(0, 0, 1, 0),
        AnchorPoint = IsMobile and Vector2New(0, 1) or Vector2New(0, 0),
        Position    = IsMobile and UDim2New(0, 0, 1, 0) or UDim2New(0, 0, 0, 0),
        BorderColor3 = FromRGB(0, 0, 0),
        BorderSizePixel = 0,
        AutomaticSize = Enum.AutomaticSize.X,
        BackgroundColor3 = FromRGB(255, 255, 255)
    })
    
        Instances:Create("UIListLayout", {
        Parent = Library.NotifHolder.Instance,
        Name = "\0",
        Padding = UDimNew(0, 12),
        SortOrder = Enum.SortOrder.LayoutOrder,
        VerticalAlignment = IsMobile and Enum.VerticalAlignment.Bottom or Enum.VerticalAlignment.Top
    })
    
    Instances:Create("UIPadding", {
        Parent = Library.NotifHolder.Instance,
        Name = "\0",
        PaddingTop = UDimNew(0, 12),
        PaddingBottom = UDimNew(0, 12),
        PaddingRight = UDimNew(0, 12),
        PaddingLeft = UDimNew(0, 12)
    })    

    Library.Unload = function(self)
        for Index, Value in self.Connections do 
            if Value and Value.Connection then
                pcall(function()
                    Value.Connection:Disconnect()
                end)
            end
        end

        for Index, Value in self.Threads do 
            if type(Value) == "thread" and coroutine.status(Value) ~= "running" then
                pcall(coroutine.close, Value)
            end
        end

        if self.Holder then 
            self.Holder:Clean()
        end

        if self.UnusedHolder then 
            self.UnusedHolder:Clean()
        end

        if self.WatermarkFrame then
            self.WatermarkFrame.Instance:Destroy()
            self.WatermarkFrame = nil
        end

        for _, Object in pairs(self.ToClean) do
            if Object and Object.Parent then
                Object:Destroy()
            end
        end

        table.clear(self.Connections)
        table.clear(self.Threads)
        table.clear(self.ToClean)
        table.clear(self.OpenFrames)
        table.clear(self.ThemeItems)

        self.Unloaded = true

        if getgenv then
            getgenv().Library = nil
        end
    end

    Library.GetImage = function(self, Image)
        local Images = self.Images

        if not Images then
            return nil
        end

        local ImageData = Images[Image]

        if not ImageData then 
            return
        end

        local Ok, Asset = pcall(getcustomasset, self.Folders.Assets .. "/" .. ImageData[1])
        return Ok and Asset or nil
    end

                    -- ==================== IMAGE RESOLVER ====================
Library.ImageCache = { }

local function HashString(Str)
    local Hash = 5381
    for Index = 1, StringLen(Str) do
        Hash = (Hash * 33 + Str:byte(Index)) % 4294967296
    end
    return StringFormat("%x", Hash)
end

local function GetExtension(Url)
    local Clean = Url:match("^([^?#]+)") or Url
    local Ext = Clean:match("%.(%a%a%a?%a?)$")
    Ext = Ext and StringLower(Ext) or nil

    if Ext == "png" or Ext == "jpg" or Ext == "jpeg" or Ext == "bmp" or Ext == "tga" then
        return Ext
    end

    return "png"
end

Library.DownloadImage = function(self, Url)
    if self.ImageCache[Url] then
        return self.ImageCache[Url]
    end

    if not (isfile and writefile and getcustomasset) then
        warn("[Library] Executor has no getcustomasset")
        return nil
    end

    local Path = StringFormat("%s/web_%s.%s", self.Folders.Assets, HashString(Url), GetExtension(Url))

    if not isfile(Path) then
        local Success, Body = pcall(function()
            if request then
                return request({ Url = Url, Method = "GET" }).Body
            end
            return game:HttpGet(Url, true)
        end)

        if not Success or not Body or StringLen(Body) < 8 then
            warn("[Library] Download failed: " .. tostring(Url))
            return nil
        end

        if not pcall(writefile, Path, Body) then
            warn("[Library] Write failed: " .. Path)
            return nil
        end
    end

    local Ok, Asset = pcall(getcustomasset, Path)
    if not Ok or not Asset then
        warn("[Library] getcustomasset failed: " .. Path)
        return nil
    end

    self.ImageCache[Url] = Asset
    return Asset
end

Library.ResolveImage = function(self, Image, Fallback)
    Fallback = Fallback or ""

    if Image == nil then
        return Fallback
    end

    if type(Image) == "number" then
        return "rbxassetid://" .. Image
    end

    if type(Image) ~= "string" then
        return Fallback
    end

    local Value = Image:match("^%s*(.-)%s*$")

    if Value == "" then
        return Fallback
    end

    if Value:sub(1, 13) == "rbxassetid://" then
        return Value
    end

    if StringFind(Value, "roblox.com/asset", 1, true) then
        return Value
    end

    if Value:match("^%d+$") then
        return "rbxassetid://" .. Value
    end

    if Value:sub(1, 7) == "http://" or Value:sub(1, 8) == "https://" then
        return self:DownloadImage(Value) or Fallback
    end

    return Fallback
end

    Library.Round = function(self, Number, Float)
        local Multiplier = 1 / (Float or 1)
        local Value = Number * Multiplier

        if Value >= 0 then
            return MathFloor(Value + 0.5) / Multiplier
        end

        return -MathFloor(-Value + 0.5) / Multiplier
    end

    Library.CloseOpenFrames = function(self)
        local function Sweep()
            local Frames = { }

            for _, Frame in Library.OpenFrames do
                TableInsert(Frames, Frame)
            end

            for _, Frame in Frames do
                Library:SafeCall(function()
                    Frame:SetOpen(false)
                end)
            end
        end

        Sweep()

        task.spawn(function()
            for Attempt = 1, 4 do
                if next(Library.OpenFrames) == nil then
                    return
                end

                task.wait(0.15)
                Sweep()
            end
        end)
    end

    Library.Thread = function(self, Function)
        local NewThread = coroutine.create(Function)

        local Ok, Err = coroutine.resume(NewThread)

        if not Ok then
            warn("[Library] Thread error: " .. tostring(Err))
        end

        TableInsert(self.Threads, NewThread)
        return NewThread
    end
    
    Library.SafeCall = function(self, Function, ...)
        local Arguements = { ... }
        local Success, Result = pcall(Function, TableUnpack(Arguements))

        if not Success then
            warn("[Library] " .. tostring(Result))
            return false, Result
        end

        return true, Result
    end

    Library.Connect = function(self, Event, Callback, Name)
        if not Name then
            self.UnnamedConnections = self.UnnamedConnections + 1
            Name = StringFormat("connection_number_%s_%s", self.UnnamedConnections, HttpService:GenerateGUID(false))
        end

        local NewConnection = {
            Event = Event,
            Callback = Callback,
            Name = Name,
            Connection = nil
        }

        NewConnection.Connection = Event:Connect(Callback)

        TableInsert(self.Connections, NewConnection)
        return NewConnection
    end

    Library.Disconnect = function(self, Name)
        for Index, Connection in self.Connections do 
            if Connection.Name == Name then
                if Connection.Connection then
                    pcall(function()
                        Connection.Connection:Disconnect()
                    end)
                end

                TableRemove(self.Connections, Index)
                break
            end
        end
    end

    Library.NextFlag = function(self)
        self.UnnamedFlags = self.UnnamedFlags + 1
        return StringFormat("flag_number_%s_%s", self.UnnamedFlags, HttpService:GenerateGUID(false))
    end

    Library.ElementAlpha = { ["Section Background"] = 0, ["Element"] = 0 }
    Library.BaseAlpha = setmetatable({ }, { __mode = "k" })

    Library.ApplyAlpha = function(self, Item, Key)
        local Base = self.BaseAlpha[Item] or Item.BackgroundTransparency
        self.BaseAlpha[Item] = Base

        if Base < 1 then
            Item.BackgroundTransparency = Base + (1 - Base) * self.ElementAlpha[Key]
        end
    end

    Library.SetElementAlpha = function(self, Key, Alpha)
        self.ElementAlpha[Key] = Alpha

        for _, Data in self.ThemeItems do
            if Data.Properties.BackgroundColor3 == Key then
                self:ApplyAlpha(Data.Item, Key)
            end
        end
    end

    Library.AddToTheme = function(self, Item, Properties)
        Item = Item.Instance or Item 

        local ThemeData = {
            Item = Item,
            Properties = Properties,
        }

        for Property, Value in ThemeData.Properties do
            if type(Value) == "string" then
                if self.Theme[Value] ~= nil then
                    Item[Property] = self.Theme[Value]
                end
            elseif type(Value) == "function" then
                Item[Property] = Value()
            end
        end

        local Key = Properties.BackgroundColor3
        if type(Key) == "string" and (self.ElementAlpha[Key] or 0) > 0 then
            self:ApplyAlpha(Item, Key)
        end

        TableInsert(self.ThemeItems, ThemeData)
        self.ThemeMap[Item] = ThemeData
    end

    Library.ToRich = function(self, Text, Color)
        return `<font color="rgb({MathFloor(Color.R * 255)}, {MathFloor(Color.G * 255)}, {MathFloor(Color.B * 255)})">{Text}</font>`
    end

    Library.GetConfig = function(self)
        local Config = { } 

        local Success, Result = Library:SafeCall(function()
            for Index, Value in Library.Flags do 
                if type(Value) == "table" and Value.Key then
                    Config[Index] = {Key = tostring(Value.Key), Mode = Value.Mode}
                elseif type(Value) == "table" and Value.Color then
                    Config[Index] = {Color = "#" .. Value.HexValue, Alpha = Value.Alpha}
                else
                    Config[Index] = Value
                end
            end
        end)

        if Library.GetWindowSize then
            Config.WindowSize = Library.GetWindowSize()
        end

        return HttpService:JSONEncode(Config)
    end

    Library.LoadConfig = function(self, Config)
    local Decoded
    local DecodeOk, DecodeError = pcall(function()
        Decoded = HttpService:JSONDecode(Config)
    end)

    if not DecodeOk or type(Decoded) ~= "table" then
        warn("[Library] Cannot read config: " .. tostring(DecodeError))
        return false, DecodeError
    end

    Library.LoadingConfig = true

    local Success, Result = Library:SafeCall(function()
        for Index, Value in Decoded do 
            local SetFunction = Library.SetFlags[Index]

            if not SetFunction then
                continue
            end

            if type(Value) == "table" and Value.Key then 
                SetFunction(Value)
            elseif type(Value) == "table" and Value.Color then
                SetFunction(Value.Color, Value.Alpha)
            else
                SetFunction(Value)
            end
        end

        -- applied after the flags so the restored UI scale is used for the screen limits
        if Library.SetWindowSize then
            Library.SetWindowSize(Decoded.WindowSize)
        end

        -- hooks run after all flags are restored
        for _, Hook in Library.PostLoadHooks do
            Library:SafeCall(Hook)
        end
    end)

    Library.LoadingConfig = false

    return Success, Result
end

    Library.DeleteConfig = function(self, Config)
        if isfile(Library.Folders.Configs .. "/" .. Config) then 
            delfile(Library.Folders.Configs .. "/" .. Config)
        end
    end

    Library.GetAutoLoadConfig = function(self)
    local Path = Library.Folders.Directory .. "/autoload.txt"
    if isfile(Path) then
        local Success, Result = pcall(readfile, Path)
        if Success and Result and Result ~= "" then
            return Result
        end
    end
    return nil
end

Library.SetAutoLoadConfig = function(self, ConfigName)
    local Path = Library.Folders.Directory .. "/autoload.txt"
    if ConfigName then
        writefile(Path, ConfigName)
    elseif isfile(Path) then
        delfile(Path)
    end
end

    Library.RefreshConfigsList = function(self, Element)
        if not Element or not Element.Refresh then 
            return 
        end

        local List = { }

        if isfolder(Library.Folders.Configs) then
            for Index, FilePath in listfiles(Library.Folders.Configs) do
                local FileName = FilePath:match("[^/^\\]+$")
                if FileName then
                    TableInsert(List, FileName)
                end
            end
        end

        Element:Refresh(List)
    end

    Library.ChangeItemTheme = function(self, Item, Properties)
        Item = Item.Instance or Item

        if not self.ThemeMap[Item] then 
            return
        end

        local ThemeData = self.ThemeMap[Item]
        ThemeData.Properties = Properties

        for Property, Value in Properties do
            if type(Value) == "string" then
                if self.Theme[Value] ~= nil then
                    Item[Property] = self.Theme[Value]
                end
            elseif type(Value) == "function" then
                Item[Property] = Value()
            end
        end
    end

    Library.ChangeTheme = function(self, Theme, Color)
        self.Theme[Theme] = Color

        for _, Item in self.ThemeItems do
            for Property, Value in Item.Properties do
                if type(Value) == "string" and Value == Theme then
                    Item.Item[Property] = Color
                elseif type(Value) == "function" then
                    Item.Item[Property] = Value()
                end
            end
        end
    end

    Library.IsMouseOverFrame = function(self, Frame)
        Frame = Frame.Instance

        local MousePosition = Vector2New(Mouse.X, Mouse.Y)

        return MousePosition.X >= Frame.AbsolutePosition.X and MousePosition.X <= Frame.AbsolutePosition.X + Frame.AbsoluteSize.X 
        and MousePosition.Y >= Frame.AbsolutePosition.Y and MousePosition.Y <= Frame.AbsolutePosition.Y + Frame.AbsoluteSize.Y
    end
    Library.GetMenuScale = Library.GetMenuScale or function() return 1 end

    Library.SyncPopupScale = function(self, Gui)
        local ScaleObj = Gui:FindFirstChild("PopupScale")
        if not ScaleObj then
            ScaleObj = InstanceNew("UIScale")
            ScaleObj.Name = "PopupScale"
            ScaleObj.Parent = Gui
        end

        local Value = Library.GetMenuScale() or 1
        if Value <= 0 then Value = 1 end
        ScaleObj.Scale = Value
        return Value
    end

    Library.TapConnect = function(self, Object, Callback, Threshold)
        Threshold = Threshold or 10

        return Object:Connect("InputBegan", function(Input)
            if Input.UserInputType ~= Enum.UserInputType.MouseButton1 and Input.UserInputType ~= Enum.UserInputType.Touch then
                return
            end

            local StartPosition = Input.Position
            local Moved = false
            local Changed

            Changed = Input.Changed:Connect(function()
                if Input.UserInputState == Enum.UserInputState.Change then
                    local Delta = Input.Position - StartPosition

                    if MathAbs(Delta.X) > Threshold or MathAbs(Delta.Y) > Threshold then
                        Moved = true
                    end
                elseif Input.UserInputState == Enum.UserInputState.End then
                    if Changed then
                        Changed:Disconnect()
                        Changed = nil
                    end

                    if not Moved then
                        Callback(Input)
                    end
                end
            end)
        end)
    end

    Library.Tooltip = nil

    Library.AddTooltip = function(self, Object, Text)
    if not Object or not Text or Text == "" then
        return
    end

    if IsMobile then
        return
    end

    if not Library.Tooltip then
        Library.Tooltip = Instances:Create("TextLabel", {
                Parent = Library.Holder.Instance,
                Name = "\0",
                FontFace = Library.Font,
                Text = "",
                TextColor3 = FromRGB(240, 242, 245),
                BackgroundColor3 = FromRGB(14, 15, 19),
                BackgroundTransparency = 0.05,
                BorderSizePixel = 0,
                AutomaticSize = Enum.AutomaticSize.XY,
                Visible = false,
                ZIndex = 250,
                TextSize = Library.TextSize.Normal
            })  Library.Tooltip:AddToTheme({BackgroundColor3 = "Background", TextColor3 = "Text"})

            Instances:Create("UICorner", {
                Parent = Library.Tooltip.Instance,
                Name = "\0",
                CornerRadius = UDimNew(0, 5)
            })

            Instances:Create("UIPadding", {
                Parent = Library.Tooltip.Instance,
                Name = "\0",
                PaddingTop = UDimNew(0, 5),
                PaddingBottom = UDimNew(0, 5),
                PaddingLeft = UDimNew(0, 8),
                PaddingRight = UDimNew(0, 8)
            })

            Instances:Create("UIStroke", {
                Parent = Library.Tooltip.Instance,
                Name = "\0",
                Color = FromRGB(42, 44, 52),
                Thickness = 1
            })
        end

        Object:OnHover(function()
            Library.Tooltip.Instance.Text = Text
            Library.Tooltip.Instance.Visible = true
        end)

        Object:OnHoverLeave(function()
            Library.Tooltip.Instance.Visible = false
        end)

        Library:Connect(Object.Instance.MouseMoved, function(X, Y)
            if Library.Tooltip and Library.Tooltip.Instance.Visible then
                local Viewport = Camera.ViewportSize
                local TipSize = Library.Tooltip.Instance.AbsoluteSize

                local PositionX = MathClamp(X + 16, 4, math.max(4, Viewport.X - TipSize.X - 4))
                local PositionY = MathClamp(Y + 16, 4, math.max(4, Viewport.Y - TipSize.Y - 4))

                Library.Tooltip.Instance.Position = UDim2New(0, PositionX, 0, PositionY)
            end
        end)
    end

    Library.SetThemePreset = function(self, Name)
        local Preset = Themes[Name]

        if not Preset then
            return
        end

        for Key, Color in Preset do
            Library.Theme[Key] = Color
            Library:ChangeTheme(Key, Color)
        end
    end

    Library.UIScaleMultiplier = 1
    Library.TargetScale = 1

                                    Library.AutoHideScrollbar = function(self, ScrollFrame, BaseTransparency, HoverTransparency)
    local Instance_ = ScrollFrame.Instance
    BaseTransparency = BaseTransparency or 0.6
    HoverTransparency = HoverTransparency or 0.3

    local OriginalThickness = Instance_.ScrollBarThickness

    local function CanScroll()
        return Instance_.AbsoluteCanvasSize.Y > Instance_.AbsoluteWindowSize.Y + 1
    end

    -- Apply only when scrollability changes: UIScale animation fires size signals and would override the fade
    local LastState

    local function UpdateScrollbar()
        local State = CanScroll()
        if State == LastState then
            return
        end
        LastState = State

        if State then
            Instance_.ScrollBarThickness = OriginalThickness
            Instance_.ScrollBarImageTransparency = BaseTransparency
        else
            Instance_.ScrollBarThickness = 0
            Instance_.ScrollBarImageTransparency = 1
        end
    end

    Library:Connect(Instance_:GetPropertyChangedSignal("AbsoluteCanvasSize"), UpdateScrollbar)
    Library:Connect(Instance_:GetPropertyChangedSignal("AbsoluteWindowSize"), UpdateScrollbar)
    UpdateScrollbar()

    Library:Connect(Instance_.MouseEnter, function()
        if CanScroll() then
            TweenService:Create(Instance_, TweenInfo.new(0.2), {ScrollBarImageTransparency = HoverTransparency}):Play()
        end
    end)

    Library:Connect(Instance_.MouseLeave, function()
        if CanScroll() then
            TweenService:Create(Instance_, TweenInfo.new(0.2), {ScrollBarImageTransparency = BaseTransparency}):Play()
        end
    end)
end

    Library.Lerp = function(self, Start, Finish, Time)
        return Start + (Finish - Start) * Time
    end

    Library.CompareVectors = function(self, PointA, PointB)
        return (PointA.X < PointB.X) or (PointA.Y < PointB.Y)
    end

    Library.IsClipped = function(self, Object, Column)
        local Parent = Column
        
        local BoundryTop = Parent.AbsolutePosition
        local BoundryBottom = BoundryTop + Parent.AbsoluteSize

        local Top = Object.AbsolutePosition
        local Bottom = Top + Object.AbsoluteSize 

        return Library:CompareVectors(Top, BoundryTop) or Library:CompareVectors(BoundryBottom, Bottom)
    end

    Library.GetCalculatedRayPosition = function(self, Position, Normal, Origin, Direction)
        local N = Normal
        local D = Direction
        local V = Origin - Position

        local Number = (N.x * V.x) + (N.y * V.y) + (N.z * V.z)
        local Den = (N.x * D.x) + (N.y * D.y) + (N.z * D.z)
        local A = -Number / Den

        return Origin + (A * Direction)
    end

    Library.UpdateText = function(self)
        local Family = Library.Font.Family

        local function Apply(Root)
            if not Root then
                return
            end

            for Index, Value in Root:GetDescendants() do 
                if Value:IsA("TextLabel") or Value:IsA("TextButton") or Value:IsA("TextBox") then
                    local Current = Value.FontFace
                    Value.FontFace = Font.new(Family, Current.Weight, Current.Style)
                end
            end
        end

        Apply(self.UnusedHolder and self.UnusedHolder.Instance)
        Apply(self.Holder and self.Holder.Instance)
    end

    Library.MakeBlurred = function(self, Item, Window)
        Item = Item.Instance
        local BlurItem = Item

        local Part = Instances:Create("Part", {
            Material = Enum.Material.Glass,
            Transparency = 1,
            Reflectance = 1,
            CastShadow = false,
            Anchored = true,
            CanCollide = false,
            CanQuery = false,
            CollisionGroup = "Default",
            Size = Vector3New(1, 1, 1) * 0.01,
            Color = FromRGB(0,0,0),
            Parent = Camera
        })
        table.insert(self.ToClean, Part.Instance)
            
        local BlockMesh = Instances:Create("BlockMesh", {Parent = Part.Instance})

        local DepthOfField = Instances:Create("DepthOfFieldEffect", {
            Parent = Lighting,
            Enabled = true,
            FarIntensity = 0,
            FocusDistance = 0,
            InFocusRadius = 1000,
            NearIntensity = 1,
            Name = ""
        })
        table.insert(self.ToClean, DepthOfField.Instance)

        Library:Connect(RunService.RenderStepped, function()
            if Window.IsOpen then
                if Item.Visible then
                    DepthOfField:Tween(nil, {NearIntensity = 1})

                    Part:Tween(nil, {Transparency = 0.97})
                    Part:Tween(nil, {Size = Vector3New(1, 1, 1) * 0.01})

                    local Corner0 = BlurItem.AbsolutePosition;
                    local Corner1 = Corner0 + BlurItem.AbsoluteSize;
                        
                    local Ray0 = Camera.ScreenPointToRay(Camera, Corner0.X, Corner0.Y, 1);
                    local Ray1 = Camera.ScreenPointToRay(Camera, Corner1.X, Corner1.Y, 1);

                    local Origin = Camera.CFrame.Position + Camera.CFrame.LookVector * (0.05 - Camera.NearPlaneZ);

                    local Normal = Camera.CFrame.LookVector;

                    local Position0 = Library:GetCalculatedRayPosition(Origin, Normal, Ray0.Origin, Ray0.Direction)
                    local Position1 = Library:GetCalculatedRayPosition(Origin, Normal, Ray1.Origin, Ray1.Direction)

                    Position0 = Camera.CFrame:PointToObjectSpace(Position0)
                    Position1 = Camera.CFrame:PointToObjectSpace(Position1)

                    local Size = Position1 - Position0
                    local Center = (Position0 + Position1) / 2

                    BlockMesh.Instance.Offset = Center
                    BlockMesh.Instance.Scale  = Size / 0.0101

                    Part.Instance.CFrame = Camera.CFrame
                else
                    DepthOfField:Tween(nil, {NearIntensity = 0})
                    BlockMesh.Instance.Offset = Vector3New(0, 0, 0)
                    BlockMesh.Instance.Scale  = Vector3New(0, 0, 0)
                end
            else
                DepthOfField:Tween(nil, {NearIntensity = 0})
                BlockMesh.Instance.Offset = Vector3New(0, 0, 0)
                BlockMesh.Instance.Scale  = Vector3New(0, 0, 0)
            end
        end)
    end

    Library.EscapePattern = function(self, String)
        local ShouldEscape = false 

        if string.match(String, "[%(%)%.%%%+%-%*%?%[%]%^%$]") then
            ShouldEscape = true
        end

        if ShouldEscape then
            return StringGSub(String, "[%(%)%.%%%+%-%*%?%[%]%^%$]", "%%%1")
        end

        return String
    end

    do 
        Library.CreateColorpicker = function(self, Data)
            local Colorpicker = {
                Flag = Data.Flag,

                Hue = 0,
                Saturation = 0,
                Value = 0,

                Alpha = 0,

                Color = FromRGB(0, 0, 0),
                HexValue = "#000000",

                SavedColors = { },

                IsOpen = false 
            }

            local Items = { } do
                Items["ColorpickerButton"] = Instances:Create("TextButton", {
                    Parent = Data.Parent.Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(0, 0, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    AnchorPoint = Vector2New(0, 0.5),
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Size = UDim2New(0, 100, 0, 20),
                    ZIndex = 2,
                    TextSize = Library.TextSize.Normal,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })
                
                if not Data.Parent2.Instance:FindFirstChild("nig") then
                    Items["PaletteIcon"] = Instances:Create("ImageLabel", {
                        Parent = Data.Parent2.Instance,
                        ImageColor3 = FromRGB(141, 141, 150),
                        BorderColor3 = FromRGB(0, 0, 0),
                        Size = UDim2New(0, 16, 0, 16),
                        AnchorPoint = Vector2New(0.5, 1),
                        Image = "rbxassetid://92464809279921",
                        Name = "nig",
                        BackgroundTransparency = 1,
                        Position = UDim2New(1, -16, 1, -6),
                        ZIndex = 2,
                        BorderSizePixel = 0,
                        BackgroundColor3 = FromRGB(255, 255, 255)
                    })                

                    Items["PaletteIcon"]:OnHover(function()
                        Items["PaletteIcon"]:Tween(nil, {ImageColor3 = Library.Theme.Accent})
                    end)
                    
                    Items["PaletteIcon"]:OnHoverLeave(function()
                        Items["PaletteIcon"]:Tween(nil, {ImageColor3 = FromRGB(141, 141, 150)})
                    end)
                end
                
                Items["Color"] = Instances:Create("Frame", {
                    Parent = Items["ColorpickerButton"].Instance,
                    Name = "\0",
                    Size = UDim2New(0, 15, 0, 15),
                    Position = UDim2New(0, 0, 0, 2),
                    BorderColor3 = FromRGB(0, 0, 0),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(124, 163, 255)
                })
                
                Instances:Create("UICorner", {
                    Parent = Items["Color"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(1, 0)
                })
                
                Items["Text"] = Instances:Create("TextLabel", {
                    Parent = Items["ColorpickerButton"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(240, 240, 240),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = "#7842ff",
                    AutomaticSize = Enum.AutomaticSize.X,
                    Size = UDim2New(0, 0, 0, 15),
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 25, 0, 2),
                    BorderSizePixel = 0,
                    ZIndex = 2,
                    TextSize = Library.TextSize.Normal,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Text"]:AddToTheme({TextColor3 = "Text"})

                Items["ColorpickerWindow"] = Instances:Create("TextButton", {
                    Parent = Library.UnusedHolder.Instance,
                    AutoButtonColor = false,
                    Text = "",
                    Name = "\0",
                    Visible = false,
                    Position = UDim2New(0.01075268816202879, 0, 0.0336427167057991, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(0, 235, 0, 270),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 25)
                })  Items["ColorpickerWindow"]:AddToTheme({BackgroundColor3 = "Background"})
                
                Instances:Create("UICorner", {
                    Parent = Items["ColorpickerWindow"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 10)
                })
                
                Items["Palette"] = Instances:Create("TextButton", {
                    Parent = Items["ColorpickerWindow"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(0, 0, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    Position = UDim2New(0, 15, 0, 10),
                    Size = UDim2New(1, -31, 1, -159),
                    BorderSizePixel = 0,
                    TextSize = Library.TextSize.Normal,
                    BackgroundColor3 = FromRGB(124, 163, 255)
                })
                
                Items["Saturation"] = Instances:Create("Frame", {
                    Parent = Items["Palette"].Instance,
                    Name = "\0",
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(1, 1, 1, 0),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })
                
                Instances:Create("UIGradient", {
                    Parent = Items["Saturation"].Instance,
                    Name = "\0",
                    Transparency = NumSequence{NumSequenceKeypoint(0, 1), NumSequenceKeypoint(1, 0)}
                })
                
                Instances:Create("UICorner", {
                    Parent = Items["Saturation"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 7)
                })
                
                Items["Value"] = Instances:Create("Frame", {
                    Parent = Items["Palette"].Instance,
                    Name = "\0",
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(1, 1, 1, 1),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(0, 0, 0)
                })
                
                Instances:Create("UIGradient", {
                    Parent = Items["Value"].Instance,
                    Name = "\0",
                    Rotation = 90,
                    Transparency = NumSequence{NumSequenceKeypoint(0, 1), NumSequenceKeypoint(1, 0)}
                })
                
                Instances:Create("UICorner", {
                    Parent = Items["Value"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 7)
                })
                
                Instances:Create("UICorner", {
                    Parent = Items["Palette"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 7)
                })
                
                Items["PaletteDragger"] = Instances:Create("Frame", {
                    Parent = Items["Palette"].Instance,
                    Name = "\0",
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 15, 0, 15),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(0, 10, 0, 10),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })
                
                Instances:Create("UIStroke", {
                    Parent = Items["PaletteDragger"].Instance,
                    Name = "\0",
                    Color = FromRGB(255, 255, 255),
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                })
                
                Instances:Create("UICorner", {
                    Parent = Items["PaletteDragger"].Instance,
                    Name = "\0"
                })
                
                Items["Hue"] = Instances:Create("TextButton", {
                    Parent = Items["ColorpickerWindow"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(0, 0, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    AnchorPoint = Vector2New(0, 1),
                    Position = UDim2New(0, 15, 1, -131),
                    Size = UDim2New(1, -31, 0, 6),
                    BorderSizePixel = 0,
                    TextSize = Library.TextSize.Normal,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })
                
                Instances:Create("UICorner", {
                    Parent = Items["Hue"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(1, 0)
                })
                
                Items["HueInline"] = Instances:Create("TextButton", {
                    Parent = Items["Hue"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(0, 0, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    Size = UDim2New(1, 0, 1, 0),
                    BorderSizePixel = 0,
                    TextSize = Library.TextSize.Normal,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })
                
                Instances:Create("UICorner", {
                    Parent = Items["HueInline"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(1, 0)
                })
                
                Instances:Create("UIGradient", {
                    Parent = Items["HueInline"].Instance,
                    Name = "\0",
                    Color = RGBSequence{RGBSequenceKeypoint(0, FromRGB(255, 0, 0)), RGBSequenceKeypoint(0.17, FromRGB(255, 255, 0)), RGBSequenceKeypoint(0.33, FromRGB(0, 255, 0)), RGBSequenceKeypoint(0.5, FromRGB(0, 255, 255)), RGBSequenceKeypoint(0.67, FromRGB(0, 0, 255)), RGBSequenceKeypoint(0.83, FromRGB(255, 0, 255)), RGBSequenceKeypoint(1, FromRGB(255, 0, 0))}
                })
                
                Items["HueDragger"] = Instances:Create("Frame", {
                    Parent = Items["HueInline"].Instance,
                    Name = "\0",
                    AnchorPoint = Vector2New(0, 0.5),
                    Position = UDim2New(0, 15, 0.5, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(0, 12, 0, 12),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })
                
                Instances:Create("UICorner", {
                    Parent = Items["HueDragger"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(1, 0)
                })
                
                Items["Alpha"] = Instances:Create("TextButton", {
                    Parent = Items["ColorpickerWindow"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(0, 0, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    AnchorPoint = Vector2New(0, 1),
                    Position = UDim2New(0, 15, 1, -107),
                    Size = UDim2New(1, -31, 0, 6),
                    BorderSizePixel = 0,
                    TextSize = Library.TextSize.Normal,
                    BackgroundColor3 = FromRGB(124, 163, 255)
                })
                
                Instances:Create("UICorner", {
                    Parent = Items["Alpha"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(1, 0)
                })
                
                Instances:Create("UIGradient", {
                    Parent = Items["Alpha"].Instance,
                    Name = "\0",
                    Color = RGBSequence{RGBSequenceKeypoint(0, FromRGB(0, 0, 0)), RGBSequenceKeypoint(1, FromRGB(255, 255, 255))}
                })
                
                Items["AlphaDragger"] = Instances:Create("Frame", {
                    Parent = Items["Alpha"].Instance,
                    Name = "\0",
                    AnchorPoint = Vector2New(0, 0.5),
                    Position = UDim2New(0, 15, 0.5, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(0, 12, 0, 12),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })
                
                Instances:Create("UICorner", {
                    Parent = Items["AlphaDragger"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(1, 0)
                })
                
                Items["SavedColors"] = Instances:Create("ScrollingFrame", {
                    Parent = Items["ColorpickerWindow"].Instance,
                    Name = "\0",
                    AutomaticCanvasSize = Enum.AutomaticSize.Y,
                    AnchorPoint = Vector2New(0, 1),
                    BorderSizePixel = 0,
                    CanvasSize = UDim2New(0, 0, 0, 0),
                    ScrollBarImageColor3 = FromRGB(124, 163, 255),
                    MidImage = "rbxassetid://86870199131153",
                    BorderColor3 = FromRGB(0, 0, 0),
                    ScrollBarThickness = 0,
                    Size = UDim2New(1, -20, 0, 69),
                    Selectable = false,
                    TopImage = "rbxassetid://86870199131153",
                    Position = UDim2New(0, 10, 1, -30),
                    BottomImage = "rbxassetid://86870199131153",
                    BackgroundTransparency = 1,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                }) 
                
                Instances:Create("UIGridLayout", {
                    Parent = Items["SavedColors"].Instance,
                    Name = "\0",
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    CellPadding = UDim2New(0, 10, 0, 10),
                    CellSize = UDim2New(0, 25, 0, 25)
                })

                Instances:Create("UIPadding", {
                    Parent = Items["SavedColors"].Instance,
                    Name = "\0",
                    PaddingLeft = UDimNew(0, 5),
                    PaddingTop = UDimNew(0, 5),
                    PaddingRight = UDimNew(0, -125),
                    PaddingBottom = UDimNew(0, 5)
                })

                Items["HEXInput"] = Instances:Create("TextBox", {
                    Parent = Items["ColorpickerWindow"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(240, 240, 240),
                    BorderColor3 = FromRGB(0, 0, 0),
                    ClearTextOnFocus = false,
                    Text = "#7ca3ff",
                    AnchorPoint = Vector2New(1, 1),
                    Size = UDim2New(0, 140, 0, 20),
                    TextTransparency = 0.5,
                    PlaceholderColor3 = FromRGB(185, 185, 185),
                    Position = UDim2New(1, -8, 1, -8),
                    TextXAlignment = Enum.TextXAlignment.Left,
                    BorderSizePixel = 0,
                    TextSize = Library.TextSize.Normal,
                    BackgroundColor3 = FromRGB(30, 29, 31)
                })  Items["HEXInput"]:AddToTheme({BackgroundColor3 = "Outline"})

                Instances:Create("UIPadding", {
                    Parent = Items["HEXInput"].Instance,
                    Name = "\0",
                    PaddingLeft = UDimNew(0, 5),
                })
                
                Items["HexLabel"] = Instances:Create("TextLabel", {
                    Parent = Items["ColorpickerWindow"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(240, 240, 240),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = "Custom:",
                    TextTransparency = 0.5,
                    AnchorPoint = Vector2New(0, 1),
                    Size = UDim2New(0, 40, 0, 20),
                    Position = UDim2New(0, 10, 1, -8),
                    BorderSizePixel = 0,
                    TextSize = Library.TextSize.Normal,
                    BackgroundTransparency = 1,
                    BackgroundColor3 = FromRGB(30, 29, 31)
                })  Items["HexLabel"]:AddToTheme({TextColor3 = "Text"})
                
                Instances:Create("UICorner", {
                    Parent = Items["HEXInput"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 7)
                })                
            end

            function Colorpicker:Get()
                return Colorpicker.Color, Colorpicker.Alpha
            end

            function Colorpicker:Update(IsFromAlpha)
                local Hue, Saturation, Value = Colorpicker.Hue, Colorpicker.Saturation, Colorpicker.Value
                Colorpicker.Color = FromHSV(Hue, Saturation, Value)
                Colorpicker.HexValue = Colorpicker.Color:ToHex()

                Library.Flags[Colorpicker.Flag] = {
                    Alpha = Colorpicker.Alpha,
                    Color = Colorpicker.Color,
                    HexValue = Colorpicker.HexValue,
                    Transparency = 1 - Colorpicker.Alpha
                }

                Items["Color"]:Tween(nil, {BackgroundColor3 = Colorpicker.Color})
                Items["Palette"]:Tween(nil, {BackgroundColor3 = FromHSV(Hue, 1, 1)})
                Items["Text"].Instance.Text = ("#"..Colorpicker.HexValue):upper()
                Items["HEXInput"].Instance.Text = "#"..Colorpicker.HexValue

                if not IsFromAlpha then 
                    Items["Alpha"]:Tween(nil, {BackgroundColor3 = Colorpicker.Color})
                end

                if Data.Callback then 
                    Library:SafeCall(Data.Callback, Colorpicker.Color, Colorpicker.Alpha)
                end
            end

            local SlidingPalette = false
            local PaletteChanged
            
            function Colorpicker:SlidePalette(Input)
                if not Input or not SlidingPalette then
                    return
                end

                local ValueX = MathClamp(1 - (Input.Position.X - Items["Palette"].Instance.AbsolutePosition.X) / Items["Palette"].Instance.AbsoluteSize.X, 0, 1)
                local ValueY = MathClamp(1 - (Input.Position.Y - Items["Palette"].Instance.AbsolutePosition.Y) / Items["Palette"].Instance.AbsoluteSize.Y, 0, 1)

                Colorpicker.Saturation = ValueX
                Colorpicker.Value = ValueY

                local SlideX = MathClamp((Input.Position.X - Items["Palette"].Instance.AbsolutePosition.X) / Items["Palette"].Instance.AbsoluteSize.X, 0, 0.955)
                local SlideY = MathClamp((Input.Position.Y - Items["Palette"].Instance.AbsolutePosition.Y) / Items["Palette"].Instance.AbsoluteSize.Y, 0, 0.955)

                Items["PaletteDragger"]:Tween(TweenInfo.new(Library.Tween.Time, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Position = UDim2New(SlideX, 0, SlideY, 0)})
                Colorpicker:Update()
            end
            
            local SlidingHue = false
            local HueChanged

            function Colorpicker:SlideHue(Input)
                if not Input or not SlidingHue then
                    return
                end
                
                local ValueX = MathClamp((Input.Position.X - Items["Hue"].Instance.AbsolutePosition.X) / Items["Hue"].Instance.AbsoluteSize.X, 0, 1)

                Colorpicker.Hue = ValueX

                local SlideX = MathClamp((Input.Position.X - Items["Hue"].Instance.AbsolutePosition.X) / Items["Hue"].Instance.AbsoluteSize.X, 0, 0.955)

                Items["HueDragger"]:Tween(TweenInfo.new(Library.Tween.Time, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Position = UDim2New(SlideX, 0, 0.5, 0)})
                Colorpicker:Update()
            end

            local SlidingAlpha = false 
            local AlphaChanged

            function Colorpicker:SlideAlpha(Input)
                if not Input or not SlidingAlpha then
                    return
                end

                local ValueX = MathClamp((Input.Position.X - Items["Alpha"].Instance.AbsolutePosition.X) / Items["Alpha"].Instance.AbsoluteSize.X, 0, 1)

                Colorpicker.Alpha = ValueX

                local SlideX = MathClamp((Input.Position.X - Items["Alpha"].Instance.AbsolutePosition.X) / Items["Alpha"].Instance.AbsoluteSize.X, 0, 0.955)

                Items["AlphaDragger"]:Tween(TweenInfo.new(Library.Tween.Time, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Position = UDim2New(SlideX, 0, 0.5, 0)})
                Colorpicker:Update(true)
            end

            local Debounce = false
            local RenderStepped  

            function Colorpicker:SetOpen(Bool)
                if Debounce then 
                    return
                end

                Colorpicker.IsOpen = Bool

                Debounce = true 

                if Colorpicker.IsOpen then 
                    Items["ColorpickerWindow"].Instance.Visible = true
                    Items["ColorpickerWindow"].Instance.Parent = Library.Holder.Instance
                    
                    RenderStepped = RunService.RenderStepped:Connect(function()
                        local S = Library:SyncPopupScale(Items["ColorpickerWindow"].Instance)
                        Items["ColorpickerWindow"].Instance.Position = UDim2New(
                            0, 
                            Items["ColorpickerButton"].Instance.AbsolutePosition.X, 
                            0, 
                            Items["ColorpickerButton"].Instance.AbsolutePosition.Y + Items["ColorpickerButton"].Instance.AbsoluteSize.Y + 5 * S
                        )
                    end)

                    if Data.Section.IsSettings ~= true then
                        for Index, Value in Library.OpenFrames do 
                            if Value ~= Colorpicker then
                                Value:SetOpen(false)
                            end
                        end
                    end

                    Library.OpenFrames[Colorpicker] = Colorpicker 
                else
                    if not Data.Section.IsSettings then
                        if Library.OpenFrames[Colorpicker] then 
                            Library.OpenFrames[Colorpicker] = nil
                        end
                    end

                    if RenderStepped then 
                        RenderStepped:Disconnect()
                        RenderStepped = nil
                    end
                end

                local Descendants = Items["ColorpickerWindow"].Instance:GetDescendants()
                TableInsert(Descendants, Items["ColorpickerWindow"].Instance)

                local NewTween

                for Index, Value in Descendants do 
                    local TransparencyProperty = Tween:GetProperty(Value)

                    if not TransparencyProperty then
                        continue 
                    end

                    if not Value.ClassName:find("UI") then 
                        Value.ZIndex = (Colorpicker.IsOpen and Data.Section.IsSettings and 9) or (Colorpicker.IsOpen and not Data.Section.IsSettings and 3) or 1
                    end

                    if type(TransparencyProperty) == "table" then 
                        for _, Property in TransparencyProperty do 
                            NewTween = Tween:FadeItem(Value, Property, Bool, Library.FadeSpeed)
                        end
                    else
                        NewTween = Tween:FadeItem(Value, TransparencyProperty, Bool, Library.FadeSpeed)
                    end
                end
                
                local CompletedSignal = NewTween and NewTween.Tween.Completed

                local function WhenFadeDone(FadeCallback)
                    if CompletedSignal then
                        CompletedSignal:Connect(FadeCallback)
                    else
                        task.delay(Library.FadeSpeed or 0.2, FadeCallback)
                    end
                end

                WhenFadeDone(function()
                    Debounce = false 
                    Items["ColorpickerWindow"].Instance.Visible = Colorpicker.IsOpen
                    task.wait(0.2)
                    Items["ColorpickerWindow"].Instance.Parent = not Colorpicker.IsOpen and Library.UnusedHolder.Instance or Library.Holder.Instance
                end)
            end

            function Colorpicker:Set(Color, Alpha)
                if type(Color) == "table" then
                    Color = FromRGB(Color[1], Color[2], Color[3])
                    Alpha = Color[4]
                elseif type(Color) == "string" then
                    Color = FromHex(Color)
                end 

                Colorpicker.Hue, Colorpicker.Saturation, Colorpicker.Value = Color:ToHSV()
                Colorpicker.Alpha = Alpha or 0  

                local PaletteValueX = MathClamp(1 - Colorpicker.Saturation, 0, 0.955)
                local PaletteValueY = MathClamp(1 - Colorpicker.Value, 0, 0.955)

                local AlphaPositionX = MathClamp(Colorpicker.Alpha, 0, 0.955)
                    
                local HuePositionX = MathClamp(Colorpicker.Hue, 0, 0.955)

                Items["PaletteDragger"]:Tween(TweenInfo.new(Library.Tween.Time, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Position = UDim2New(PaletteValueX, 0, PaletteValueY, 0)})
                Items["HueDragger"]:Tween(TweenInfo.new(Library.Tween.Time, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Position = UDim2New(HuePositionX, 0, 0.5, 0)})
                Items["AlphaDragger"]:Tween(TweenInfo.new(Library.Tween.Time, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Position = UDim2New(AlphaPositionX, 0, 0.5, 0)})
                Colorpicker:Update()
            end

           Items["ColorpickerButton"]:Connect("InputBegan", function(Input)
    if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
        Colorpicker:SetOpen(not Colorpicker.IsOpen)
    end
end)

            Items["Palette"]:Connect("InputBegan", function(Input)
                if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                    SlidingPalette = true 

                    Colorpicker:SlidePalette(Input)

                    if PaletteChanged then
                        return
                    end

                    PaletteChanged = Input.Changed:Connect(function()
                        if Input.UserInputState == Enum.UserInputState.End then
                            SlidingPalette = false

                            PaletteChanged:Disconnect()
                            PaletteChanged = nil
                        end
                    end)
                end
            end)

            Items["HueInline"]:Connect("InputBegan", function(Input)
                if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                    SlidingHue = true 

                    Colorpicker:SlideHue(Input)

                    if HueChanged then
                        return
                    end

                    HueChanged = Input.Changed:Connect(function()
                        if Input.UserInputState == Enum.UserInputState.End then
                            SlidingHue = false

                            HueChanged:Disconnect()
                            HueChanged = nil
                        end
                    end)
                end
            end)

            Items["Alpha"]:Connect("InputBegan", function(Input)
                if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                    SlidingAlpha = true 

                    Colorpicker:SlideAlpha(Input)

                    if AlphaChanged then
                        return
                    end

                    AlphaChanged = Input.Changed:Connect(function()
                        if Input.UserInputState == Enum.UserInputState.End then
                            SlidingAlpha = false

                            AlphaChanged:Disconnect()
                            AlphaChanged = nil
                        end
                    end)
                end
            end)

            function AddColor(Color)
                --if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                    local SaveIndex = #Colorpicker.SavedColors + 1

                    local SavedColor = Instances:Create("TextButton", {
                        Parent = Items["SavedColors"].Instance,
                        Name = "\0",
                        FontFace = Library.Font,
                        TextColor3 = FromRGB(0, 0, 0),
                        BorderColor3 = FromRGB(0, 0, 0),
                        Text = "",
                        AutoButtonColor = false,
                        Size = UDim2New(0, 200, 0, 50),
                        BorderSizePixel = 0,
                        TextSize = Library.TextSize.Normal,
                        BackgroundTransparency = 1,
                        ZIndex = 4,
                        BackgroundColor3 = Color
                    })
                    
                    Instances:Create("UICorner", {
                        Parent = SavedColor.Instance,
                        Name = "\0",
                        CornerRadius = UDimNew(0, 10),
                    })                

                    local UIStroke = Instances:Create("UIStroke", {
                        Parent = SavedColor.Instance,
                        Name = "\0",
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                        Color = FromRGB(255, 255, 255),
                        Thickness = 1.5,
                        Transparency = 1
                    })

                    SavedColor:OnHover(function()
                        UIStroke:Tween(nil, {Transparency = 0})
                    end)

                    SavedColor:OnHoverLeave(function()
                        UIStroke:Tween(nil, {Transparency = 1})
                    end)
    
                    Colorpicker.SavedColors[SaveIndex] = {
                        Color = Color,
                        Alpha = Colorpicker.Alpha,
                    }
    
                    SavedColor:Connect("InputBegan", function(Input)
    if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
        local NewColorData = Colorpicker.SavedColors[SaveIndex]
        Colorpicker:Set(NewColorData.Color, NewColorData.Alpha)
    end
end)
SavedColor:Tween(nil, {BackgroundTransparency = 0})
--end
end

            local Colors = {
                ["Orange"] = FromRGB(245, 114, 66),
                ["Pink"] = FromRGB(245, 66, 191),
                ["Purple"] = FromRGB(124, 54, 245),
                ["Pink 2"] = FromRGB(202, 110, 255),
                ["Pink 3"] = FromRGB(250, 142, 239),
                ["Yellow"] = FromRGB(214, 206, 92),
                ["Orange 2"] = FromRGB(255, 93, 48),
                ["Orange 3"] = FromRGB(255, 169, 56),   
                ["Green"] = FromRGB(0, 171, 0),
                ["Blue"] = FromRGB(0, 116, 224),
                ["Maroon"] = FromRGB(120, 0, 76),
                ["Whiteish Pink"] = FromRGB(255, 194, 245),         
                ["White"] = FromRGB(255, 255, 255),
                ["Red"] = FromRGB(255, 0, 0),
                ["Sky Blue"] = FromRGB(171, 209, 255),
            }

            AddColor(Colors["Orange"])
            AddColor(Colors["Pink"])
            AddColor(Colors["Purple"])
            AddColor(Colors["Pink 2"])
            AddColor(Colors["Pink 3"])
            AddColor(Colors["Yellow"])
            AddColor(Colors["Orange 2"])
            AddColor(Colors["Orange 3"])
            AddColor(Colors["Green"])
            AddColor(Colors["Blue"])
            AddColor(Colors["Maroon"])
            AddColor(Colors["Whiteish Pink"]) -- had to do it in order
            AddColor(Colors["White"])
            AddColor(Colors["Red"])
            AddColor(Colors["Sky Blue"])

            Items["HEXInput"]:Connect("FocusLost", function()
                Colorpicker:Set(tostring(Items["HEXInput"].Instance.Text), Colorpicker.Alpha)
            end)

            Library:Connect(UserInputService.InputChanged, function(Input)
                if Input.UserInputType == Enum.UserInputType.MouseMovement or Input.UserInputType == Enum.UserInputType.Touch then
                    if SlidingPalette then 
                        Colorpicker:SlidePalette(Input)
                    end

                    if SlidingHue then
                        Colorpicker:SlideHue(Input)
                    end

                    if SlidingAlpha then
                        Colorpicker:SlideAlpha(Input)
                    end
                end
            end)

            Library:Connect(UserInputService.InputBegan, function(Input)
                if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                    if not Colorpicker.IsOpen then
                        return
                    end

                    if Library:IsMouseOverFrame(Items["ColorpickerWindow"]) or Library:IsMouseOverFrame(Items["PaletteIcon"]) and not Data.Section.IsSettings then
                        return
                    end

                    Colorpicker:SetOpen(false)
                end
            end)

            if Data.Default then
                Colorpicker:Set(Data.Default, Data.Alpha)
            end

            Library.SetFlags[Colorpicker.Flag] = function(Value, Alpha)
                Colorpicker:Set(Value, Alpha)
            end

            return Colorpicker, Items 
        end

        Library.KeybindList = function(self, Title)
            local KeybindList = { }
            Library.KeyList = KeybindList

            local Items = { } do 
                Items["KeybindsList"] = Instances:Create("Frame", {
                    Parent = Library.Holder.Instance,
                    Name = "\0",
                    BorderColor3 = FromRGB(0, 0, 0),
                    AnchorPoint = Vector2New(0, 0.5),
                    BackgroundTransparency = 0.30000001192092896,
                    Position = UDim2New(0, 20, 0.5, 20),
                    Size = UDim2New(0, 100, 0, 30),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.XY,
                    BackgroundColor3 = FromRGB(27, 25, 29),
                    Visible = false,
                })  Items["KeybindsList"]:AddToTheme({BackgroundColor3 = "Section Background"})

                Items["KeybindsList"]:MakeDraggable()
                
                Instances:Create("UICorner", {
                    Parent = Items["KeybindsList"].Instance,
                    Name = "\0"
                })
                
                Items["Top"] = Instances:Create("Frame", {
                    Parent = Items["KeybindsList"].Instance,
                    Name = "\0",
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(1, 12, 0, 40),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(31, 31, 36)
                })  Items["Top"]:AddToTheme({BackgroundColor3 = "Section Background 2"})
                
                Items["Icon"] = Instances:Create("ImageLabel", {
                    Parent = Items["Top"].Instance,
                    Name = "\0",
                    ImageColor3 = FromRGB(255, 255, 255),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(0, 21, 0, 20),
                    AnchorPoint = Vector2New(0, 0.5),
                    Image = "rbxassetid://81598136527047",
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 15, 0.5, 0),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })
                
                Instances:Create("UIGradient", {
                    Parent = Items["Icon"].Instance,
                    Name = "\0",
                    Color = RGBSequence{RGBSequenceKeypoint(0, FromRGB(131, 131, 131)), RGBSequenceKeypoint(1, FromRGB(255, 255, 255))}
                }):AddToTheme({Color = function()
                    return RGBSequence{RGBSequenceKeypoint(0, Library.Theme.Accent), RGBSequenceKeypoint(1, Library.Theme.AccentGradient)}
                end})
                
                Items["Title"] = Instances:Create("TextLabel", {
                    Parent = Items["Top"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(248, 248, 248),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = Title,
                    AutomaticSize = Enum.AutomaticSize.X,
                    AnchorPoint = Vector2New(0, 0.5),
                    Size = UDim2New(0, 0, 0, 15),
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 45, 0.5, -1),
                    BorderSizePixel = 0,
                    ZIndex = 2,
                    TextSize = Library.TextSize.Medium,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Title"]:AddToTheme({TextColor3 = "Text"})
                
                Instances:Create("UICorner", {
                    Parent = Items["Top"].Instance,
                    Name = "\0"
                })
                
                Instances:Create("Frame", {
                    Parent = Items["Top"].Instance,
                    Name = "\0",
                    AnchorPoint = Vector2New(0, 1),
                    Position = UDim2New(0, 0, 1, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(0, 10, 0, 5),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(31, 31, 36)
                }):AddToTheme({BackgroundColor3 = "Section Background 2"})
                
                Instances:Create("Frame", {
                    Parent = Items["Top"].Instance,
                    Name = "\0",
                    AnchorPoint = Vector2New(1, 1),
                    Position = UDim2New(1, 0, 1, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(0, 10, 0, 5),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(31, 31, 36)
                }):AddToTheme({BackgroundColor3 = "Section Background 2"})
                
                Items["Content"] = Instances:Create("Frame", {
                    Parent = Items["KeybindsList"].Instance,
                    Name = "\0",
                    BorderColor3 = FromRGB(0, 0, 0),
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 0, 0, 40),
                    Size = UDim2New(1, 12, 0, 0),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.Y,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })

                Instances:Create("UIListLayout", {
                    Parent = Items["Content"].Instance,
                    Name = "\0",
                    Padding = UDimNew(0, 4),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })
                
                Instances:Create("UIPadding", {
                    Parent = Items["Content"].Instance,
                    Name = "\0",
                    PaddingTop = UDimNew(0, 8),
                    PaddingBottom = UDimNew(0, 8),
                    PaddingRight = UDimNew(0, 8),
                    PaddingLeft = UDimNew(0, 8)
                })
                
                Instances:Create("UIPadding", {
                    Parent = Items["KeybindsList"].Instance,
                    Name = "\0",
                    PaddingRight = UDimNew(0, 12)
                })                
            end

            function KeybindList:SetVisibility(Bool)
                Items["KeybindsList"].Instance.Visible = Bool
            end

            function KeybindList:Add(Name, Key)
                local NewKey = Instances:Create("TextButton", {
                    Parent = Items["Content"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(0, 0, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    BackgroundTransparency = 1,
                    Size = UDim2New(1, 0, 0, 20),
                    BorderSizePixel = 0,
                    TextSize = Library.TextSize.Normal,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })
                
                local NewKeyAccent = Instances:Create("Frame", {
                    Parent = NewKey.Instance,
                    Name = "\0",
                    BorderColor3 = FromRGB(0, 0, 0),
                    AnchorPoint = Vector2New(0, 0.5),
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 0, 0.5, 0),
                    Size = UDim2New(0, 6, 0, 6),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })

                Instances:Create("UIGradient",{
                    Parent = NewKeyAccent.Instance,
                    Name = "\0",
                    Rotation = -115,
                    Color = RGBSequence{RGBSequenceKeypoint(0, FromRGB(255, 255, 255)), RGBSequenceKeypoint(1, FromRGB(143, 143, 143))}
                }):AddToTheme({Color = function()
                    return RGBSequence{RGBSequenceKeypoint(0, Library.Theme.Accent), RGBSequenceKeypoint(1, Library.Theme.AccentGradient)}
                end})
                
                Instances:Create("UICorner", {
                    Parent = NewKeyAccent.Instance,
                    Name = "\0"
                })
                
                local NewKeyText = Instances:Create("TextLabel", {
                    Parent = NewKey.Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(255, 255, 255),
                    TextTransparency = 0.30000001192092896,
                    Text = Name .. " ["..Key.."]",
                    Size = UDim2New(0, 0, 0, 15),
                    AnchorPoint = Vector2New(0, 0.5),
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 0, 0.5, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.X,
                    TextSize = Library.TextSize.Normal,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  NewKeyText:AddToTheme({TextColor3 = "Text"})

                function NewKey:Set(Name, Key)
                    NewKeyText.Instance.Text = Name .. " ["..Key.."]"
                end

                function NewKey:SetStatus(Bool)
                    if Bool then 
                        NewKeyText:Tween(nil, {Position = UDim2New(0, 15, 0.5, 0), TextTransparency = 0})
                        NewKeyAccent:Tween(nil, {BackgroundTransparency = 0})
                    else
                        NewKeyText:Tween(nil, {Position = UDim2New(0, 0, 0.5, 0), TextTransparency = 0.3})
                        NewKeyAccent:Tween(nil, {BackgroundTransparency = 1})
                    end
                end

                return NewKey
            end

            return KeybindList
        end

        Library.Notification = function(self, Data)
            local Items = { } do 
												Data = Data or { }  
                Data.Duration = tonumber(Data.Duration) or tonumber(Data.Time) or 5
                Data.Title = Data.Title or Data.Name or "Notification"
                Data.Description = Data.Description or Data.Text or ""
                Items["Notification"] = Instances:Create("Frame", {
                    Parent = Library.NotifHolder.Instance,
                    Name = "\0",
                    BackgroundTransparency = 0.3499999940395355,
                    BorderColor3 = FromRGB(0, 0, 0),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.XY,
                    BackgroundColor3 = FromRGB(27, 25, 29)
                })

                local MaxNotifWidth = math.min(340, Camera.ViewportSize.X - 40)

Instances:Create("UISizeConstraint", {
    Parent = Items["Notification"].Instance,
    Name = "\0",
    MaxSize = Vector2New(MaxNotifWidth, math.huge)
})

                Instances:Create("UIStroke", {
                    Parent = Items["Notification"].Instance,
                    Name = "\0",
                    Color = FromRGB(42, 44, 52),
                    Thickness = 1,
                    Transparency = 0.35,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                }):AddToTheme({Color = "Outline"})
                
                Items["Title"] = Instances:Create("TextLabel", {
                    Parent = Items["Notification"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(255, 255, 255),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = Data.Title,
                    BackgroundTransparency = 1,
                    Size = UDim2New(0, 0, 0, 15),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.XY,
                    TextWrapped = true,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextSize = Library.TextSize.Normal,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Title"]:AddToTheme({TextColor3 = "Text"})
                
                Instances:Create("UIPadding", {
                    Parent = Items["Notification"].Instance,
                    Name = "\0",
                    PaddingTop = UDimNew(0, 8),
                    PaddingBottom = UDimNew(0, 8),
                    PaddingRight = UDimNew(0, 8),
                    PaddingLeft = UDimNew(0, 8)
                })
                
                Instances:Create("UICorner", {
                    Parent = Items["Notification"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 5)
                })
                
                Items["Description"] = Instances:Create("TextLabel", {
                    Parent = Items["Notification"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(255, 255, 255),
                    TextTransparency = 0.30000001192092896,
                    Text = Data.Description,
                    Size = UDim2New(0, 0, 0, 15),
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 0, 0, 20),
                    BorderColor3 = FromRGB(0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.XY,
                    TextWrapped = true,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextSize = Library.TextSize.Normal,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Description"]:AddToTheme({TextColor3 = "Text"})

                Instances:Create("UISizeConstraint", {
    Parent = Items["Description"].Instance,
    Name = "\0",
    MaxSize = Vector2New(MaxNotifWidth - 40, math.huge)
})
                
                Items["Accent"] = Instances:Create("Frame", {
                    Parent = Items["Notification"].Instance,
                    Name = "\0",
                    AnchorPoint = Vector2New(0, 1),
                    Position = UDim2New(0, 0, 1, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(0, 0, 0, 6),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })
                
                Instances:Create("UICorner", {
                    Parent = Items["Accent"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(1, 0)
                })
                
                Instances:Create("UIGradient", {
                    Parent = Items["Accent"].Instance,
                    Name = "\0",
                    Color = RGBSequence{RGBSequenceKeypoint(0, FromRGB(255, 255, 255)), RGBSequenceKeypoint(1, FromRGB(143, 143, 143))}
                }):AddToTheme({Color = function()
                    return RGBSequence{RGBSequenceKeypoint(0, Library.Theme.Accent), RGBSequenceKeypoint(1, Library.Theme.AccentGradient)}
                end})
                
                Items["Icon"] = Instances:Create("ImageLabel", {
                    Parent = Items["Notification"].Instance,
                    Name = "\0",
                    ImageColor3 = FromRGB(255, 255, 255),
                    BorderColor3 = FromRGB(0, 0, 0),
                    AnchorPoint = Vector2New(1, 0),
                    Image = Library:ResolveImage(Data.Icon),
                    BackgroundTransparency = 1,
                    Position = UDim2New(1, 0, 0, 0),
                    Size = UDim2New(0, 16, 0, 16),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })
                
                if not Data.IconColor then
                    Instances:Create("UIGradient", {
                        Parent = Items["Icon"].Instance,
                        Name = "\0",
                        Rotation = -115,
                        Color = RGBSequence{RGBSequenceKeypoint(0, FromRGB(255, 255, 255)), RGBSequenceKeypoint(1, FromRGB(143, 143, 143))}
                    }):AddToTheme({Color = function()
                        return RGBSequence{RGBSequenceKeypoint(0, Library.Theme.Accent), RGBSequenceKeypoint(1, Library.Theme.AccentGradient)}
                    end})             
                else
                    Instances:Create("UIGradient", {
                        Parent = Items["Icon"].Instance,
                        Name = "\0",
                        Rotation = -115,
                        Color = RGBSequence{RGBSequenceKeypoint(0, Data.IconColor.Start), RGBSequenceKeypoint(1, Data.IconColor.End)}
                    })         
                end   
            end

            local Size = Items["Notification"].Instance.AbsoluteSize
            Items["Notification"].Instance.Size = UDim2New(0, 0, 0, 0)

            for Index, Value in Items do 
                if Value.Instance:IsA("Frame") then
                    Value.Instance.BackgroundTransparency = 1
                elseif Value.Instance:IsA("TextLabel") then 
                    Value.Instance.TextTransparency = 1
                elseif Value.Instance:IsA("ImageLabel") then 
                    Value.Instance.ImageTransparency = 1
                end
            end 
            
            task.wait(0.2)

            Items["Notification"].Instance.AutomaticSize = Enum.AutomaticSize.Y

            Library:Thread(function()
                for Index, Value in Items do 
                    if Value.Instance:IsA("Frame") then
                        Value:Tween(TweenInfo.new(1, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out, 0, false, 0), {BackgroundTransparency = 0})
                    elseif Value.Instance:IsA("TextLabel") then 
                        Value:Tween(TweenInfo.new(1, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out, 0, false, 0), {TextTransparency = 0})
                    elseif Value.Instance:IsA("ImageLabel") then 
                        Value:Tween(TweenInfo.new(1, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out, 0, false, 0), {ImageTransparency = 0})
                    end
                end

                Items["Notification"]:Tween(TweenInfo.new(1, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out, 0, false, 0), {Size = UDim2New(0, Size.X, 0, Size.Y)})
                Items["Accent"]:Tween(TweenInfo.new(Data.Duration, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), {Size = UDim2New(1, 0, 0, 6)})

                task.delay(Data.Duration + 0.15, function()
                    for Index, Value in Items do 
                        if Value.Instance:IsA("Frame") then
                            Value:Tween(nil, {BackgroundTransparency = 1})
                        elseif Value.Instance:IsA("TextLabel") then 
                            Value:Tween(nil, {TextTransparency = 1})
                        elseif Value.Instance:IsA("ImageLabel") then 
                            Value:Tween(nil, {ImageTransparency = 1})
                        end
                    end

                    Items["Notification"]:Tween(TweenInfo.new(1, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out, 0, false, 0), {Size = UDim2New(0, 0, 0, 0)})
                    task.wait(0.5)
                    Items["Notification"]:Clean()
                end)
            end)
        end

        Library.Upper = function(self, Text)
            Text = tostring(Text or "")
            local Ok, Result = pcall(function()
                local Out = { }
                for _, Code in utf8.codes(Text) do
                    if Code >= 0x430 and Code <= 0x44F then
                        Code = Code - 0x20
                    elseif Code == 0x451 then
                        Code = 0x401
                    elseif Code >= 97 and Code <= 122 then
                        Code = Code - 32
                    end
                    Out[#Out + 1] = utf8.char(Code)
                end
                return table.concat(Out)
            end)
            return Ok and Result or string.upper(Text)
        end

        Library.Window = function(self, Data)
            Data = Data or { }

            local Window = {
                Name = Data.Name or Data.name or "Window",
                SubName = Data.SubName or Data.subname or "Fine-tuning for sure wins",
                Logo = Data.Logo or Data.logo or "1l20959262762131",
                
                Pages = { },
                Items = { },
                IsOpen = false,
                CurrentAlignment = "LeftTabs"
            }

            local Items = { } do
                Items["MainFrame"] = Instances:Create("Frame", {
                    Active = true,
                   Parent = Library.Holder.Instance,
                    Name = "\0",
                    BorderColor3 = FromRGB(0, 0, 0),
                    AnchorPoint = Vector2New(0.5, 0.5),
                    BackgroundTransparency = 1,
                    Position = UDim2New(0.5, 0, 0.5, 0),
                    Size = UDim2New(0, 860, 0, 590),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(27, 25, 29)
                })

                                                Items["BackgroundHolder"] = Instances:Create("Frame", {
    Parent = Items["MainFrame"].Instance, -- child of MainFrame
    Name = "\0",
    AnchorPoint = Vector2New(0, 0),
    BackgroundTransparency = 1,
    Position = UDim2New(0, -225, 0, 0),
    Size = UDim2New(1, 225, 1, 0),
    ZIndex = 1,
    BorderSizePixel = 0,
    ClipsDescendants = true,                                                    
    BackgroundColor3 = FromRGB(0, 0, 0)
})

Instances:Create("UICorner", {
    Parent = Items["BackgroundHolder"].Instance,
    Name = "\0",
    CornerRadius = UDimNew(0, 14)
})

Items["DefaultBackdrop"] = Instances:Create("Frame", {
    Parent = Items["BackgroundHolder"].Instance,
    Name = "DefaultBackdrop",
    Size = UDim2New(1, 0, 1, 0),
    Position = UDim2New(0, 0, 0, 0),
    BorderSizePixel = 0,
    ZIndex = -2,
    BackgroundTransparency = 0,
    BackgroundColor3 = FromRGB(12, 12, 14)
})  Items["DefaultBackdrop"]:AddToTheme({BackgroundColor3 = "Background"})

Instances:Create("UICorner", {
    Parent = Items["DefaultBackdrop"].Instance,
    Name = "\0",
    CornerRadius = UDimNew(0, 14)
})

                                                
                Items["Shadow"] = Instances:Create("ImageLabel", {
                    Parent = Items["MainFrame"].Instance,
                    Name = "\0",
                    BackgroundTransparency = 1,
                    Image = "rbxassetid://6014261993",
                    ImageColor3 = FromRGB(0, 0, 0),
                    ImageTransparency = 0.42,
                    ScaleType = Enum.ScaleType.Slice,
                    SliceCenter = RectNew(49, 49, 450, 450),
                    AnchorPoint = Vector2New(0.5, 0.5),
                    Position = UDim2New(0.5, -112, 0.5, 6),
                    Size = UDim2New(1, 285, 1, 60),
                    ZIndex = -3,
                    BorderSizePixel = 0
                })

                Library.WindowShadow = Items["Shadow"]

                Instances:Create("UIStroke", {
                    Parent = Items["BackgroundHolder"].Instance,
                    Name = "\0",
                    Color = FromRGB(59, 130, 246),
                    Thickness = 1,
                    Transparency = 0.2,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                }):AddToTheme({Color = "Outline"})

                Library.UIScaleMultiplier = Library.UIScaleMultiplier or 1

                local function BaseScale()
                    if IsMobile then
                        return math.clamp(Camera.ViewportSize.X / 1280, 0.55, 0.95)
                    end

                    return 1
                end

                Items["Scale"] = Instances:Create("UIScale", {
                    Parent = Items["MainFrame"].Instance,
                    Name = "OpenScale",
                    Scale = BaseScale() * Library.UIScaleMultiplier
                })

                Library.TargetScale = BaseScale() * Library.UIScaleMultiplier

                Library.GetMenuScale = function()
                    return Items["Scale"].Instance.Scale
                end

                function Library:ApplyUIScale(Multiplier)
                    Library.UIScaleMultiplier = Multiplier or Library.UIScaleMultiplier or 1
                    Library.TargetScale = BaseScale() * Library.UIScaleMultiplier

                    Items["Scale"]:Tween(
                        TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
                        {Scale = Library.TargetScale}
                    )

                    if Library.FitWindow then
                        Library.FitWindow(Library.TargetScale)
                    end
                end

                Library:Connect(Camera:GetPropertyChangedSignal("ViewportSize"), function()
                    Library:ApplyUIScale()
                end)

            
local V = Camera.ViewportSize
local MaxW = math.min(1000, V.X - 40)
local MaxH = math.min(750,  V.Y - 40)
local DefW = math.clamp(math.floor(V.X * 0.72), 520, 880)
local DefH = math.clamp(math.floor(V.Y * 0.75), 420, 600)

Items["MainFrame"]:MakeResizeable(
    Vector2New(IsMobile and 460 or 650, IsMobile and 380 or 520),
    Vector2New(MaxW, MaxH),
    Window
)
Items["MainFrame"].Instance.Size = UDim2New(0, DefW, 0, DefH)
                                                
                Library:MakeBlurred(Items["MainFrame"], Window)
                
                Items["LeftTabs"] = Instances:Create("ScrollingFrame", {
                    Active = true,
    Parent = Items["MainFrame"].Instance,
    Name = "\0",
    Visible = true,
    BorderColor3 = FromRGB(0, 0, 0),
    AnchorPoint = Vector2New(1, 0),
    BackgroundTransparency = 0.82,
Position = UDim2New(0, -6, 0, 6),
Size = UDim2New(0, 213, 1, -12),
    ZIndex = 2,
    BorderSizePixel = 0,
    BackgroundColor3 = FromRGB(27, 25, 29),
    
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
    CanvasSize = UDim2New(0, 0, 0, 0),
    ScrollBarThickness = IsMobile and 6 or 4,
    ScrollBarImageTransparency = 0.6,
    ScrollBarImageColor3 = FromRGB(255, 255, 255),
    ScrollingDirection = Enum.ScrollingDirection.Y,
    
    MidImage = "rbxassetid://3570695787",
    TopImage = "rbxassetid://3570695787",
    BottomImage = "rbxassetid://3570695787",
})

                Library:MakeBlurred(Items["LeftTabs"], Window)

                local Gui = Items["MainFrame"].Instance

                local Dragging = false 
                local DragStart
                local StartPosition 
                local DragInput
    
                local Set = function(Input)
                    local DragDelta = Input.Position - DragStart
                    local Area = GetScreenArea()
                    local S = Library.GetMenuScale and Library.GetMenuScale() or 1
                    local Abs = Gui.AbsoluteSize
                    local TabsOut = 225 * S
                    local Keep = 60

                    local TargetX = StartPosition.X.Offset + DragDelta.X
                    local TargetY = StartPosition.Y.Offset + DragDelta.Y
                    local MinX = Keep - Abs.X
                    TargetX = MathClamp(TargetX, MinX, math.max(MinX, Area.X - Keep + TabsOut))
                    TargetY = MathClamp(TargetY, 0, math.max(0, Area.Y - Keep))

                    if IsMobile then
                        Gui.Position = UDim2New(StartPosition.X.Scale, TargetX, StartPosition.Y.Scale, TargetY)
                    else
                        local Target = UDim2New(StartPosition.X.Scale, TargetX, StartPosition.Y.Scale, TargetY)

                        Window.DragTween = Items["MainFrame"]:Tween(
                            TweenInfo.new(0.08, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
                            {Position = Target}
                        )
                        Window.DragTarget = Target
                    end
                end

                local function BeginDrag(Input)
                    if Input.UserInputType ~= Enum.UserInputType.MouseButton1 and Input.UserInputType ~= Enum.UserInputType.Touch then
                        return
                    end

                    if Window.Minimized then
                        return
                    end

                    Dragging = true
                    DragInput = Input
                    DragStart = Input.Position
                    StartPosition = Gui.Position

                    local Conn
                    Conn = Input.Changed:Connect(function()
                        if Input.UserInputState == Enum.UserInputState.End then
                            if DragInput == Input then
                                Dragging = false
                                DragInput = nil
                            end
                            Conn:Disconnect()
                        end
                    end)
                end

                local function BeginDragMouseOnly(Input)
                    if Input.UserInputType ~= Enum.UserInputType.MouseButton1 then
                        return
                    end

                    BeginDrag(Input)
                end

                if UserInputService.TouchEnabled then
                    Items["DragHandle"] = Instances:Create("Frame", {
                        Parent = Items["MainFrame"].Instance,
                        Name = "\0",
                        Active = true,
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        Position = UDim2New(0, 0, 0, 0),
                        Size = UDim2New(1, -120, 0, 55),
                        ZIndex = 3
                    })

                    Items["DragHandle"]:Connect("InputBegan", BeginDrag)
                end

                if not IsMobile then
                    Items["MainFrame"]:Connect("InputBegan", BeginDragMouseOnly)
                    Items["LeftTabs"]:Connect("InputBegan", BeginDragMouseOnly)
                end
    
                Library:Connect(UserInputService.InputChanged, function(Input)
                    if not Dragging or Window.Minimized then return end
                    if Input.UserInputType == Enum.UserInputType.MouseMovement
                        or (Input.UserInputType == Enum.UserInputType.Touch and Input == DragInput) then
                        Set(Input)
                    end
                end)

                function Window:StopDrag()
                    Dragging = false
                    DragInput = nil

                    local Active = Window.DragTween and Window.DragTween.Tween

                    if Active and Active.PlaybackState == Enum.PlaybackState.Playing then
                        pcall(function() Active:Cancel() end)

                        if Window.DragTarget then
                            Gui.Position = Window.DragTarget
                        end
                    end

                    Window.DragTween = nil
                    Window.DragTarget = nil
                end

                -- every touch device gets the button, even if it was detected as PC
                if IsMobile or UserInputService.TouchEnabled then
                    Items["FloatingButton"] = Instances:Create("TextButton", {
                        Parent = Library.Holder.Instance,
                        Text = "",
                        AutoButtonColor = false,
                        Name = "\0",
                        Position = UDim2New(0, 16, 0, 8 + game:GetService("GuiService"):GetGuiInset().Y),
                        AnchorPoint = Vector2New(0, 0),
                        Visible = true,
                        BorderColor3 = FromRGB(0, 0, 0),
                        Size = UDim2New(0, 56, 0, 56),
                        BorderSizePixel = 0,
                        BackgroundTransparency = 0.25,
                        ZIndex = 127,
                        BackgroundColor3 = Library.Theme.Background
                    })  Items["FloatingButton"]:AddToTheme({BackgroundColor3 = "Background"})

                    local Gui = Items["FloatingButton"].Instance

                    local Dragging = false 
                    local DragStart
                    local StartPosition 
        
                    local Set = function(Input)
                        local DragDelta = Input.Position - DragStart
                        local Area = GetScreenArea()
                        local NewX = MathClamp(StartPosition.X.Offset + DragDelta.X, 0, math.max(0, Area.X - 56))
                        local NewY = MathClamp(StartPosition.Y.Offset + DragDelta.Y, 0, math.max(0, Area.Y - 56))
                        Items["FloatingButton"]:Tween(TweenInfo.new(0.16, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Position = UDim2New(StartPosition.X.Scale, NewX, StartPosition.Y.Scale, NewY)})
                    end
        
                    local DragInput

                    Items["FloatingButton"]:Connect("InputBegan", function(Input)
                        if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                            Dragging = true
                            DragInput = Input
        
                            DragStart = Input.Position
                            StartPosition = Gui.Position
        
                            Input.Changed:Connect(function()
                                if Input.UserInputState == Enum.UserInputState.End then
                                    Dragging = false
                                end
                            end)
                        end
                    end)

                    Instances:Create("UICorner", {
                        Parent = Items["FloatingButton"].Instance,
                        Name = "\0",
                        CornerRadius = UDimNew(1, 0)
                    })

                    Instances:Create("UIStroke", {
                        Parent = Items["FloatingButton"].Instance,
                        Name = "\0",
                        Thickness = 1,
                        Transparency = 0.55,
                        Color = Library.Theme.Accent,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                    }):AddToTheme({Color = "Accent"})
        
                    Library:Connect(UserInputService.InputChanged, function(Input)
                        if not Dragging then return end
                        if Input.UserInputType == Enum.UserInputType.MouseMovement
                            or (Input.UserInputType == Enum.UserInputType.Touch and Input == DragInput) then
                            Set(Input)
                        end
                    end)

                    Items["FloatingLogo"] = Instances:Create("ImageLabel", {
                        Parent = Items["FloatingButton"].Instance,
                        BorderColor3 = FromRGB(0, 0, 0),
                        Name = "\0",
                        Image = Library:ResolveImage(Window.Logo),
                        BackgroundTransparency = 1,
                        AnchorPoint = Vector2New(0.5, 0.5),
                        Position = UDim2New(0.5, 0, 0.5, 0),
                        ZIndex = 127,
                        Size = UDim2New(1, -25, 1, -25),
                        BorderSizePixel = 0,
                        BackgroundColor3 = FromRGB(255, 255, 255)
                    })
        
                end

                Items["PagePlaceholder"] = Instances:Create("Frame", {
                    Parent = Items["MainFrame"].Instance,
                    Name = "\0",
                    Visible = true,
                    BorderColor3 = FromRGB(0, 0, 0),
                    AnchorPoint = Vector2New(0, 0),
                    BackgroundTransparency = 1,
                    Size = UDim2New(0, 0, 0, 0),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })
                
                Instances:Create("UIListLayout", {
                    Parent = Items["LeftTabs"].Instance,
                    Name = "\0",
                    Padding = UDimNew(0, 4),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })
                
                Instances:Create("UIPadding", {
                    Parent = Items["LeftTabs"].Instance,
                    Name = "\0",
                    PaddingTop = UDimNew(0, 10),
                    PaddingBottom = UDimNew(0, 16),
                    PaddingRight = UDimNew(0, 12),
                    PaddingLeft = UDimNew(0, 12)
                })

                Items["LeftTabs"]:AddToTheme({ScrollBarImageColor3 = "Accent", BackgroundColor3 = "Background 2"})

                Instances:Create("UIStroke", {
                    Parent = Items["LeftTabs"].Instance,
                    Name = "\0",
                    Thickness = 1,
                    Transparency = 0.35,
                    Color = Library.Theme.Outline,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                }):AddToTheme({Color = "Outline"})

Library:AutoHideScrollbar(Items["LeftTabs"], 0.6, 0.3)
-- ==================== CATEGORY SYSTEM ====================
Window.Categories = {}

function Window:Category(Name)
    local TAB_HEIGHT = 48
    local TAB_PADDING = 8
    local OpenInfo = TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)

    local Category = {
        Name = Name,
        Open = true,
        Elements = {},
    }

    local Holder = Instances:Create("Frame", {
        Parent = Items["LeftTabs"].Instance,
        Name = "\0",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2New(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        ZIndex = 2
    })

    Instances:Create("UIListLayout", {
        Parent = Holder.Instance,
        Name = "\0",
        Padding = UDimNew(0, 6),
        SortOrder = Enum.SortOrder.LayoutOrder
    })

    Instances:Create("UIPadding", {
        Parent = Holder.Instance,
        Name = "\0",
        PaddingTop = UDimNew(0, 14),
        PaddingBottom = UDimNew(0, 4)
    })

    local Header = Instances:Create("TextButton", {
        Parent = Holder.Instance,
        Name = "\0",
        Text = "",
        AutoButtonColor = false,
        BackgroundColor3 = FromRGB(23, 25, 31),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2New(1, 0, 0, 24),
        LayoutOrder = 1,
        ZIndex = 2
    })  Header:AddToTheme({BackgroundColor3 = "Section Background 2"})

    Instances:Create("UICorner", {
        Parent = Header.Instance,
        Name = "\0",
        CornerRadius = UDimNew(0, 5)
    })

    local HeaderText = Instances:Create("TextLabel", {
        Parent = Header.Instance,
        Name = "\0",
        FontFace = Library.FontBold or Library.Font,
        Text = Library:Upper(Name),
        TextColor3 = FromRGB(240, 240, 240),
        TextTransparency = 0.55,
        TextSize = Library.TextSize.Small - 1,
        TextXAlignment = Enum.TextXAlignment.Left,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        AnchorPoint = Vector2New(0, 0.5),
        Position = UDim2New(0, 10, 0.5, 0),
        Size = UDim2New(1, -36, 0, 15),
        ZIndex = 3
    })  HeaderText:AddToTheme({TextColor3 = "Text"})

    local Arrow = Instances:Create("ImageLabel", {
        Parent = Header.Instance,
        Name = "\0",
        Image = "rbxassetid://123317177279443",
        ImageColor3 = FromRGB(141, 141, 150),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        AnchorPoint = Vector2New(1, 0.5),
        Position = UDim2New(1, -8, 0.5, 0),
        Size = UDim2New(0, 10, 0, 5),
        ImageTransparency = 0.4,
        Rotation = 0,
        ZIndex = 3
    })

    local Content = Instances:Create("Frame", {
        Parent = Holder.Instance,
        Name = "\0",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ClipsDescendants = true,
        Size = UDim2New(1, 0, 0, 0),
        LayoutOrder = 2,
        Visible = false,
        ZIndex = 2
    })

    Instances:Create("UIListLayout", {
        Parent = Content.Instance,
        Name = "\0",
        Padding = UDimNew(0, TAB_PADDING),
        SortOrder = Enum.SortOrder.LayoutOrder
    })

    Category.Frame = Holder
    Category.Button = Header
    Category.CollapseButton = Arrow
    Category.Content = Content

    TableInsert(Window.Categories, Category)

    local function ContentHeight()
        local Count = #Category.Elements
        if Count == 0 then
            return 0
        end
        return Count * TAB_HEIGHT + (Count - 1) * TAB_PADDING
    end

    local Token = 0

    function Category:Refresh()
        if Category.Open then
            Content.Instance.Visible = #Category.Elements > 0
            Content.Instance.Size = UDim2New(1, 0, 0, ContentHeight())
        end
    end

    function Category:AddPage(Page)
        TableInsert(Category.Elements, Page)
        local TabInst = Page.TabButton and Page.TabButton.Instance
        if TabInst then
            TabInst.LayoutOrder = #Category.Elements
            TabInst.Parent = Content.Instance
        end
        Category:Refresh()
    end

    function Category:SetOpen(Bool)
        Category.Open = Bool
        Token = Token + 1
        local MyToken = Token

        Arrow:Tween(OpenInfo, {Rotation = Bool and 0 or -90})
        HeaderText:Tween(OpenInfo, {TextTransparency = Bool and 0.55 or 0.7})

        if Bool then
            Content.Instance.Visible = #Category.Elements > 0
            Content:Tween(OpenInfo, {Size = UDim2New(1, 0, 0, ContentHeight())})
        else
            Content:Tween(OpenInfo, {Size = UDim2New(1, 0, 0, 0)})
            task.delay(OpenInfo.Time, function()
                if Token == MyToken and not Category.Open then
                    Content.Instance.Visible = false
                end
            end)
        end
    end

    Header:OnHover(function()
        HeaderText:Tween(nil, {TextTransparency = 0.25})
        Arrow:Tween(nil, {ImageTransparency = 0})
    end)

    Header:OnHoverLeave(function()
        HeaderText:Tween(nil, {TextTransparency = Category.Open and 0.55 or 0.7})
        Arrow:Tween(nil, {ImageTransparency = 0.4})
    end)

    Library:TapConnect(Header, function()
        Category:SetOpen(not Category.Open)
    end)

    return Category
end
                Items["Logo"] = Instances:Create("ImageLabel", {
                    Parent = Items["MainFrame"].Instance,
                    Name = "\0",
                    ImageColor3 = FromRGB(255, 255, 255),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(0, 34, 0, 34),
                    Image = Library:ResolveImage(Window.Logo),
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 14, 0, 11),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                }) 
                                                Items["Logo"].Instance.ImageColor3 = Color3.fromRGB(255, 255, 255)

                
                Items["Title"] = Instances:Create("TextLabel", {
                    Parent = Items["MainFrame"].Instance,
                    Name = "\0",
                    FontFace = Library.FontBold or Library.Font,
                    TextColor3 = FromRGB(240, 240, 240),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = Window.Name,
                    AutomaticSize = Enum.AutomaticSize.X,
                    Size = UDim2New(0, 0, 0, 15),
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 58, 0, 12),
                    BorderSizePixel = 0,
                    ZIndex = 2,
                    TextSize = Library.TextSize.Large,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Title"]:AddToTheme({TextColor3 = "Text"})
                
                Items["SubTitle"] = Instances:Create("TextLabel", {
                    Parent = Items["MainFrame"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(240, 240, 240),
                    TextTransparency = 0.5,
                    Text = Window.SubName,
                    AutomaticSize = Enum.AutomaticSize.X,
                    Size = UDim2New(0, 0, 0, 15),
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 58, 0, 31),
                    BorderColor3 = FromRGB(0, 0, 0),
                    ZIndex = 2,
                    TextSize = Library.TextSize.Normal,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["SubTitle"]:AddToTheme({TextColor3 = "Text"})

                Items["Content"] = Instances:Create("Frame", {
    Parent = Items["MainFrame"].Instance,
    Name = "\0",
    BorderColor3 = FromRGB(0, 0, 0),
    BackgroundTransparency = 0.82,
    Position = UDim2New(0, 6, 0, 55),
    Size = UDim2New(1, -12, 1, -61),
    ZIndex = 2,
    BorderSizePixel = 0,
    ClipsDescendants = true,
    BackgroundColor3 = FromRGB(27, 25, 29)
})  Items["Content"]:AddToTheme({BackgroundColor3 = "Background 2"})
Instances:Create("UICorner", {
    Parent = Items["Content"].Instance,
    Name = "\0",
    CornerRadius = UDimNew(0, 12)
})

                                                Instances:Create("UIStroke", {
    Parent = Items["Content"].Instance, Name = "\0",
    Thickness = 1, Transparency = 0.35,
    Color = Library.Theme.Outline,
    ApplyStrokeMode = Enum.ApplyStrokeMode.Border
}):AddToTheme({Color = "Outline"})

                Items["CloseButton"] = Instances:Create("TextButton", {
                    Parent = Items["MainFrame"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(0, 0, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    AnchorPoint = Vector2New(1, 0),
                    BorderSizePixel = 0,
                    BackgroundTransparency = 0.20000000298023224,
                    Position = UDim2New(1, -12, 0, 10),
Size = UDim2New(0, IsMobile and 38 or 32, 0, IsMobile and 38 or 32),
                    ZIndex = 2,
                    TextSize = Library.TextSize.Normal,
                    BackgroundColor3 = FromRGB(27, 25, 29)
                })  Items["CloseButton"]:AddToTheme({BackgroundColor3 = "Element"})
                
                Instances:Create("UICorner", {
                    Parent = Items["CloseButton"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 8)
                })
                
                Items["CloseIcon"] = Instances:Create("ImageLabel", {
                    Parent = Items["CloseButton"].Instance,
                    Name = "\0",
                    ImageColor3 = FromRGB(240, 240, 240),
                    ImageTransparency = 0.30000001192092896,
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(0, 11, 0, 11),
                    AnchorPoint = Vector2New(0.5, 0.5),
                    Image = "rbxassetid://130510492706892",
                    BackgroundTransparency = 1,
                    Position = UDim2New(0.5, 0, 0.5, 0),
                    ZIndex = 3,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["CloseIcon"]:AddToTheme({ImageColor3 = "Text"})        
                
                Library:TapConnect(Items["CloseButton"], function()
                    Library:Unload()
                end)
                Items["CloseIconAccent"] = Instances:Create("Frame", {
                    Parent = Items["CloseButton"].Instance,
                    Name = "\0",
                    BorderColor3 = FromRGB(0, 0, 0),
                    AnchorPoint = Vector2New(0.5, 0.5),
                    BorderSizePixel = 0,
                    Position = UDim2New(0.5, 0, 0.5, 0),
                    Size = UDim2New(0, 0, 0, 0),
                    ZIndex = 2,
                    BackgroundTransparency = 1,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })

                Instances:Create("UICorner", {
                    Parent = Items["CloseIconAccent"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 8)
                })

                Instances:Create("UICorner", {
                    Parent = Items["MainFrame"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 14)
                })      

                Instances:Create("UICorner", {
                    Parent = Items["LeftTabs"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 14)
                })

                function Window:ApplyBackgroundTransparency(Value)
    local Bg = Items["BackgroundHolder"].Instance:FindFirstChild("CustomBackground")
    local Backdrop = Items["DefaultBackdrop"]

    if Bg then
        Bg.ImageTransparency = Value
        if Backdrop then
            Backdrop.Instance.BackgroundTransparency = Value
        end
    else
        if Backdrop then
            Backdrop.Instance.BackgroundTransparency = Value
        end
    end
end

                function Window:SetTransparency()
                    local Value = Library.Flags["BackgroundTransparency"]
                    Window:ApplyBackgroundTransparency(Value)

                    if Items["FloatingButton"] then
                        Items["FloatingButton"].Instance.BackgroundTransparency = Value
                    end

                    for _, Value2 in Items do 
                        if _:find("___") then
                            Value2.Instance.BackgroundTransparency = tonumber(Value)
                        end
                    end
                end

                Instances:Create("UIGradient", {
                    Parent = Items["CloseIconAccent"].Instance,
                    Name = "\0",
                    Color = RGBSequence{RGBSequenceKeypoint(0, FromRGB(255, 255, 255)), RGBSequenceKeypoint(1, FromRGB(143, 143, 143))},
                    Rotation = -115
                }):AddToTheme({Color = function()
                    return RGBSequence{RGBSequenceKeypoint(0, Library.Theme.Accent), RGBSequenceKeypoint(1, Library.Theme.AccentGradient)}
                end})

                -- ===================== MINIMIZE =====================
                local function CreateBarButton(Parent, Position, Size, ZIndexValue, Kind, Callback)
                    local Button = Instances:Create("TextButton", {
                        Parent = Parent,
                        Name = "\0",
                        Text = "",
                        AutoButtonColor = false,
                        AnchorPoint = Vector2New(1, 0),
                        BorderSizePixel = 0,
                        BackgroundTransparency = 0.2,
                        Position = Position,
                        Size = Size,
                        ZIndex = ZIndexValue,
                        BackgroundColor3 = FromRGB(27, 25, 29)
                    })  Button:AddToTheme({BackgroundColor3 = "Element"})

                    Instances:Create("UICorner", {
                        Parent = Button.Instance,
                        Name = "\0",
                        CornerRadius = UDimNew(0, 8)
                    })

                    local Accent = Instances:Create("Frame", {
                        Parent = Button.Instance,
                        Name = "\0",
                        AnchorPoint = Vector2New(0.5, 0.5),
                        BorderSizePixel = 0,
                        Position = UDim2New(0.5, 0, 0.5, 0),
                        Size = UDim2New(0, 0, 0, 0),
                        ZIndex = ZIndexValue,
                        BackgroundTransparency = 1,
                        BackgroundColor3 = FromRGB(255, 255, 255)
                    })

                    Instances:Create("UICorner", {
                        Parent = Accent.Instance,
                        Name = "\0",
                        CornerRadius = UDimNew(0, 8)
                    })

                    Instances:Create("UIGradient", {
                        Parent = Accent.Instance,
                        Name = "\0",
                        Color = RGBSequence{RGBSequenceKeypoint(0, FromRGB(255, 255, 255)), RGBSequenceKeypoint(1, FromRGB(143, 143, 143))},
                        Rotation = -115
                    }):AddToTheme({Color = function()
                        return RGBSequence{RGBSequenceKeypoint(0, Library.Theme.Accent), RGBSequenceKeypoint(1, Library.Theme.AccentGradient)}
                    end})

                    if Kind == "Minimize" then
                        local Dash = Instances:Create("Frame", {
                            Parent = Button.Instance,
                            Name = "\0",
                            AnchorPoint = Vector2New(0.5, 0.5),
                            BorderSizePixel = 0,
                            BackgroundTransparency = 0.3,
                            Position = UDim2New(0.5, 0, 0.5, 0),
                            Size = UDim2New(0, 11, 0, 2),
                            ZIndex = ZIndexValue + 1,
                            BackgroundColor3 = FromRGB(240, 240, 240)
                        })  Dash:AddToTheme({BackgroundColor3 = "Text"})

                        Instances:Create("UICorner", {
                            Parent = Dash.Instance,
                            Name = "\0",
                            CornerRadius = UDimNew(0, 1)
                        })
                    else
                        local Icon = Instances:Create("ImageLabel", {
                            Parent = Button.Instance,
                            Name = "\0",
                            ImageColor3 = FromRGB(240, 240, 240),
                            ImageTransparency = 0.3,
                            Size = UDim2New(0, 11, 0, 11),
                            AnchorPoint = Vector2New(0.5, 0.5),
                            Image = "rbxassetid://130510492706892",
                            BackgroundTransparency = 1,
                            Position = UDim2New(0.5, 0, 0.5, 0),
                            ZIndex = ZIndexValue + 1,
                            BorderSizePixel = 0
                        })  Icon:AddToTheme({ImageColor3 = "Text"})
                    end

                    Button:OnHover(function()
                        Accent:Tween(TweenInfo.new(Library.Tween.Time + 0.15, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                            Size = UDim2New(1, 0, 1, 0),
                            BackgroundTransparency = 0
                        })
                    end)

                    Button:OnHoverLeave(function()
                        Accent:Tween(TweenInfo.new(Library.Tween.Time + 0.15, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                            Size = UDim2New(0, 0, 0, 0),
                            BackgroundTransparency = 1
                        })
                    end)

                    Library:TapConnect(Button, Callback)

                    return Button
                end

                local BarButtonSize = IsMobile and 38 or 32
                local BarPad = 6
                local BarGripWidth = 128
                local BarGap = 8
                local BarWidth = BarGripWidth + BarPad * 2 + BarGap + BarButtonSize * 2
                local BarHeight = BarPad * 2 + BarButtonSize

                Window.Minimized = false

                local MiniBar
                local MiniOrigin = Vector2New(0, 0)
                local MiniDragging = false
                local MiniShown = false
                local MiniFadeToken = 0
                local MiniDragStart, MiniDragPos

                local function BuildMiniBar()
                    if MiniBar then
                        return MiniBar
                    end

                    MiniBar = Instances:Create("Frame", {
                        Parent = Library.Holder.Instance,
                        Name = "\0",
                        Visible = false,
                        Active = true,
                        AnchorPoint = Vector2New(1, 0),
                        BorderSizePixel = 0,
                        BackgroundTransparency = 1,
                        Size = UDim2New(0, BarWidth, 0, BarHeight),
                        ZIndex = 10
                    })

                    local MiniShadow = Instances:Create("ImageLabel", {
                        Parent = MiniBar.Instance,
                        Name = "\0",
                        BackgroundTransparency = 1,
                        Image = "rbxassetid://6014261993",
                        ImageColor3 = FromRGB(0, 0, 0),
                        ImageTransparency = 0.42,
                        ScaleType = Enum.ScaleType.Slice,
                        SliceCenter = RectNew(49, 49, 450, 450),
                        AnchorPoint = Vector2New(0.5, 0.5),
                        Position = UDim2New(0.5, 0, 0.5, 5),
                        Size = UDim2New(1, 44, 1, 44),
                        ZIndex = 9,
                        Visible = Library.Flags["WindowShadow"] ~= false,
                        BorderSizePixel = 0
                    })

                    Library.MiniBarShadow = MiniShadow

                    local Body = Instances:Create("Frame", {
                        Parent = MiniBar.Instance,
                        Name = "\0",
                        BorderSizePixel = 0,
                        BackgroundTransparency = 0.15,
                        Size = UDim2New(1, 0, 1, 0),
                        ZIndex = 10,
                        BackgroundColor3 = FromRGB(12, 12, 14)
                    })  Body:AddToTheme({BackgroundColor3 = "Background"})

                    Instances:Create("UICorner", {
                        Parent = Body.Instance,
                        Name = "\0",
                        CornerRadius = UDimNew(0, 12)
                    })

                    Instances:Create("UIStroke", {
                        Parent = Body.Instance,
                        Name = "\0",
                        Thickness = 1,
                        Transparency = 0.35,
                        Color = Library.Theme.Outline,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                    }):AddToTheme({Color = "Outline"})

                    Instances:Create("ImageLabel", {
                        Parent = MiniBar.Instance,
                        Name = "\0",
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        AnchorPoint = Vector2New(0, 0.5),
                        Position = UDim2New(0, 12, 0.5, 0),
                        Size = UDim2New(0, 24, 0, 24),
                        Image = Library:ResolveImage(Window.Logo),
                        ImageColor3 = FromRGB(255, 255, 255),
                        ZIndex = 11
                    })

                    local MiniTitle = Instances:Create("TextLabel", {
                        Parent = MiniBar.Instance,
                        Name = "\0",
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        FontFace = Library.FontBold or Library.Font,
                        Text = Window.Name,
                        TextColor3 = FromRGB(240, 240, 240),
                        TextSize = Library.TextSize.Normal,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        TextTruncate = Enum.TextTruncate.AtEnd,
                        AnchorPoint = Vector2New(0, 0.5),
                        Position = UDim2New(0, 44, 0.5, 0),
                        Size = UDim2New(0, BarGripWidth - 52, 0, 16),
                        ZIndex = 11
                    })  MiniTitle:AddToTheme({TextColor3 = "Text"})

                    CreateBarButton(MiniBar.Instance, UDim2New(1, -(BarPad + BarGap + BarButtonSize), 0, BarPad),
                        UDim2New(0, BarButtonSize, 0, BarButtonSize), 11, "Minimize", function()
                            Window:Restore()
                        end)

                    CreateBarButton(MiniBar.Instance, UDim2New(1, -BarPad, 0, BarPad),
                        UDim2New(0, BarButtonSize, 0, BarButtonSize), 11, "Close", function()
                            Library:Unload()
                        end)

                    MiniBar:Connect("InputBegan", function(Input)
                        if Input.UserInputType ~= Enum.UserInputType.MouseButton1 and Input.UserInputType ~= Enum.UserInputType.Touch then
                            return
                        end

                        MiniDragging = true
                        MiniDragStart = Vector2New(Input.Position.X, Input.Position.Y)
                        MiniDragPos = Vector2New(MiniBar.Instance.Position.X.Offset, MiniBar.Instance.Position.Y.Offset)

                        Input.Changed:Connect(function()
                            if Input.UserInputState == Enum.UserInputState.End then
                                MiniDragging = false
                            end
                        end)
                    end)

                    Library:Connect(UserInputService.InputChanged, function(Input)
                        if not MiniDragging or not MiniBar then
                            return
                        end

                        if Input.UserInputType ~= Enum.UserInputType.MouseMovement and Input.UserInputType ~= Enum.UserInputType.Touch then
                            return
                        end

                        local Delta = Vector2New(Input.Position.X, Input.Position.Y) - MiniDragStart
                        local Area = GetScreenArea()
                        local S = Library:SyncPopupScale(MiniBar.Instance)

                        local X = MathClamp(MiniDragPos.X + Delta.X, BarWidth * S, math.max(BarWidth * S, Area.X))
                        local Y = MathClamp(MiniDragPos.Y + Delta.Y, 0, math.max(0, Area.Y - BarHeight * S))

                        MiniBar.Instance.Position = UDim2New(0, X, 0, Y)
                    end)

                    return MiniBar
                end

                local function FadeMiniBar(Show)
                    if not MiniBar then
                        return
                    end

                    local Root = MiniBar.Instance
                    local FadeTime = 0.3

                    MiniFadeToken += 1
                    local Token = MiniFadeToken

                    if Show then
                        Root.Visible = true
                    end

                    local Descendants = Root:GetDescendants()
                    TableInsert(Descendants, Root)

                    local LastTween

                    for _, Value in Descendants do
                        local TransparencyProperty = Tween:GetProperty(Value)

                        if not TransparencyProperty then
                            continue
                        end

                        if type(TransparencyProperty) == "table" then
                            for _, Property in TransparencyProperty do
                                LastTween = Tween:FadeItem(Value, Property, Show, FadeTime)
                            end
                        else
                            LastTween = Tween:FadeItem(Value, TransparencyProperty, Show, FadeTime)
                        end
                    end

                    if not Show then
                        local function Hide()
                            if Token == MiniFadeToken then
                                Root.Visible = false
                            end
                        end

                        if LastTween and LastTween.Tween then
                            LastTween.Tween.Completed:Once(Hide)
                        else
                            task.delay(FadeTime, Hide)
                        end
                    end
                end

                function Window:Minimize()
                    if Window.Minimized or not Window.IsOpen then
                        return
                    end

                    if Window.StopDrag then
                        Window:StopDrag()
                    end

                    local Bar = BuildMiniBar()
                    local Close = Items["CloseButton"].Instance
                    local S = Library:SyncPopupScale(Bar.Instance)
                    local Area = GetScreenArea()

                    local X = Close.AbsolutePosition.X + Close.AbsoluteSize.X + BarPad * S
                    local Y = Close.AbsolutePosition.Y - BarPad * S

                    X = MathClamp(X, BarWidth * S, math.max(BarWidth * S, Area.X))
                    Y = MathClamp(Y, 0, math.max(0, Area.Y - BarHeight * S))

                    MiniOrigin = Vector2New(X, Y)
                    Bar.Instance.Position = UDim2New(0, X, 0, Y)
                    if Library.MiniBarShadow then
                        Library.MiniBarShadow.Instance.Visible = Library.Flags["WindowShadow"] ~= false
                    end

                    Window.Minimized = true
                    MiniShown = true
                    FadeMiniBar(true)

                    Window.SkipScale = true
                    Window:SetOpen(false)
                    Window.SkipScale = false

                    -- SetOpen may refuse during an animation: roll back
                    if Window.IsOpen then
                        Window.Minimized = false
                        MiniShown = false
                        FadeMiniBar(false)
                    end
                end

                function Window:Restore()
                    if not Window.Minimized then
                        return
                    end

                    Window.Minimized = false

                    if MiniBar then
                        MiniShown = false
                        FadeMiniBar(false)

                        local Bar = MiniBar.Instance
                        local Close = Items["CloseButton"].Instance
                        local Main = Items["MainFrame"].Instance
                        local S = Library:SyncPopupScale(Bar)
                        local Area = GetScreenArea()

                        local TargetRight = Bar.AbsolutePosition.X + Bar.AbsoluteSize.X - BarPad * S
                        local TargetTop = Bar.AbsolutePosition.Y + BarPad * S

                        local DX = TargetRight - (Close.AbsolutePosition.X + Close.AbsoluteSize.X)
                        local DY = TargetTop - Close.AbsolutePosition.Y

                        if math.abs(DX) > 1 or math.abs(DY) > 1 then
                            local NewY = MathClamp(Main.Position.Y.Offset + DY, 0, math.max(0, Area.Y - 60))
                            Main.Position = UDim2New(Main.Position.X.Scale, Main.Position.X.Offset + DX, Main.Position.Y.Scale, NewY)
                        end
                    end

                    -- SetOpen may refuse during an animation: retry so the window is not lost
                    task.spawn(function()
                        for _ = 1, 30 do
                            Window.SkipScale = true
                            Window:SetOpen(true)
                            Window.SkipScale = false

                            if Window.IsOpen then
                                break
                            end

                            task.wait(0.1)
                        end
                    end)
                end

                -- menu key / floating button
                function Window:Toggle()
                    if Window.Minimized then
                        if MiniBar then
                            MiniShown = not MiniShown
                            FadeMiniBar(MiniShown)
                        end
                    else
                        Window:SetOpen(not Window.IsOpen)
                    end
                end

                Items["MinimizeButton"] = CreateBarButton(Items["MainFrame"].Instance,
                    UDim2New(1, IsMobile and -58 or -52, 0, 10),
                    UDim2New(0, BarButtonSize, 0, BarButtonSize), 2, "Minimize", function()
                        Window:Minimize()
                    end)

                Items["CloseButton"]:OnHover(function()
                    Items["CloseIconAccent"]:Tween(TweenInfo.new(Library.Tween.Time + 0.15, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                        Size = UDim2New(1, 0, 1, 0),
                        BackgroundTransparency = 0
                    })
                end)

                Items["CloseButton"]:OnHoverLeave(function()
                    Items["CloseIconAccent"]:Tween(TweenInfo.new(Library.Tween.Time + 0.15, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                        Size = UDim2New(0, 0, 0, 0),
                        BackgroundTransparency = 1
                    })
                end)
                
                Window.Items = Items
            end
            
            local Debounce = false

            function Window:SetCenter()
                local CenterPosition = Items["MainFrame"].Instance.AbsolutePosition
                task.wait()
                Items["MainFrame"].Instance.AnchorPoint = Vector2New(0, 0)

                Items["MainFrame"].Instance.Position = UDim2New(0, CenterPosition.X, 0, CenterPosition.Y)
            end

            function Window:SetOpen(Bool)
                if Debounce then 
                    return
                end
                                                Bool = not not Bool

    if Window.IsOpen == Bool then return end

                                                
                Window.IsOpen = Bool

                if not Window.IsOpen then
                    Library:CloseOpenFrames()

                    if Library.Tooltip then
                        Library.Tooltip.Instance.Visible = false
                    end
                end

                Debounce = true 

                local FadeTime = Window.IsOpen and 0.35 or 0.3
                local TargetScale = Library.TargetScale or 1

                local AnimScale = Items["MainFrame"].Instance:FindFirstChildOfClass("UIScale")

                if not AnimScale then
                    AnimScale = InstanceNew("UIScale")
                    AnimScale.Name = "OpenScale"
                    AnimScale.Parent = Items["MainFrame"].Instance
                end

                -- minimize / restore only fades, without scaling
                local SkipScale = Window.SkipScale

                if Window.IsOpen then 
                    Items["MainFrame"].Instance.Visible = true 

                    if not SkipScale then
                        AnimScale.Scale = TargetScale * 0.96

                        Tween:Create(AnimScale, TweenInfo.new(FadeTime, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Scale = TargetScale}, true)
                    end
                else
                    if not SkipScale then
                        AnimScale.Scale = TargetScale

                        Tween:Create(AnimScale, TweenInfo.new(FadeTime, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Scale = TargetScale * 0.96}, true)
                    end
                end

                local Descendants = Items["MainFrame"].Instance:GetDescendants()
                TableInsert(Descendants, Items["MainFrame"].Instance)

                local NewTween

                for Index, Value in Descendants do 
                    local TransparencyProperty = Tween:GetProperty(Value)

                    if not TransparencyProperty then
                        continue 
                    end

                    if type(TransparencyProperty) == "table" then 
                        for _, Property in TransparencyProperty do 
                            NewTween = Tween:FadeItem(Value, Property, Bool, FadeTime)
                        end
                    else
                        NewTween = Tween:FadeItem(Value, TransparencyProperty, Bool, FadeTime)
                    end
                end
                
                local CompletedSignal = NewTween and NewTween.Tween.Completed

                local function WhenFadeDone(FadeCallback)
                    if CompletedSignal then
                        CompletedSignal:Connect(FadeCallback)
                    else
                        task.delay(FadeTime, FadeCallback)
                    end
                end

                WhenFadeDone(function()
                    Debounce = false 
                    Items["MainFrame"].Instance.Visible = Window.IsOpen

                    if not Window.IsOpen then
                        AnimScale.Scale = Library.TargetScale or 1
                    end
                end)
            end

           if Items["FloatingButton"] then 
    Items["FloatingButton"]:Connect("InputBegan", function(Input)
        if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then 
            local TapStart = Input.Position

            local Changed
            Changed = Input.Changed:Connect(function()
                if Input.UserInputState ~= Enum.UserInputState.End then
                    return
                end

                if Changed then
                    Changed:Disconnect()
                    Changed = nil
                end

                if (Input.Position - TapStart).Magnitude <= 10 then
                    Window:Toggle()
                end
            end)
        end
    end)
end
            function Window:Init()
                for __, Value in Window.Pages do 
                    if Value.Active then 
                        for _, Value2 in Value.Sections do 
                            task.spawn(function()
                                Value2:TweenElements(true)
                                Library:RefreshConfigsList(ConfigsDropdown)
                            end)
                        end
                    end
                end
            end

            local MenuKeybindConnection = Library:Connect(UserInputService.InputBegan, function(Input)
                if Input.UserInputState ~= nil and Input.UserInputState ~= Enum.UserInputState.Begin then
                    return
                end

                if Library.MenuKeyListening then
                    return
                end

                if UserInputService:GetFocusedTextBox() then
                    return
                end

                if (Input.KeyCode and tostring(Input.KeyCode) == Library.MenuKeybind)
                   or (Input.UserInputType and tostring(Input.UserInputType) == Library.MenuKeybind) then

                    if tick() - (Window.LastToggle or 0) < 0.2 then
                        return
                    end
                    Window.LastToggle = tick()

                    Window:Toggle()
                end
            end)

            Window:SetCenter()
            task.wait()
            Window.IsOpen = false
            if Library.StartHidden then
                Items["MainFrame"].Instance.Visible = false
            else
                Window:SetOpen(true)
            end

            return setmetatable(Window, Library)
        end

        Library.Watermark = function(self, Data)
            if not Library.WatermarkFrame then
                Library.WatermarkFrame = Instances:Create("Frame", {
                    Parent = Library.Holder.Instance,
                    Name = "Watermark",
                    AnchorPoint = Vector2New(0, 0),
                    Position = UDim2New(0, 15, 0, 15),
                    Size = UDim2New(0, 0, 0, 28), 
                    AutomaticSize = Enum.AutomaticSize.X, 
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(27, 25, 29),
                    ZIndex = 10,
                    Visible = false
                })
                Library.WatermarkFrame:MakeDraggable()

                Instances:Create("UICorner", {
                    Parent = Library.WatermarkFrame.Instance,
                    CornerRadius = UDimNew(0, 7)
                })
                
                Instances:Create("UIStroke", {
                    Parent = Library.WatermarkFrame.Instance,
                    Color = FromRGB(0, 0, 0),
                    Thickness = 1,
                    Transparency = 0
                })
                local AccentLine = Instances:Create("Frame", {
                    Parent = Library.WatermarkFrame.Instance,
                    Name = "Accent",
                    Size = UDim2New(1, 0, 0, 2),
                    Position = UDim2New(0, 0, 0, 0), 
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255),
                    ZIndex = 12
                })
                
                Instances:Create("UICorner", {
                    Parent = AccentLine.Instance,
                    CornerRadius = UDimNew(0, 7)
                })

                local Gradient = Instances:Create("UIGradient", {
                    Parent = AccentLine.Instance,
                    Color = RGBSequence{
                        RGBSequenceKeypoint(0, Library.Theme.Accent), 
                        RGBSequenceKeypoint(1, Library.Theme.AccentGradient)
                    }
                })
                
                Gradient:AddToTheme({
                    Color = function()
                        return RGBSequence{
                            RGBSequenceKeypoint(0, Library.Theme.Accent), 
                            RGBSequenceKeypoint(1, Library.Theme.AccentGradient)
                        }
                    end
                })

                local Content = Instances:Create("Frame", {
                    Parent = Library.WatermarkFrame.Instance,
                    Name = "Content",
                    Size = UDim2New(1, 0, 1, 0),
                    BackgroundTransparency = 1,
                    ZIndex = 11
                })

                Instances:Create("UIListLayout", {
                    Parent = Content.Instance,
                    FillDirection = Enum.FillDirection.Horizontal,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    Padding = UDimNew(0, 6)
                })

                Instances:Create("UIPadding", {
                    Parent = Content.Instance,
                    PaddingLeft = UDimNew(0, 10),
                    PaddingRight = UDimNew(0, 10),
                    PaddingTop = UDimNew(0, 4) 
                })

                if Library.ToClean then
                    table.insert(Library.ToClean, Library.WatermarkFrame.Instance)
                end
            end

            local ContentFrame = Library.WatermarkFrame.Instance:FindFirstChild("Content")
            for Index, Value in ipairs(Data) do
                if Index > 1 then
                    local SepName = "Sep_" .. Index
                    local Sep = ContentFrame:FindFirstChild(SepName)
                    if not Sep then
                        Sep = Instances:Create("TextLabel", {
                            Parent = ContentFrame,
                            Name = SepName,
                            Text = "|",
                            TextColor3 = FromRGB(80, 80, 80),
                            FontFace = Library.Font,
                            TextSize = Library.TextSize.Normal,
                            BackgroundTransparency = 1,
                            AutomaticSize = Enum.AutomaticSize.XY,
                            LayoutOrder = (Index * 2) - 1,
                            ZIndex = 11
                        }).Instance
                    end
                end

                local ItemName = "Item_" .. Index
                local ExistingItem = ContentFrame:FindFirstChild(ItemName)
                
                local Type = type(Value)
                local IsImage = (Type == "number" or (Type == "string" and string.find(Value, "rbxassetid")))

                if ExistingItem then
                    if IsImage and not ExistingItem:IsA("ImageLabel") then
                        ExistingItem:Destroy()
                        ExistingItem = nil
                    elseif not IsImage and not ExistingItem:IsA("TextLabel") then
                        ExistingItem:Destroy()
                        ExistingItem = nil
                    end
                end

                if not ExistingItem then
                    if IsImage then
                        ExistingItem = Instances:Create("ImageLabel", {
                            Parent = ContentFrame,
                            Name = ItemName,
                            BackgroundTransparency = 1,
                            Size = UDim2New(0, 14, 0, 14),
                            ImageColor3 = FromRGB(255, 255, 255),
                            LayoutOrder = Index * 2,
                            ZIndex = 11
                        }).Instance
                    else
                        ExistingItem = Instances:Create("TextLabel", {
                            Parent = ContentFrame,
                            Name = ItemName,
                            TextColor3 = FromRGB(240, 240, 240),
                            FontFace = Library.Font,
                            TextSize = 13,
                            BackgroundTransparency = 1,
                            AutomaticSize = Enum.AutomaticSize.XY,
                            LayoutOrder = Index * 2,
                            ZIndex = 11
                        }).Instance
                    end
                end

                if IsImage then
                    local ImageId = (Type == "number") and "rbxassetid://"..Value or Value
                    if ExistingItem.Image ~= ImageId then
                        ExistingItem.Image = ImageId
                    end
                else
                    local TextVal = tostring(Value)
                    if ExistingItem.Text ~= TextVal then
                        ExistingItem.Text = TextVal
                    end
                end
            end

            for _, Child in pairs(ContentFrame:GetChildren()) do
                if Child.Name:find("Item_") or Child.Name:find("Sep_") then
                    local _, IndexStr = Child.Name:match("(%a+)_(%d+)")
                    local Index = tonumber(IndexStr)
                    if Index and Index > #Data then
                        Child:Destroy()
                    end
                end
            end
        end

        Library.Category = function(self, Name)
            local Items = { } do 
                Items["Category"] = Instances:Create("TextLabel", {
                    Parent = self.Items["LeftTabs"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(240, 240, 240),
                    TextTransparency = 0.55,
                    Text = Library:Upper(Name),
                    AutomaticSize = Enum.AutomaticSize.X,
                    Size = UDim2New(1, 0, 0, 15),
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    BorderColor3 = FromRGB(0, 0, 0),
                    ZIndex = 2,
                    TextSize = Library.TextSize.Small - 1,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Category"]:AddToTheme({TextColor3 = "Text"})
            end                
        end

        Library.Page = function(self, Data)
            Data = Data or { }

            local Page = {
                Window = self,

                Name = Data.Name or Data.name or "Page",
                Icon = Data.Icon or Data.icon or "100050851789190",
                Columns = Data.Columns or Data.columns or 2,

                Items = { },
                ColumnsData = { },
                Sections = { },
                Active = false
            }

            local Items = { } do
                Items["Inactive"] = Instances:Create("TextButton", {
                    Parent = Page.Window.Items["LeftTabs"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(0, 0, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Size = UDim2New(1, 0, 0, 48),
                    ZIndex = 2,
                    TextSize = Library.TextSize.Normal,
                    BackgroundColor3 = FromRGB(244, 244, 248)
                })  Items["Inactive"]:AddToTheme({BackgroundColor3 = "Text"})

Page.TabButton = Items["Inactive"]

                Instances:Create("UICorner", {
                    Parent = Items["Inactive"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 9)
                })
                
                Items["Highlight"] = Instances:Create("Frame", {
                    Parent = Items["Inactive"].Instance,
                    Name = "\0",
                    BackgroundColor3 = FromRGB(124, 163, 255),
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Size = UDim2New(1, 0, 1, 0),
                    ZIndex = 2
                })  Items["Highlight"]:AddToTheme({BackgroundColor3 = "Accent"})

                Instances:Create("UICorner", {
                    Parent = Items["Highlight"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 9)
                })

                Items["Indicator"] = Instances:Create("Frame", {
                    Parent = Items["Inactive"].Instance,
                    Name = "\0",
                    BackgroundColor3 = FromRGB(124, 163, 255),
                    BorderSizePixel = 0,
                    AnchorPoint = Vector2New(0, 0.5),
                    Position = UDim2New(0, 0, 0.5, 0),
                    Size = UDim2New(0, 4, 0, 0),
                    ZIndex = 3
                })  Items["Indicator"]:AddToTheme({BackgroundColor3 = "Accent"})

                Instances:Create("UICorner", {
                    Parent = Items["Indicator"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(1, 0)
                })

                Items.Gradient = Instances:Create("UIGradient", {
                    Parent = Items["Highlight"].Instance,
                    Name = "\0",
                    Transparency = NumSequence{NumSequenceKeypoint(0, 0), NumSequenceKeypoint(1, 0.55)}
                })
                
                Items["Icon"] = Instances:Create("ImageLabel", {
                    Parent = Items["Inactive"].Instance,
                    Name = "\0",
                    ImageColor3 = FromRGB(255, 255, 255),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(0, 22, 0, 22),
                    ImageTransparency = 0.15,
                    AnchorPoint = Vector2New(0, 0.5),
                    Image = Library:ResolveImage(Page.Icon),
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 16, 0.5, 0),
                    ZIndex = 3,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  --Items["Icon"]:AddToTheme({ImageColor3 = "Accent"})

                Items["IconGradient"] = Instances:Create("UIGradient", {
                    Parent = Items["Icon"].Instance,
                    Name = "\0",
                    Enabled = false,
                    Rotation = -115
                })  Items["IconGradient"]:AddToTheme({Color = function()
                    return RGBSequence{RGBSequenceKeypoint(0, Library.Theme.Accent), RGBSequenceKeypoint(1, Library.Theme.AccentGradient)}
                end})
                
                Items["Text"] = Instances:Create("TextLabel", {
                    Parent = Items["Inactive"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(240, 240, 240),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = Page.Name,
                    AutomaticSize = Enum.AutomaticSize.X,
                    AnchorPoint = Vector2New(0, 0.5),
                    Size = UDim2New(0, 0, 0, 15),
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 50, 0.5, 0),
                    BorderSizePixel = 0,
                    ZIndex = 3,
                    TextTransparency = 0.25,
                    TextSize = Library.TextSize.Medium,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Text"]:AddToTheme({TextColor3 = "Text"})      
                
                Items["Page"] = Instances:Create("Frame", {
                    Parent = Library.UnusedHolder.Instance,
                    Name = "\0",
                    Visible = false,
                    BackgroundTransparency = 1,
                    Size = UDim2New(1, 0, 1, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    ZIndex = 2,
                    Position = UDim2New(0, 0, 0, 60),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })
                
                Instances:Create("UIListLayout", {
                    Parent = Items["Page"].Instance,
                    Name = "\0",
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalFlex = Enum.UIFlexAlignment.Fill,
                    Padding = UDimNew(0, 14),
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    VerticalFlex = Enum.UIFlexAlignment.Fill
                })
                
                Instances:Create("UIPadding", {
                    Parent = Items["Page"].Instance,
                    Name = "\0",
                    PaddingTop = UDimNew(0, 16),
                    PaddingBottom = UDimNew(0, 16),
                    PaddingRight = UDimNew(0, 16),
                    PaddingLeft = UDimNew(0, 16)
                })                

                for Index = 1, Page.Columns do 
    local NewColumn = Instances:Create("ScrollingFrame", {
        Parent = Items["Page"].Instance,
        Name = "\0",
        Active = true,
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollBarThickness = IsMobile and 6 or 4,
        BorderColor3 = FromRGB(0, 0, 0),
        BackgroundTransparency = 1,
        Size = UDim2New(0, 100, 0, 100),
        BackgroundColor3 = FromRGB(255, 255, 255),
        ZIndex = 2,
        BorderSizePixel = 0,
        ScrollingDirection = Enum.ScrollingDirection.Y,
        CanvasSize = UDim2New(0, 0, 0, 0)
    })

    Instances:Create("UIListLayout", {
        Parent = NewColumn.Instance,
        Name = "\0",
        Padding = UDimNew(0, 14),
        SortOrder = Enum.SortOrder.LayoutOrder
    })

    NewColumn:AddToTheme({ScrollBarImageColor3 = "Accent"})
    Library:AutoHideScrollbar(NewColumn, 0.6, 0.3)

    Page.ColumnsData[Index] = NewColumn
end

                Page.Items = Items
            end

            local Debounce = false

            function Page:Turn(Bool)
                if Page.Active == Bool and Items["Page"].Instance.Visible == Bool then
                    return
                end

                Page.Active = Bool 
                
                Debounce = true
                Items["Page"].Instance.Visible = Bool 
                Items["Page"].Instance.Parent = Bool and Page.Window.Items["Content"].Instance or Library.UnusedHolder.Instance

                if Page.Active then
                    Items["Highlight"]:Tween(nil, {BackgroundTransparency = 0.5})
                    Items["Inactive"]:Tween(nil, {BackgroundTransparency = 1})
                    Items["Indicator"]:Tween(nil, {Size = UDim2New(0, 4, 0.7, 0)})
                    Items["Text"]:Tween(nil, {TextTransparency = 0})
                    Items["IconGradient"].Instance.Enabled = true
                    Items["Icon"]:Tween(nil, {ImageTransparency = 0})
                    Items["Page"]:Tween(TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Position = UDim2New(0, 0, 0, 0)})

                    for Index, Value in Page.Sections do 
                        task.spawn(function()
                            Value:TweenElements(true)
                        end)
                    end
                else
                    Items["Highlight"]:Tween(nil, {BackgroundTransparency = 1})
                    Items["Indicator"]:Tween(nil, {Size = UDim2New(0, 4, 0, 0)})
                    Items["Text"]:Tween(nil, {TextTransparency = 0.25})
                    Items["IconGradient"].Instance.Enabled = false
                    Items["Icon"]:Tween(nil, {ImageTransparency = 0.15})
                    Items["Page"]:Tween(TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Position = UDim2New(0, 0, 0, 60)})
                end

                local AllInstances = Items["Page"].Instance:GetDescendants()
                TableInsert(AllInstances, Items["Page"].Instance)
                
                local NewTween 

                for Index, Value in AllInstances do 
                    local TransparencyProperty = Tween:GetProperty(Value)

                    if not TransparencyProperty then 
                        continue
                    end

                    if type(TransparencyProperty) == "table" then 
                        for _, Property in TransparencyProperty do 
                            NewTween = Tween:FadeItem(Value, Property, Bool, Library.FadeSpeed)
                        end
                    else
                        NewTween = Tween:FadeItem(Value, TransparencyProperty, Bool, Library.FadeSpeed)
                    end
                end

                Library:Connect(NewTween.Tween.Completed, function()
                    Debounce = false

                    if not Page.Active then 
                        for Index, Value in Page.Sections do 
                            task.spawn(function()
                                Value:TweenElements(false, true)
                            end)   
                        end
                    end
                end)
            end

            Items["Inactive"]:OnHover(function()
                if not Page.Active then
                    Items["Inactive"]:Tween(nil, {BackgroundTransparency = 0.94})
                    Items["Text"]:Tween(nil, {TextTransparency = 0.1})
                    Items["Icon"]:Tween(nil, {ImageTransparency = 0})
                end
            end)

            Items["Inactive"]:OnHoverLeave(function()
                if not Page.Active then
                    Items["Inactive"]:Tween(nil, {BackgroundTransparency = 1})
                    Items["Text"]:Tween(nil, {TextTransparency = 0.25})
                    Items["Icon"]:Tween(nil, {ImageTransparency = 0.15})
                end
            end)

            Library:TapConnect(Items["Inactive"], function()
                if Page.Active then
                    return
                end

                for Index, Value in Page.Window.Pages do
                    local ShouldBeActive = (Value == Page)
                    if Value.Active ~= ShouldBeActive then
                        Value:Turn(ShouldBeActive)
                    end
                end
            end)
if #Page.Window.Pages == 0 then 
    Page:Turn(true)
end
            
TableInsert(Page.Window.Pages, Page)

if Data.Category then
    if Data.Category.AddPage then
        Data.Category:AddPage(Page)
    else
        table.insert(Data.Category.Elements, Page)
    end
end

return setmetatable(Page, Library.Pages)
end

        Library.Pages.GlobalChat = function(self, Side)
            local GlobalChat = { }
            Library.GlobalChatt = GlobalChat

            local Items = { } do 
                Items["GlobalChat"] = Instances:Create("Frame", {
                    Parent = self.ColumnsData[Side].Instance,
                    Name = "\0",
                    BackgroundTransparency = 0.30000001192092896,
                    Position = UDim2New(0,0,0,0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(1, 0, 1, 0),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(27, 25, 29)
                })  Items["GlobalChat"]:AddToTheme({BackgroundColor3 = "Section Background 2"})

                Items["GlobalChat"]:MakeDraggable()
                
                Instances:Create("UICorner", {
                    Parent = Items["GlobalChat"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 10)
                })
                
                Items["Title"] = Instances:Create("TextLabel", {
                    Parent = Items["GlobalChat"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(240, 240, 240),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = "GLOBAL CHAT",
                    AutomaticSize = Enum.AutomaticSize.X,
                    Size = UDim2New(0, 0, 0, 15),
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 12, 0, 13),
                    BorderSizePixel = 0,
                    ZIndex = 2,
                    TextSize = Library.TextSize.Large,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Title"]:AddToTheme({TextColor3 = "Text"})
                
                Items["SubTitle"] = Instances:Create("TextLabel", {
                    Parent = Items["GlobalChat"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(240, 240, 240),
                    TextTransparency = 0.4000000059604645,
                    Text = "Chat with other users here.",
                    AutomaticSize = Enum.AutomaticSize.X,
                    Size = UDim2New(0, 0, 0, 15),
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 14, 0, 30),
                    BorderColor3 = FromRGB(0, 0, 0),
                    ZIndex = 2,
                    TextSize = Library.TextSize.Normal,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["SubTitle"]:AddToTheme({TextColor3 = "Text"})
                
                Items["Message"] = Instances:Create("Frame", {
                    Parent = Items["GlobalChat"].Instance,
                    Name = "\0",
                    Active = true,
                    BorderColor3 = FromRGB(0, 0, 0),
                    AnchorPoint = Vector2New(0, 1),
                    Selectable = true,
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 12, 1, -12),
                    Size = UDim2New(1, -66, 0, 32),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(27, 26, 29)
                })  Items["Message"]:AddToTheme({BackgroundColor3 = "Element"})
                
                Instances:Create("UICorner", {
                    Parent = Items["Message"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 7)
                })
                
                Items["Background"] = Instances:Create("Frame", {
                    Parent = Items["Message"].Instance,
                    Name = "\0",
                    Active = true,
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(1, 0, 1, 0),
                    Selectable = true,
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(27, 26, 29)
                })  Items["Background"]:AddToTheme({BackgroundColor3 = "Element"})
                
                Instances:Create("UICorner", {
                    Parent = Items["Background"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 7)
                })
                
                Items["Input"] = Instances:Create("TextBox", {
                    Parent = Items["Background"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(240, 240, 240),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = "",
                    ZIndex = 2,
                    Size = UDim2New(1, -20, 0, 15),
                    Position = UDim2New(0, 10, 0, 8),
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    PlaceholderColor3 = FromRGB(185, 185, 185),
                    TextXAlignment = Enum.TextXAlignment.Left,
                    PlaceholderText = "Message...",
                    TextSize = Library.TextSize.Normal,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Input"]:AddToTheme({TextColor3 = "Text"})
                
                Items["SendButton"] = Instances:Create("TextButton", {
                    Parent = Items["GlobalChat"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(0, 0, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    AnchorPoint = Vector2New(1, 1),
                    Position = UDim2New(1, -12, 1, -12),
                    Size = UDim2New(0, 32, 0, 32),
                    BorderSizePixel = 0,
                    TextSize = Library.TextSize.Normal,
                    BackgroundColor3 = FromRGB(27, 26, 29)
                })  Items["SendButton"]:AddToTheme({BackgroundColor3 = "Element"})
                
                Instances:Create("UICorner", {
                    Parent = Items["SendButton"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 7)
                })
                
                Items["SendIcon"] = Instances:Create("ImageLabel", {
                    Parent = Items["SendButton"].Instance,
                    Name = "\0",
                    ImageColor3 = FromRGB(255, 255, 255),
                    BorderColor3 = FromRGB(0, 0, 0),
                    ImageTransparency = 0.2,
                    AnchorPoint = Vector2New(0.5, 0.5),
                    Image = "rbxassetid://101636617799068",
                    BackgroundTransparency = 1,
                    ZIndex = 3,
                    Position = UDim2New(0.5, 0, 0.5, 0),
                    Size = UDim2New(0, 22, 0, 22),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })

                Items["Accent"] = Instances:Create("Frame", {
                    Parent = Items["SendButton"].Instance,
                    Name = "\0",
                    Size = UDim2New(0, 0, 0, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255),
                    AnchorPoint = Vector2New(0.5, 0.5),
                    Position = UDim2New(0.5, 0, 0.5, 0)
                })  --Items["Accent"]:AddToTheme({BackgroundColor3 = "Accent"})

                Instances:Create("UICorner", {
                    Parent = Items["Accent"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 7)
                })

                Instances:Create("UIGradient", {
                    Parent = Items["Accent"].Instance,
                    Name = "\0",
                    Enabled = true,
                    Rotation = -115,
                    Color = RGBSequence{RGBSequenceKeypoint(0, FromRGB(255, 255, 255)), RGBSequenceKeypoint(1, FromRGB(143, 143, 143))}
                }):AddToTheme({Color = function()
                    return RGBSequence{RGBSequenceKeypoint(0, Library.Theme.Accent), RGBSequenceKeypoint(1, Library.Theme.AccentGradient)}
                end})

                Items["SendButton"]:OnHover(function()
                    Items["Accent"]:Tween(TweenInfo.new(Library.Tween.Time+0.15, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Size = UDim2New(1, 0, 1, 0), BackgroundTransparency = 0})
                end)

                Items["SendButton"]:OnHoverLeave(function()
                    Items["Accent"]:Tween(TweenInfo.new(Library.Tween.Time+0.15, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Size = UDim2New(0, 0, 0, 0), BackgroundTransparency = 1})
                end)
                
                Items["Messages"] = Instances:Create("ScrollingFrame", {
                    Parent = Items["GlobalChat"].Instance,
                    Name = "\0",
                    ScrollBarImageColor3 = FromRGB(124, 163, 255),
                    Active = true,
                    AutomaticCanvasSize = Enum.AutomaticSize.Y,
                    ScrollBarThickness = IsMobile and 5 or 3,
                    Size = UDim2New(1, -24, 1, -115),
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 12, 0, 60),
                    BackgroundColor3 = FromRGB(255, 255, 255),
                    BorderColor3 = FromRGB(0, 0, 0),
                    BorderSizePixel = 0,
                    CanvasSize = UDim2New(0, 0, 0, 0)
                })  Items["Messages"]:AddToTheme({ScrollBarImageColor3 = "Accent"})
                
                Instances:Create("UIListLayout", {
                    Parent = Items["Messages"].Instance,
                    Name = "\0",
                    Padding = UDimNew(0, 5),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })

                Instances:Create("UIPadding", {
                    Parent = Items["Messages"].Instance,
                    Name = "\0",
                    PaddingTop = UDimNew(0, 0),
                    PaddingBottom = UDimNew(0, 0),
                    PaddingRight = UDimNew(0, 10),
                    PaddingLeft = UDimNew(0, 0)
                })

                Items["Status"] = Instances:Create("Frame", {
                    Parent = Items["GlobalChat"].Instance,
                    Name = "\0",
                    BorderColor3 = FromRGB(0, 0, 0),
                    AnchorPoint = Vector2New(1, 0),
                    BackgroundTransparency = 1,
                    Position = UDim2New(1, -12, 0, 10),
                    Size = UDim2New(0, 100, 0, 20),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })
                
                Items["StatusCircle"] = Instances:Create("Frame", {
                    Parent = Items["Status"].Instance,
                    Name = "\0",
                    AnchorPoint = Vector2New(1, 0.5),
                    Position = UDim2New(1, 0, 0.5, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(0, 12, 0, 12),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 210, 62)
                })

                Items["Glow"] = Instances:Create("ImageLabel", {
                    Parent = Items["StatusCircle"].Instance,
                    Name = "\0",
                    ImageColor3 = FromRGB(255, 210, 62),
                    ScaleType = Enum.ScaleType.Slice,
                    ImageTransparency = 0.30000001192092896,
                    BorderColor3 = FromRGB(0, 0, 0),
                    BackgroundColor3 = FromRGB(255, 255, 255),
                    Size = UDim2New(1, 8, 1, 8),
                    AnchorPoint = Vector2New(0.5, 0.5),
                    Image = "http://www.roblox.com/asset/?id=18245826428",
                    BackgroundTransparency = 1,
                    Position = UDim2New(0.5, 0, 0.5, 0),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    SliceCenter = RectNew(Vector2New(21, 21), Vector2New(79, 79))
                })
                
                Instances:Create("UICorner", {
                    Parent = Items["StatusCircle"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(1, 0)
                })
                
                Items["StatusText"] = Instances:Create("TextLabel", {
                    Parent = Items["Status"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(255, 210, 62),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = "67 Active | Connected",
                    AnchorPoint = Vector2New(1, 0.5),
                    Size = UDim2New(0, 0, 0, 15),
                    BackgroundTransparency = 1,
                    Position = UDim2New(1, -20, 0.5, 0),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.X,
                    TextSize = Library.TextSize.Normal,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })                
            end

            function GlobalChat:SetVisibility(Bool)
                Items["GlobalChat"].Instance.Visible = Bool
                Items["GlobalChat"].Instance.Parent = Bool and Data.MainFrame.Instance or Library.UnusedHolder
            end

            function GlobalChat:SetStatus(Text, Color)
                Items["StatusText"].Instance.Text = Text
                Items["StatusText"].Instance.TextColor3 = Color
                Items["StatusCircle"].Instance.BackgroundColor3 = Color
            end

            function GlobalChat:SetStatusText(Text)
                if not Done then
                    Items["StatusText"].Instance.TextColor3 = FromRGB(62, 255, 91)
                    Items["Glow"].Instance.ImageColor3 = FromRGB(62, 255, 91)
                    Items["StatusCircle"].Instance.BackgroundColor3 = FromRGB(62, 255, 91)
                    Done = true
                end
                Items["StatusText"].Instance.Text = Text
            end

            local OnMessagePressed            

            function GlobalChat:OnMessageSendPressed(Func)
                OnMessagePressed = Func
            end

            function GlobalChat:GetTypedMessage()
                return Items["Input"].Instance.Text
            end

            function GlobalChat:ClearText()
                Items["Input"].Instance.Text = ""
            end

            function GlobalChat:SendMessage(Avatar, Username, Message, IsLocalPlayer)
                local SubItems = { } do
                    if not IsLocalPlayer then
                        SubItems["Message1"] = Instances:Create("Frame", {
                            Parent = Items["Messages"].Instance,
                            Name = "\0",
                            BackgroundTransparency = 1,
                            Size = UDim2New(1, 0, 0, 45),
                            ZIndex = 2,
                            BorderColor3 = FromRGB(0, 0, 0),
                            BorderSizePixel = 0,
                            AutomaticSize = Enum.AutomaticSize.Y,
                            BackgroundColor3 = FromRGB(255, 255, 255)
                        })

                        SubItems["PlayerName"] = Instances:Create("TextLabel", {
                            Parent = SubItems["Message1"].Instance,
                            Name = "\0",
                            FontFace = Library.Font,
                            TextColor3 = FromRGB(240, 240, 240),
                            BorderColor3 = FromRGB(0, 0, 0),
                            Text = Username,
                            Size = UDim2New(0, 0, 0, 15),
                            BackgroundTransparency = 1,
                            RichText = true,
                            Position = UDim2New(0, 38, 0, 0),
                            TextTransparency = 0.3,
                            BorderSizePixel = 0,
                            ZIndex = 2,
                            AutomaticSize = Enum.AutomaticSize.X,
                            TextSize = Library.TextSize.Normal,
                            BackgroundColor3 = FromRGB(255, 255, 255)
                        })  SubItems["PlayerName"]:AddToTheme({TextColor3 = "Text"})

                        SubItems["RealMessage"] = Instances:Create("Frame", {
                            Parent = SubItems["Message1"].Instance,
                            Name = "\0",
                            Position = UDim2New(0, 38, 0, 20),
                            BorderColor3 = FromRGB(0, 0, 0),
                            BorderSizePixel = 0,
                            ZIndex = 2,
                            AutomaticSize = Enum.AutomaticSize.XY,
                            BackgroundColor3 = FromRGB(27, 25, 29)
                        })  SubItems["RealMessage"]:AddToTheme({BackgroundColor3 = "Background"})

                        Instances:Create("UISizeConstraint", {
                            Parent = SubItems["RealMessage"].Instance,
                            Name = "\0",
                            MaxSize = Vector2New(370, 70)
                        })

                        Instances:Create("UICorner", {
                            Parent = SubItems["RealMessage"].Instance,
                            Name = "\0",
                            CornerRadius = UDimNew(0, 7)
                        })

                        SubItems["MessageText"] = Instances:Create("TextLabel", {
                            Parent = SubItems["RealMessage"].Instance,
                            Name = "\0",
                            FontFace = Library.Font,
                            TextColor3 = FromRGB(240, 240, 240),
                            BorderColor3 = FromRGB(0, 0, 0),
                            Text = Message,
                            BackgroundTransparency = 1,
                            TextWrapped = true,
                            TextXAlignment = Enum.TextXAlignment.Left,
                            BorderSizePixel = 0,
                            AutomaticSize = Enum.AutomaticSize.XY,
                            TextSize = Library.TextSize.Normal,
                            ZIndex = 2,
                            BackgroundColor3 = FromRGB(255, 255, 255)
                        })  SubItems["MessageText"]:AddToTheme({TextColor3 = "Text"})

                        Instances:Create("UIPadding", {
                            Parent = SubItems["RealMessage"].Instance,
                            Name = "\0",
                            PaddingTop = UDimNew(0, 10),
                            PaddingBottom = UDimNew(0, 10),
                            PaddingRight = UDimNew(0, 10),
                            PaddingLeft = UDimNew(0, 10)
                        })

                        SubItems["Avatar"] = Instances:Create("ImageLabel", {
                            Parent = SubItems["Message1"].Instance,
                            Name = "\0",
                            BorderColor3 = FromRGB(0, 0, 0),
                            AnchorPoint = Vector2New(0, 0.5),
                            Image = Avatar,
                            BackgroundTransparency = 1,
                            Position = UDim2New(0, 0, 0.5, 0),
                            Size = UDim2New(0, 30, 0, 30),
                            ZIndex = 2,
                            BorderSizePixel = 0,
                            BackgroundColor3 = FromRGB(255, 255, 255)
                        })

                        Instances:Create("UICorner", {
                            Parent = SubItems["Avatar"].Instance,
                            Name = "\0",
                            CornerRadius = UDimNew(0, 7)
                        })
                    else
                        SubItems["Message1"] = Instances:Create("Frame", {
                            Parent = Items["Messages"].Instance,
                            Name = "\0",
                            BackgroundTransparency = 1,
                            Size = UDim2New(1, 0, 0, 45),
                            BorderColor3 = FromRGB(0, 0, 0),
                            BorderSizePixel = 0,
                            ZIndex = 2,
                            AutomaticSize = Enum.AutomaticSize.Y,
                            BackgroundColor3 = FromRGB(255, 255, 255)
                        })

                        SubItems["PlayerName"] = Instances:Create("TextLabel", {
                            Parent = SubItems["Message1"].Instance,
                            Name = "\0",
                            FontFace = Library.Font,
                            TextColor3 = FromRGB(240, 240, 240),
                            BorderColor3 = FromRGB(0, 0, 0),
                            Text = Username,
                            RichText = true,
                            AnchorPoint = Vector2New(1, 0),
                            Size = UDim2New(0, 0, 0, 15),
                            ZIndex = 2,
                            TextTransparency = 0.3,
                            BackgroundTransparency = 1,
                            Position = UDim2New(1, -38, 0, 0),
                            BorderSizePixel = 0,
                            AutomaticSize = Enum.AutomaticSize.X,
                            TextSize = Library.TextSize.Normal,
                            BackgroundColor3 = FromRGB(255, 255, 255)
                        })  SubItems["PlayerName"]:AddToTheme({TextColor3 = "Text"})

                        SubItems["RealMessage"] = Instances:Create("Frame", {
                            Parent = SubItems["Message1"].Instance,
                            Name = "\0",
                            AnchorPoint = Vector2New(1, 0),
                            Position = UDim2New(1, -38, 0, 20),
                            BorderColor3 = FromRGB(0, 0, 0),
                            BorderSizePixel = 0,
                            ZIndex = 2,
                            AutomaticSize = Enum.AutomaticSize.XY,
                            BackgroundColor3 = FromRGB(27, 25, 29)
                        })  SubItems["RealMessage"]:AddToTheme({BackgroundColor3 = "Background"})

                        Instances:Create("UISizeConstraint", {
                            Parent = SubItems["RealMessage"].Instance,
                            Name = "\0",
                            MaxSize = Vector2New(370, 75)
                        })

                        Instances:Create("UICorner", {
                            Parent = SubItems["RealMessage"].Instance,
                            Name = "\0",
                            CornerRadius = UDimNew(0, 7)
                        })

                        SubItems["MessageText"] = Instances:Create("TextLabel", {
                            Parent = SubItems["RealMessage"].Instance,
                            Name = "\0",
                            FontFace = Library.Font,
                            TextColor3 = FromRGB(240, 240, 240),
                            BorderColor3 = FromRGB(0, 0, 0),
                            Text = Message,
                            BackgroundTransparency = 1,
                            TextXAlignment = Enum.TextXAlignment.Left,
                            BorderSizePixel = 0,
                            AutomaticSize = Enum.AutomaticSize.XY,
                            ZIndex = 2,
                            TextWrapped = true,
                            TextSize = Library.TextSize.Normal,
                            BackgroundColor3 = FromRGB(255, 255, 255)
                        })  SubItems["MessageText"]:AddToTheme({TextColor3 = "Text"})

                        Instances:Create("UIPadding", {
                            Parent = SubItems["RealMessage"].Instance,
                            Name = "\0",
                            PaddingTop = UDimNew(0, 10),
                            PaddingBottom = UDimNew(0, 10),
                            PaddingRight = UDimNew(0, 10),
                            PaddingLeft = UDimNew(0, 10)
                        })

                        SubItems["Avatar"] = Instances:Create("ImageLabel", {
                            Parent = SubItems["Message1"].Instance,
                            Name = "\0",
                            BorderColor3 = FromRGB(0, 0, 0),
                            AnchorPoint = Vector2New(1, 0.5),
                            Image = Avatar,
                            ZIndex = 2,
                            BackgroundTransparency = 1,
                            Position = UDim2New(1, 0, 0.5, 0),
                            Size = UDim2New(0, 30, 0, 30),
                            BorderSizePixel = 0,
                            BackgroundColor3 = FromRGB(255, 255, 255)
                        })

                        Instances:Create("UICorner", {
                            Parent = SubItems["Avatar"].Instance,
                            Name = "\0",
                            CornerRadius = UDimNew(0, 7)
                        })
                    end
                end
            end

            Library:TapConnect(Items["SendButton"], function()
                if GlobalChat:GetTypedMessage() == "" then
                    return
                end

                OnMessagePressed()
            end)

            Items["Messages"]:Connect("ChildAdded", function()
                task.wait()
                Items["Messages"]:Tween(nil, {CanvasPosition = Vector2New(0, Items["Messages"].Instance.AbsoluteCanvasSize.Y - Items["Messages"].Instance.AbsoluteSize.Y)})
            end)

            for Index, Value in Items["GlobalChat"].Instance:GetDescendants() do 
                if Value.ClassName:find("UI") then 
                    continue 
                end

                Value.ZIndex = 2
            end

            Items["GlobalChat"].Instance.ZIndex = 2
            Items["SendIcon"].Instance.ZIndex = 3

            return GlobalChat 
        end

        Library.Pages.Section = function(self, Data)
            Data = Data or { }

            local Section = {
                Window = self.Window,
                Page = self,

                Name = Data.Name or Data.name or "Section",
                Description = Data.Description or Data.description or "",
                Icon = Data.Icon or Data.icon or "123944728972740",
                Side = Data.Side or Data.side or 1,
                EnableToggle = Data.EnableToggle or Data.enabletoggle or false,

                Items = { },
                IsActive = true,
                Elements = { }
            }

            local Items = { } do
                Items["Section"] = Instances:Create("Frame", {
                    Parent = Section.Page.ColumnsData[Section.Side].Instance,
                    Name = "\0",
                    BorderColor3 = FromRGB(0, 0, 0),
                    BackgroundTransparency = 0.04,
                    ClipsDescendants = true,
                    Size = UDim2New(1, 0, 0, 45),
                    ZIndex = 2,
                    AutomaticSize = Enum.AutomaticSize.Y,
                    BackgroundColor3 = FromRGB(29, 28, 32)
                })  Items["Section"]:AddToTheme({BackgroundColor3 = "Section Background"})

                Instances:Create("UIStroke", {
                    Parent = Items["Section"].Instance,
                    Name = "\0",
                    Thickness = 1,
                    Transparency = 0.1,
                    Color = Library.Theme.Outline,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                }):AddToTheme({Color = "Outline"})
                
                Items["Top"] = Instances:Create("Frame", {
                    Parent = Items["Section"].Instance,
                    Name = "\0",
                    BackgroundTransparency = 1,
                    Size = UDim2New(1, 0, 0, 62),
                    BorderColor3 = FromRGB(0, 0, 0),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(31, 31, 36)
                })  Items["Top"]:AddToTheme({BackgroundColor3 = "Outline"})
                
                Items["TopBackground"] = Instances:Create("Frame", {
                    Parent = Items["Top"].Instance,
                    Name = "\0",
                    BorderColor3 = FromRGB(0, 0, 0),
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 1, 0, 1),
                    Size = UDim2New(1, -2, 1, -2),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(26, 26, 30)
                })  Items["TopBackground"]:AddToTheme({BackgroundColor3 = "Section Top"})
                
                Items["IconTile"] = Instances:Create("Frame", {
                    Parent = Items["TopBackground"].Instance,
                    Name = "\0",
                    AnchorPoint = Vector2New(0, 0.5),
                    Position = UDim2New(0, 18, 0.5, 0),
                    Size = UDim2New(0, 34, 0, 34),
                    BackgroundTransparency = 0,
                    BorderSizePixel = 0,
                    ZIndex = 2,
                    BackgroundColor3 = FromRGB(31, 30, 41)
                })  Items["IconTile"]:AddToTheme({BackgroundColor3 = "Element"})

                Instances:Create("UIStroke", {
                    Parent = Items["IconTile"].Instance,
                    Name = "\0",
                    Thickness = 1,
                    Transparency = 0.2,
                    Color = Library.Theme.Outline,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                }):AddToTheme({Color = "Outline"})

                Instances:Create("UICorner", {
                    Parent = Items["IconTile"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 9)
                })

                Items["Icon"] = Instances:Create("ImageLabel", {
                    Parent = Items["IconTile"].Instance,
                    Name = "\0",
                    ImageColor3 = FromRGB(255, 255, 255),
                    Size = UDim2New(0, 18, 0, 18),
                    AnchorPoint = Vector2New(0.5, 0.5),
                    Image = Library:ResolveImage(Section.Icon),
                    BackgroundTransparency = 1,
                    Position = UDim2New(0.5, 0, 0.5, 0),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })
                
                Instances:Create("UIGradient", {
                    Parent = Items["Icon"].Instance,
                    Name = "\0",
                    Enabled = false,
                    Color = RGBSequence{RGBSequenceKeypoint(0, FromRGB(131, 131, 131)), RGBSequenceKeypoint(1, FromRGB(255, 255, 255))}
                }):AddToTheme({Color = function()
                    return RGBSequence{RGBSequenceKeypoint(0, Library.Theme.Accent), RGBSequenceKeypoint(1, Library.Theme.AccentGradient)}
                end})
                
                Items["Description"] = Instances:Create("TextLabel", {
                    Parent = Items["TopBackground"].Instance,
                    Name = "\0",
                    FontFace = Library.FontRegular or Library.Font,
                    TextColor3 = FromRGB(183, 183, 183),
                    Text = Section.Description,
                    AutomaticSize = Enum.AutomaticSize.X,
                    Size = UDim2New(0, 0, 0, 14),
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 64, 0, 34),
                    TextTransparency = 0.45,
                    ZIndex = 2,
                    TextSize = Library.TextSize.Small,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Description"]:AddToTheme({TextColor3 = "Text"})
                
                Instances:Create("UICorner", {
                    Parent = Items["TopBackground"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 10)
                })
                
                Items["Title"] = Instances:Create("TextLabel", {
                    Parent = Items["TopBackground"].Instance,
                    Name = "\0",
                    FontFace = Library.FontHeavy or Library.FontBold or Library.Font,
                    TextColor3 = FromRGB(248, 248, 248),
                    Text = Section.Name,
                    AutomaticSize = Enum.AutomaticSize.X,
                    Size = UDim2New(0, 0, 0, 18),
                    BackgroundTransparency = 1,
                    Position = (Section.Description == "") and UDim2New(0, 64, 0, 21) or UDim2New(0, 64, 0, 12),
                    ZIndex = 2,
                    TextSize = Library.TextSize.Large + 1,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Title"]:AddToTheme({TextColor3 = "Text"})
                
                Items["Toggle"] = Instances:Create("TextButton", {
                    Parent = Items["Top"].Instance,
                    Name = "\0",
                    Active = false,
                    Visible = Section.EnableToggle,
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    AnchorPoint = Vector2New(1, 0.5),
                    Selectable = false,
                    Position = UDim2New(1, -15, 0.5, 0),
                    Size = UDim2New(0, 26, 0, 16),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })
                
                Items["Circle"] = Instances:Create("Frame", {
                    Parent = Items["Toggle"].Instance,
                    Name = "\0",
                    BorderColor3 = FromRGB(0, 0, 0),
                    AnchorPoint = Vector2New(1, 0.5),
                    Position = UDim2New(1, -4, 0.5, 0),
                    Size = UDim2New(0, 8, 0, 8),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Circle"]:AddToTheme({BackgroundColor3 = "Text"})
                
                Instances:Create("UICorner", {
                    Parent = Items["Circle"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 99999)
                })
                
                Instances:Create("UICorner", {
                    Parent = Items["Toggle"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 9)
                })
                
                Items["Gradient"] = Instances:Create("UIGradient", {
                    Parent = Items["Toggle"].Instance,
                    Name = "\0",
                    Rotation = -115,
                    Color = RGBSequence{RGBSequenceKeypoint(0, FromRGB(255, 255, 255)), RGBSequenceKeypoint(1, FromRGB(143, 143, 143))}
                })  Items["Gradient"]:AddToTheme({Color = function()
                    return RGBSequence{RGBSequenceKeypoint(0, Library.Theme.Accent), RGBSequenceKeypoint(1, Library.Theme.AccentGradient)}
                end})
                
                Instances:Create("UICorner", {
                    Parent = Items["Top"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 10)
                })

                Items["Divider"] = Instances:Create("Frame", {
                    Parent = Items["Top"].Instance,
                    Name = "\0",
                    AnchorPoint = Vector2New(0.5, 1),
                    Position = UDim2New(0.5, 0, 1, 0),
                    Size = UDim2New(1, -36, 0, 1),
                    BackgroundTransparency = 0.65,
                    BorderSizePixel = 0,
                    ZIndex = 2,
                    BackgroundColor3 = FromRGB(46, 45, 60)
                })  Items["Divider"]:AddToTheme({BackgroundColor3 = "Outline"})
                
                Items["Fill"] = Instances:Create("Frame", {
                    Parent = Items["Top"].Instance,
                    Name = "\0",
                    BorderColor3 = FromRGB(0, 0, 0),
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 1, 1, -4),
                    Size = UDim2New(1, -2, 0, 4),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(26, 26, 30)
                })  Items["Fill"]:AddToTheme({BackgroundColor3 = "Section Background"})
                
                Instances:Create("UICorner", {
                    Parent = Items["Fill"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 7)
                })
                
                Items["TopFills"] = Instances:Create("Frame", {
                    Parent = Items["Top"].Instance,
                    Name = "\0",
                    BorderColor3 = FromRGB(0, 0, 0),
                    AnchorPoint = Vector2New(0, 1),
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 0, 1, 0),
                    Size = UDim2New(1, 0, 0, 3),
                    Visible = false,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  
                
                Items["Right1"] = Instances:Create("Frame", {
                    Parent = Items["TopFills"].Instance,
                    Name = "\0",
                    BorderColor3 = FromRGB(0, 0, 0),
                    AnchorPoint = Vector2New(1, 0),
                    BackgroundTransparency = 0.6499999761581421,
                    Position = UDim2New(1, -1, 0, 0),
                    Size = UDim2New(0, 1, 0, 1),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(26, 26, 30)
                })  Items["Right1"]:AddToTheme({BackgroundColor3 = "Section Background"})
                
                Items["Right2"] = Instances:Create("Frame", {
                    Parent = Items["TopFills"].Instance,
                    Name = "\0",
                    BorderColor3 = FromRGB(0, 0, 0),
                    AnchorPoint = Vector2New(1, 0),
                    BackgroundTransparency = 0.6499999761581421,
                    Position = UDim2New(1, -1, 0, 1),
                    Size = UDim2New(0, 1, 0, 1),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(26, 26, 30)
                })  Items["Right2"]:AddToTheme({BackgroundColor3 = "Section Background"})
                
                Items["Right3"] = Instances:Create("Frame", {
                    Parent = Items["TopFills"].Instance,
                    Name = "\0",
                    BorderColor3 = FromRGB(0, 0, 0),
                    AnchorPoint = Vector2New(1, 0),
                    BackgroundTransparency = 0.6499999761581421,
                    Position = UDim2New(1, -2, 0, 1),
                    Size = UDim2New(0, 1, 0, 1),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(26, 26, 30)
                })  Items["Right3"]:AddToTheme({BackgroundColor3 = "Section Background"})
                
                Items["Left1"] = Instances:Create("Frame", {
                    Parent = Items["TopFills"].Instance,
                    Name = "\0",
                    BorderColor3 = FromRGB(0, 0, 0),
                    AnchorPoint = Vector2New(1, 0),
                    BackgroundTransparency = 0.6499999761581421,
                    Position = UDim2New(0, 2, 0, 0),
                    Size = UDim2New(0, 1, 0, 1),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(26, 26, 30)
                })  Items["Left1"]:AddToTheme({BackgroundColor3 = "Section Background"})
                
                Items["Left2"] = Instances:Create("Frame", {
                    Parent = Items["TopFills"].Instance,
                    Name = "\0",
                    BorderColor3 = FromRGB(0, 0, 0),
                    AnchorPoint = Vector2New(1, 0),
                    BackgroundTransparency = 0.6499999761581421,
                    Position = UDim2New(0, 2, 0, 1),
                    Size = UDim2New(0, 1, 0, 1),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(26, 26, 30)
                })  Items["Left2"]:AddToTheme({BackgroundColor3 = "Section Background"})
                
                Items["Left3"] = Instances:Create("Frame", {
                    Parent = Items["TopFills"].Instance,
                    Name = "\0",
                    BorderColor3 = FromRGB(0, 0, 0),
                    AnchorPoint = Vector2New(1, 0),
                    BackgroundTransparency = 0.6499999761581421,
                    Position = UDim2New(0, 3, 0, 1),
                    Size = UDim2New(0, 1, 0, 1),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(26, 26, 30)
                })  Items["Left3"]:AddToTheme({BackgroundColor3 = "Section Background"})
                
                Instances:Create("UICorner", {
                    Parent = Items["Section"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 12)
                })
                
                Items["Background"] = Instances:Create("Frame", {
                    Parent = Items["Section"].Instance,
                    Name = "\0",
                    BorderColor3 = FromRGB(0, 0, 0),
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 1, 0, 62),
                    Size = UDim2New(1, -2, 1, -63),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(24, 22, 25)
                })  Items["Background"]:AddToTheme({BackgroundColor3 = "Section Background"})
                
                Items["Content"] = Instances:Create("Frame", {
                    Parent = Items["Background"].Instance,
                    Name = "\0",
                    BorderColor3 = FromRGB(0, 0, 0),
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 18, 0, 18),
                    Size = UDim2New(1, -36, 0, 0),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.Y,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })
                
                Instances:Create("UIListLayout", {
                    Parent = Items["Content"].Instance,
                    Name = "\0",
                    Padding = UDimNew(0, 13),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })                

                Items["Fade"] = Instances:Create("TextButton", {
                    Parent = Items["Background"].Instance,
                    Name = "\0",
                    BackgroundTransparency = 1,
                    Size = UDim2New(0, 0, 10, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    AutoButtonColor = false,
                    Visible = false,
                    Text = "",
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(24, 22, 25)
                })  Items["Fade"]:AddToTheme({BackgroundColor3 = "Section Background"})
                
                Instances:Create("UICorner", {
                    Parent = Items["Fade"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 12)
                })                

                Instances:Create("UIPadding", {
                    Parent = Items["Content"].Instance,
                    Name = "\0",
                    PaddingBottom = UDimNew(0, 22)
                })

                Section.Items = Items
            end

            function Section:ToggleBackground()
                Section.IsActive = not Section.IsActive

                if not Section.IsActive then 
                    Items["Fade"].Instance.Visible = true
                    Items["Fade"]:Tween(nil, {BackgroundTransparency = 0.3})
    
                    Items["Gradient"].Instance.Enabled = false
                    Items["Toggle"]:ChangeItemTheme({BackgroundColor3 = "Element"})
                    Items["Toggle"]:Tween(nil, {BackgroundColor3 = Library.Theme.Element})
                    Items["Circle"]:Tween(nil, {AnchorPoint = Vector2New(0, 0.5), Position = UDim2New(0, 4, 0.5, 0), BackgroundColor3 = Library.Theme.Text, BackgroundTransparency = 0.6})
                else
                    Items["Fade"]:Tween(nil, {BackgroundTransparency = 1})
                    task.spawn(function() 
                        task.wait(Library.Tween.Time)
                        Items["Fade"].Instance.Visible = false
                    end)

                    Items["Gradient"].Instance.Enabled = true
                    Items["Toggle"]:ChangeItemTheme({BackgroundColor3 = "Text"})
                    Items["Toggle"]:Tween(nil, {BackgroundColor3 = Library.Theme.Text})
                    Items["Circle"]:Tween(nil, {AnchorPoint = Vector2New(1, 0.5), Position = UDim2New(1, -4, 0.5, 0), BackgroundColor3 = Library.Theme.Text, BackgroundTransparency = 0})
                end
            end

            Library:Connect(Items["Content"].Instance.Changed, function(Property)
                if Property == "AbsoluteSize" then
                    Items["Fade"].Instance.Size = UDim2New(1, 0, 0, Items["Content"].Instance.AbsoluteSize.Y + 10)
                end
            end)

            function Section:TweenElements(Bool, Debounce)
                for Index, Value in Section.Elements do
                    Value:RefreshPosition(Bool)
                    if not Debounce then 
                        task.wait(0.03)
                    end
                end
            end

            Library:TapConnect(Items["Toggle"], function()
                Section:ToggleBackground()
            end)

            Section.Page.Sections[Section.Name] = Section

            return setmetatable(Section, Library.Sections)
        end

        Library.Sections.Toggle = function(self, Data)
            Data = Data or { }
            
            local Toggle = {
                Window = self.Window,
                Page = self.Page,
                Section = self,

                Name = Data.Name or Data.name or "Toggle",
                Flag = Data.Flag or Data.flag or Library:NextFlag(),
                Default = Data.Default or Data.default or false,
                Callback = Data.Callback or Data.callback or function() end,

                Value = false
            }

            local function CheckColor()
                local A = Library.Theme.Accent
                local Bright = (A.R * 0.299 + A.G * 0.587 + A.B * 0.114) > 0.6
                return Bright and FromRGB(15, 15, 20) or FromRGB(255, 255, 255)
            end

            local Items = { } do 
                Items["Toggle"] = Instances:Create("TextButton", {
                    Parent = Toggle.Section.Items["Content"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(0, 0, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    BackgroundTransparency = 1,
                    Size = UDim2New(1, 0, 0, 20),
                    ZIndex = 2,
                    TextSize = Library.TextSize.Normal,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })
                
                Items["Indicator"] = Instances:Create("Frame", {
                    Parent = Items["Toggle"].Instance,
                    Name = "\0",
                    Size = UDim2New(0, 20, 0, 20),
                    ZIndex = 2,
                    BackgroundColor3 = FromRGB(31, 30, 41)
                })  Items["Indicator"]:AddToTheme({BackgroundColor3 = "Element"})
                Instances:Create("UICorner", {
                    Parent = Items["Indicator"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 6)
                })
                Items["Stroke"] = Instances:Create("UIStroke", {
                    Parent = Items["Indicator"].Instance,
                    Name = "\0",
                    Thickness = 1,
                    Transparency = 0,
                    Color = Library.Theme.Outline,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                })  Items["Stroke"]:AddToTheme({Color = "Outline"})
                
                Items["Accent"] = Instances:Create("Frame", {
                    Parent = Items["Indicator"].Instance,
                    Name = "\0",
                    Size = UDim2New(0, 0, 0, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255),
                    AnchorPoint = Vector2New(0.5, 0.5),
                    Position = UDim2New(0.5, 0, 0.5, 0)
                })  --Items["Accent"]:AddToTheme({BackgroundColor3 = "Accent"})

                Instances:Create("UICorner", {
                    Parent = Items["Accent"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 6)
                })

                Items["CheckImage"] = Instances:Create("ImageLabel", {
                    Parent = Items["Accent"].Instance,
                    Name = "\0",
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(0, 0, 0, 0),
                    AnchorPoint = Vector2New(0.5, 0.5),
                    Image = "rbxassetid://121760666525660",
                    BackgroundTransparency = 1,
                    Position = UDim2New(0.5, 0, 0.5, 0),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    ImageTransparency = 1,
                    ImageColor3 = FromRGB(255, 255, 255),
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })
                Items["CheckImage"]:AddToTheme({ImageColor3 = CheckColor})
                
                Items["Text"] = Instances:Create("TextLabel", {
                    Parent = Items["Toggle"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(240, 240, 240),
                    TextTransparency = 0.30000001192092896,
                    Text = Toggle.Name,
                    AutomaticSize = Enum.AutomaticSize.X,
                    Size = UDim2New(0, 0, 0, 15),
                    AnchorPoint = Vector2New(0, 0.5),
                    Position = UDim2New(0, 30, 0.5, 0),
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    BorderColor3 = FromRGB(0, 0, 0),
                    ZIndex = 2,
                    TextSize = Library.TextSize.Normal,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Text"]:AddToTheme({TextColor3 = "Text"})

                Items["Gradient"] = Instances:Create("UIGradient", {
                    Parent = Items["Accent"].Instance,
                    Name = "\0",
                    Enabled = true,
                    Rotation = -115,
                    Color = RGBSequence{RGBSequenceKeypoint(0, FromRGB(255, 255, 255)), RGBSequenceKeypoint(1, FromRGB(143, 143, 143))}
                })  Items["Gradient"]:AddToTheme({Color = function()
                    return RGBSequence{RGBSequenceKeypoint(0, Library.Theme.Accent), RGBSequenceKeypoint(1, Library.Theme.AccentGradient)}
                end})

                Items["Toggle"]:OnHover(function()
                    Items["Text"]:Tween(nil, {TextTransparency = 0})
                    if not Toggle.Value then
                        Items["Stroke"]:Tween(nil, {Color = Library.Theme.Accent})
                    end
                end)
                Items["Toggle"]:OnHoverLeave(function()
                    Items["Text"]:Tween(nil, {TextTransparency = Toggle.Value and 0 or 0.3})
                    if not Toggle.Value then
                        Items["Stroke"]:Tween(nil, {Color = Library.Theme.Outline})
                    end
                end)
            end

            Items["Indicator"].Instance.Position = UDim2New(0, 60, 0, 0)
            Items["Text"].Instance.Position = UDim2New(0, 90, 0.5, 0)

            --Toggle.Section.Items["Fade"].Instance.Size = UDim2New(1, 0, 0, Toggle.Section.Items["Content"].Instance.AbsoluteSize.X - 180)

            function Toggle:Get()
                return Toggle.Value 
            end

            function Toggle:Set(Value)
                Toggle.Value = Value 
                Library.Flags[Toggle.Flag] = Value 

                if Toggle.Value then 
                    Items["Accent"]:Tween(TweenInfo.new(Library.Tween.Time + 0.1, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {BackgroundTransparency = 0, Size = UDim2New(1, 0, 1, 0)})
                    Items["CheckImage"].Instance.ImageColor3 = CheckColor()
                    Items["CheckImage"]:Tween(nil, {ImageTransparency = 0, Size = UDim2New(0, 12, 0, 10)})
                    Items["Stroke"]:ChangeItemTheme({Color = "Accent"})
                    Items["Stroke"]:Tween(nil, {Color = Library.Theme.Accent})
                    Items["Text"]:Tween(nil, {TextTransparency = 0})

                    --Items["Gradient"].Instance.Enabled = true 
                else
                    Items["Accent"]:Tween(TweenInfo.new(Library.Tween.Time + 0.05, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {BackgroundTransparency = 1, Size = UDim2New(0, 0, 0, 0)})
                    Items["CheckImage"]:Tween(nil, {ImageTransparency = 1, Size = UDim2New(0, 0, 0, 0)})
                    Items["Stroke"]:ChangeItemTheme({Color = "Outline"})
                    Items["Stroke"]:Tween(nil, {Color = Library.Theme.Outline})
                    Items["Text"]:Tween(nil, {TextTransparency = 0.3})

                    --Items["Gradient"].Instance.Enabled = false
                end

                -- the theme may change during the tween, so set the actual color
                task.delay(Library.Tween.Time + 0.05, function()
                    Items["Stroke"].Instance.Color = Library.Theme[Toggle.Value and "Accent" or "Outline"]
                end)

                if Toggle.Callback then 
                    Library:SafeCall(Toggle.Callback, Toggle.Value)
                end
            end

            local SettingsItem = { }

            function Toggle:Settings(Size)
                local Settings = {
                    IsOpen = false,
                    Name = "",
                    Items = { },
                    IsSettings = true,
                    Elements = { } 
                }
                Toggle.Settings = Settings

                SettingsItem = { } do 
                    SettingsItem["Settings"] = Instances:Create("Frame", {
                        Parent = Library.UnusedHolder.Instance,
                        Name = "\0",
                        Visible = false,
                        BorderColor3 = FromRGB(0, 0, 0),
                        AnchorPoint = Vector2New(0.5, 0.5),
                        BorderSizePixel = 0,
                        Position = UDim2New(0.8949604630470276, 0, 0.2945185601711273, 0),
                        Size = UDim2New(0, 245, 0, 159),
                        ZIndex = 2,
                        AutomaticSize = Enum.AutomaticSize.Y,
                        BackgroundColor3 = FromRGB(21, 21, 24)
                    })  SettingsItem["Settings"]:AddToTheme({BackgroundColor3 = "Background"})

                    Instances:Create("UICorner", {
                        Parent = SettingsItem["Settings"].Instance,
                        Name = "\0",
                        CornerRadius = UDimNew(0, 10)
                    })                    

                    SettingsItem["SettingsIcon"] = Instances:Create("ImageLabel", {
                        Parent = Items["Text"].Instance,
                        Name = "\0",
                        ImageColor3 = FromRGB(141, 141, 150),
                        BorderColor3 = FromRGB(0, 0, 0),
                        Size = UDim2New(0, 14, 0, 14),
                        AnchorPoint = Vector2New(0, 0.5),
                        Image = "rbxassetid://101500482366184",
                        BackgroundTransparency = 1,
                        Position = UDim2New(1, 6, 0.5, 1),
                        ZIndex = 2,
                        BorderSizePixel = 0,
                        BackgroundColor3 = FromRGB(255, 255, 255)
                    })  Items["SettingsIcon"] = SettingsItem["SettingsIcon"]

                    SettingsItem["Content"] = Instances:Create("ScrollingFrame", {
                        Parent = SettingsItem["Settings"].Instance,
                        Name = "\0",
                        AutomaticCanvasSize = Enum.AutomaticSize.Y,
                        Selectable = false,
                        Size = UDim2New(1, -8, 1, -46),
                        Position = UDim2New(0, 4, 0, 4),
                        ScrollBarThickness = IsMobile and 5 or 3,
                        BackgroundColor3 = FromRGB(255, 255, 255),
                        BorderColor3 = FromRGB(0, 0, 0),
                        BorderSizePixel = 0,
                        BackgroundTransparency = 1,
                        CanvasSize = UDim2New(0, 0, 0, 0)
                    })  SettingsItem["Content"]:AddToTheme({ScrollBarImageColor3 = "Accent"})
                    
                    Instances:Create("UIListLayout", {
                        Parent = SettingsItem["Content"].Instance,
                        Name = "\0",
                        Padding = UDimNew(0, 4),
                        SortOrder = Enum.SortOrder.LayoutOrder
                    })
                    
                    Instances:Create("UIPadding", {
                        Parent = SettingsItem["Content"].Instance,
                        Name = "\0",
                        PaddingTop = UDimNew(0, 4),
                        PaddingBottom = UDimNew(0, 4),
                        PaddingRight = UDimNew(0, 4),
                        PaddingLeft = UDimNew(0, 4)
                    })

                    SettingsItem["Button"] = Instances:Create("TextButton", {
                        Parent = SettingsItem["Settings"].Instance,
                        Name = "\0",
                        FontFace = Library.Font,
                        TextColor3 = FromRGB(0, 0, 0),
                        BorderColor3 = FromRGB(0, 0, 0),
                        Text = "",
                        AutoButtonColor = false,
                        BorderSizePixel = 0,
                        Size = UDim2New(1, -16, 0, 32),
                        ZIndex = 2,
                        AnchorPoint = Vector2New(0, 1),
                        Position = UDim2New(0, 8, 1, -8),
                        TextSize = Library.TextSize.Normal,
                        BackgroundColor3 = FromRGB(27, 26, 29)
                    })  SettingsItem["Button"]:AddToTheme({BackgroundColor3 = "Element"})
    
                    SettingsItem["Accent"] = Instances:Create("Frame", {
                        Parent = SettingsItem["Button"].Instance,
                        Name = "\0",
                        Size = UDim2New(0, 0, 0, 0),
                        BorderColor3 = FromRGB(0, 0, 0),
                        ZIndex = 2,
                        BorderSizePixel = 0,
                        BackgroundTransparency = 1,
                        BackgroundColor3 = FromRGB(255, 255, 255),
                        AnchorPoint = Vector2New(0.5, 0.5),
                        Position = UDim2New(0.5, 0, 0.5, 0)
                    })  --SettingsItem["Accent"]:AddToTheme({BackgroundColor3 = "Accent"})
    
                    SettingsItem["Gradient"] = Instances:Create("UIGradient", {
                        Parent = SettingsItem["Accent"].Instance,
                        Name = "\0",
                        Enabled = true,
                        Rotation = -115,
                        Color = RGBSequence{RGBSequenceKeypoint(0, FromRGB(255, 255, 255)), RGBSequenceKeypoint(1, FromRGB(143, 143, 143))}
                    })  SettingsItem["Gradient"]:AddToTheme({Color = function()
                        return RGBSequence{RGBSequenceKeypoint(0, Library.Theme.Accent), RGBSequenceKeypoint(1, Library.Theme.AccentGradient)}
                    end})
    
                    Instances:Create("UICorner", {
                        Parent = SettingsItem["Accent"].Instance,
                        Name = "\0",
                        CornerRadius = UDimNew(0, 7)
                    })
                    
                    Instances:Create("UICorner", {
                        Parent = SettingsItem["Button"].Instance,
                        Name = "\0",
                        CornerRadius = UDimNew(0, 7)
                    })
                    
                    SettingsItem["Text"] = Instances:Create("TextLabel", {
                        Parent = SettingsItem["Button"].Instance,
                        Name = "\0",
                        FontFace = Library.Font,
                        TextColor3 = FromRGB(240, 240, 240),
                        TextTransparency = 0.30000001192092896,
                        Text = "Close",
                        AutomaticSize = Enum.AutomaticSize.X,
                        Size = UDim2New(0, 0, 0, 15),
                        AnchorPoint = Vector2New(0.5, 0.5),
                        BorderSizePixel = 0,
                        BackgroundTransparency = 1,
                        Position = UDim2New(0.5, 0, 0.5, 0),
                        BorderColor3 = FromRGB(0, 0, 0),
                        ZIndex = 2,
                        TextSize = Library.TextSize.Normal,
                        BackgroundColor3 = FromRGB(255, 255, 255)
                    })  SettingsItem["Text"]:AddToTheme({TextColor3 = "Text"})   

                    SettingsItem["Button"]:OnHover(function()
                        SettingsItem["Accent"]:Tween(TweenInfo.new(Library.Tween.Time + 0.15, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Size = UDim2New(1, 0, 1, 0), BackgroundTransparency = 0})
                    end)
    
                    SettingsItem["Button"]:OnHoverLeave(function()
                        SettingsItem["Accent"]:Tween(TweenInfo.new(Library.Tween.Time + 0.15, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Size = UDim2New(0, 0, 0, 0), BackgroundTransparency = 1})
                    end)
                end

                local RenderStepped 
                local Debounce = false

                function Settings:SetOpen(Bool)
                    if Debounce then 
                        return
                    end
    
                    Settings.IsOpen = Bool
    
                    Debounce = true 
    
                    if Settings.IsOpen then 
                        task.spawn(function()
                            for Index, Value in Settings.Elements do
                                Value:RefreshPosition(true)
                                task.wait(0.03)
                            end
                        end)

                        SettingsItem["Settings"].Instance.Visible = true
                        SettingsItem["Settings"].Instance.Parent = Library.Holder.Instance
                        
                        RenderStepped = RunService.RenderStepped:Connect(function()
                            local S = Library:SyncPopupScale(SettingsItem["Settings"].Instance)
                            SettingsItem["Settings"].Instance.Position = UDim2New(
                                0, Items["Toggle"].Instance.AbsolutePosition.X + Items["Toggle"].Instance.AbsoluteSize.X / 1.9 + 15 * S, 
                                0, Items["Toggle"].Instance.AbsolutePosition.Y + Items["Toggle"].Instance.AbsoluteSize.Y + Size * S / 1.9)
                            SettingsItem["Settings"].Instance.Size = UDim2New(0, 245, 0, Size)
                        end)
    
                        for Index, Value in Library.OpenFrames do 
                            if Value ~= Settings then 
                                Value:SetOpen(false)
                            end
                        end
    
                        Library.OpenFrames[Settings] = Settings 
                    else
                        for Index, Value in Settings.Elements do
                            Value:RefreshPosition(false)
                        end

                        if Library.OpenFrames[Settings] then 
                            Library.OpenFrames[Settings] = nil
                        end
    
                        if RenderStepped then 
                            RenderStepped:Disconnect()
                            RenderStepped = nil
                        end
                    end
    
                    local Descendants = SettingsItem["Settings"].Instance:GetDescendants()
                    TableInsert(Descendants, SettingsItem["Settings"].Instance)
    
                    local NewTween
    
                    for Index, Value in Descendants do 
                        local TransparencyProperty = Tween:GetProperty(Value)
    
                        if not TransparencyProperty then
                            continue 
                        end
    
                        if not Value.ClassName:find("UI") then 
                            Value.ZIndex = Settings.IsOpen and 7 or 1
                        end
    
                        if type(TransparencyProperty) == "table" then 
                            for _, Property in TransparencyProperty do 
                                NewTween = Tween:FadeItem(Value, Property, Bool, Library.FadeSpeed)
                            end
                        else
                            NewTween = Tween:FadeItem(Value, TransparencyProperty, Bool, Library.FadeSpeed)
                        end
                    end
                    
                    local CompletedSignal = NewTween and NewTween.Tween.Completed

                local function WhenFadeDone(FadeCallback)
                    if CompletedSignal then
                        CompletedSignal:Connect(FadeCallback)
                    else
                        task.delay(Library.FadeSpeed or 0.2, FadeCallback)
                    end
                end

                WhenFadeDone(function()
                        Debounce = false 
                        SettingsItem["Settings"].Instance.Visible = Settings.IsOpen
                        task.wait(0.2)
                        SettingsItem["Settings"].Instance.Parent = not Settings.IsOpen and Library.UnusedHolder.Instance or Library.Holder.Instance
                    end)
                end

                Library:TapConnect(SettingsItem["Button"], function()
                    Settings:SetOpen(false)
                end)

                Library:TapConnect(SettingsItem["SettingsIcon"], function()
                    Settings:SetOpen(not Settings.IsOpen)
                end)

                Library:Connect(UserInputService.InputBegan, function(Input)
                    if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then 
                        if Library:IsMouseOverFrame(SettingsItem["Settings"]) then
                            return 
                        end

                        Settings:SetOpen(false)
                    end
                end)

                Settings.Items = SettingsItem

                setmetatable(Settings, Library.Sections)
                return Settings
            end

            function Toggle:SetVisibility(Bool)
                Items["Toggle"].Instance.Visible = Bool 
            end

            function Toggle:Colorpicker(Data)
                Data = Data or { }

                local Colorpicker = {
                    Window = Toggle.Window,
                    Page = Toggle.Page,
                    Section = Toggle.Section,

                    Flag = Data.Flag or Data.flag or Library:NextFlag(),
                    Default = Data.Default or Data.default or Color3.fromRGB(255, 255, 255),
                    Callback = Data.Callback or Data.callback or function() end,
                    Alpha = Data.Alpha or Data.alpha or false
                }

                local NewColorpicker, ColorpickerItems = Library:CreateColorpicker({
                    Parent = Items["SubElements"],
                    Page = Colorpicker.Page,
                    Section = Colorpicker.Section,
                    Flag = Colorpicker.Flag,
                    Default = Colorpicker.Default,
                    Callback = Colorpicker.Callback,
                    Alpha = Colorpicker.Alpha
                })

                return NewColorpicker
            end

            function Toggle:Keybind(Data)
                Data = Data or { }

                local Keybind = {
                    Window = Toggle.Window,
                    Page = Toggle.Page,
                    Section = Toggle.Section,

                    Flag = Data.Flag or Data.flag or Library:NextFlag(),
                    Default = Data.Default or Data.default or Enum.KeyCode.E,
                    Callback = Data.Callback or Data.callback or function() end,
                    Mode = Data.Mode or Data.mode or "Toggle"
                }

                local NewKeybind, KeybindItems = Library:CreateKeybind({
                    Parent = Items["SubElements"],
                    Page = Keybind.Page,
                    Section = Keybind.Section,
                    Flag = Keybind.Flag,
                    Default = Keybind.Default,
                    Mode = Keybind.Mode,
                    Callback = Keybind.Callback
                })

                return NewKeybind
            end

            function Toggle:RefreshPosition(Bool)
                if Bool then 
                    Items["Indicator"]:Tween(TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Position = UDim2New(0, 0, 0, 0)})
                    Items["Text"]:Tween(TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Position = UDim2New(0, 30, 0.5, 0)})
                else
                    Items["Indicator"].Instance.Position = UDim2New(0, 60, 0, 0)
                    Items["Text"].Instance.Position = UDim2New(0, 90, 0.5, 0)
                end 
            end

            Library:TapConnect(Items["Toggle"], function()
                if Items["SettingsIcon"] and Library:IsMouseOverFrame(Items["SettingsIcon"]) then
                    return
                end

                Toggle:Set(not Toggle.Value)
            end)

            Toggle:Set(Toggle.Default)

            Library.SetFlags[Toggle.Flag] = function(Value)
                Toggle:Set(Value)
            end

            Library:AddTooltip(Items["Toggle"], Data.Tooltip)

            Toggle.Section.Elements[#Toggle.Section.Elements+1] = Toggle

            return Toggle 
        end

        Library.Sections.Button = function(self, Data)
            Data = Data or { }

            local Button = {
                Window = self.Window,
                Page = self.Page,
                Section = self,

                Name = Data.Name or Data.name or "Button",
                Icon = Data.Icon or Data.icon or nil,
                Callback = Data.Callback or Data.callback or function() end
            }

            local Items = { } do 
                Items["Button"] = Instances:Create("TextButton", {
                    Parent = Button.Section.Items["Content"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(0, 0, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    BorderSizePixel = 0,
                    Size = UDim2New(1, 0, 0, Touch(44, 36)),
                    ZIndex = 2,
                    TextSize = Library.TextSize.Normal,
                    BackgroundColor3 = FromRGB(27, 26, 29)
                })  Items["Button"]:AddToTheme({BackgroundColor3 = "Element"})

                Items["Stroke"] = Instances:Create("UIStroke", {
                    Parent = Items["Button"].Instance,
                    Name = "\0",
                    Thickness = 1,
                    Transparency = 0.2,
                    Color = Library.Theme.Outline,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                })  Items["Stroke"]:AddToTheme({Color = "Outline"})

                Items["Accent"] = Instances:Create("Frame", {
                    Parent = Items["Button"].Instance,
                    Name = "\0",
                    Size = UDim2New(0, 0, 0, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    BackgroundColor3 = FromRGB(255, 255, 255),
                    AnchorPoint = Vector2New(0.5, 0.5),
                    Position = UDim2New(0.5, 0, 0.5, 0)
                })  --Items["Accent"]:AddToTheme({BackgroundColor3 = "Accent"})

                Items["Gradient"] = Instances:Create("UIGradient", {
                    Parent = Items["Accent"].Instance,
                    Name = "\0",
                    Enabled = true,
                    Rotation = -115,
                    Color = RGBSequence{RGBSequenceKeypoint(0, FromRGB(255, 255, 255)), RGBSequenceKeypoint(1, FromRGB(143, 143, 143))}
                })  Items["Gradient"]:AddToTheme({Color = function()
                    return RGBSequence{RGBSequenceKeypoint(0, Library.Theme.Accent), RGBSequenceKeypoint(1, Library.Theme.AccentGradient)}
                end})

                Instances:Create("UICorner", {
                    Parent = Items["Accent"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 8)
                })
                
                Instances:Create("UICorner", {
                    Parent = Items["Button"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 8)
                })
                
                Items["Text"] = Instances:Create("TextLabel", {
                    Parent = Items["Button"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(240, 240, 240),
                    TextTransparency = 0.1,
                    Text = Button.Name,
                    AutomaticSize = Enum.AutomaticSize.X,
                    Size = UDim2New(0, 0, 0, 15),
                    AnchorPoint = Vector2New(0.5, 0.5),
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    Position = UDim2New(0.5, 0, 0.5, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    ZIndex = 2,
                    TextSize = Library.TextSize.Normal,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Text"]:AddToTheme({TextColor3 = "Text"})          
                
                if Button.Icon then 
                    Items["Icon"] = Instances:Create("ImageLabel", {
                        Parent = Items["Text"].Instance,
                        Name = "\0",
                        ImageColor3 = FromRGB(240, 240, 240),
                        ImageTransparency = 0.30000001192092896,
                        BorderColor3 = FromRGB(0, 0, 0),
                        Size = UDim2New(0, 18, 0, 18),
                        AnchorPoint = Vector2New(1, 0.5),
                        Image = "rbxassetid://"..Button.Icon,
                        BackgroundTransparency = 1,
                        Position = UDim2New(0, -8, 0.5, 0),
                        ZIndex = 2,
                        BorderSizePixel = 0,
                        BackgroundColor3 = FromRGB(255, 255, 255)
                    })  Items["Icon"]:AddToTheme({ImageColor3 = "Text"})
                end                    

                Items["Button"]:OnHover(function()
                    Items["Accent"]:Tween(TweenInfo.new(Library.Tween.Time + 0.15, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Size = UDim2New(1, 0, 1, 0), BackgroundTransparency = 0})
                end)

                Items["Button"]:OnHoverLeave(function()
                    Items["Accent"]:Tween(TweenInfo.new(Library.Tween.Time + 0.15, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Size = UDim2New(0, 0, 0, 0), BackgroundTransparency = 1})
                end)
            end 

            --Button.Section.Items["Fade"].Instance.Size = UDim2New(1, 0, 0, Button.Section.Items["Content"].Instance.AbsoluteSize.X - 180)

            function Button:SetVisibility(Bool)
                Items["Button"].Instance.Visible = Bool
            end

            function Button:Press()
                Items["Button"]:ChangeItemTheme({BackgroundColor3 = "Accent"})
                Items["Button"]:Tween(nil, {BackgroundColor3 = Library.Theme.Accent})

                Items["Text"]:Tween(nil, {TextColor3 = FromRGB(255, 255, 255), TextTransparency = 0})

                if Button.Icon then 
                    Items["Icon"]:Tween(nil, {ImageColor3 = FromRGB(255, 255, 255), ImageTransparency = 0})
                end

                task.wait(0.2)

                Library:SafeCall(Button.Callback)
                Items["Button"]:ChangeItemTheme({BackgroundColor3 = "Element"})
                Items["Button"]:Tween(nil, {BackgroundColor3 = Library.Theme.Element})

                Items["Text"]:Tween(nil, {TextColor3 = Library.Theme.Text, TextTransparency = 0.1})

                if Button.Icon then 
                    Items["Icon"]:Tween(nil, {ImageColor3 = Library.Theme.Text, ImageTransparency = 0.3})
                end
            end

            Library:AddTooltip(Items["Button"], Data.Tooltip)

            Library:TapConnect(Items["Button"], function()
                Button:Press()
            end)

            return Button
        end

        Library.Sections.Slider = function(self, Data)
            Data = Data or { }

            local Slider = {
                Window = self.Window,
                Page = self.Page,
                Section = self,

                Name = Data.Name or Data.name or "Slider",
                Flag = Data.Flag or Data.flag or Library:NextFlag(),
                Min = Data.Min or Data.min or 0,
                Default = Data.Default or Data.default or 0,
                Max = Data.Max or Data.max or 100,
                Suffix = Data.Suffix or Data.suffix or "",
                Decimals = Data.Decimals or Data.decimals or 1,
                Callback = Data.Callback or Data.callback or function() end,

                Value = 0,
                Sliding = false
            }

            local Items = { } do 
                Items["Slider"] = Instances:Create("Frame", {
                    Parent = Slider.Section.Items["Content"].Instance,
                    Name = "\0",
                    BackgroundTransparency = 1,
                    Size = UDim2New(1, 0, 0, 35),
                    BorderColor3 = FromRGB(0, 0, 0),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })

                Items["Text"] = Instances:Create("TextLabel", {
                    Parent = Items["Slider"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(240, 240, 240),
                    TextTransparency = 0.30000001192092896,
                    Text = Slider.Name,
                    AutomaticSize = Enum.AutomaticSize.X,
                    Size = UDim2New(0, 0, 0, 15),
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    BorderColor3 = FromRGB(0, 0, 0),
                    ZIndex = 2,
                    TextSize = Library.TextSize.Normal,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Text"]:AddToTheme({TextColor3 = "Text"})

                Items["RealSlider"] = Instances:Create("TextButton", {
                    Parent = Items["Slider"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(0, 0, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    AnchorPoint = Vector2New(0, 1),
                    BorderSizePixel = 0,
                    Position = UDim2New(0, 20, 1, -3),
                    Size = UDim2New(1, -40, 0, 7),
                    ZIndex = 2,
                    TextSize = Library.TextSize.Normal,
                    BackgroundColor3 = FromRGB(27, 26, 29)
                })  Items["RealSlider"]:AddToTheme({BackgroundColor3 = "Element"})

                Instances:Create("UICorner", {
                    Parent = Items["RealSlider"].Instance,
                    Name = "\0"
                })

                Items["Accent"] = Instances:Create("Frame", {
                    Parent = Items["RealSlider"].Instance,
                    Name = "\0",
                    Size = UDim2New(0.5, 0, 1, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  --Items["Accent"]:AddToTheme({BackgroundColor3 = "Accent"})

                Instances:Create("UICorner", {
                    Parent = Items["Accent"].Instance,
                    Name = "\0"
                })

                Items["Icon"] = Instances:Create("ImageLabel", {
                    Parent = Items["Accent"].Instance,
                    Name = "\0",
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(0, 16, 0, 12),
                    AnchorPoint = Vector2New(0.5, 0.5),
                    Image = "rbxassetid://117786983271442",
                    BackgroundTransparency = 1,
                    Position = UDim2New(1, 5, 0.5, 0),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })

                Instances:Create("UIGradient", {
                    Parent = Items["Accent"].Instance,
                    Name = "\0",
                    Rotation = -102,
                    Color = RGBSequence{RGBSequenceKeypoint(0, FromRGB(255, 255, 255)), RGBSequenceKeypoint(1, FromRGB(166, 166, 166))}
                }):AddToTheme({Color = function()
                    return RGBSequence{RGBSequenceKeypoint(0, Library.Theme.Accent), RGBSequenceKeypoint(1, Library.Theme.AccentGradient)}
                end})

                Items["Plus"] = Instances:Create("TextButton", {
                    Parent = Items["RealSlider"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(240, 240, 240),
                    TextTransparency = 0.30000001192092896,
                    Text = "+",
                    BorderColor3 = FromRGB(0, 0, 0),
                    AutoButtonColor = false,
                    AnchorPoint = Vector2New(0, 0.5),
                    Size = UDim2New(0, 20, 0, 20),
                    BackgroundTransparency = 1,
                    Position = UDim2New(1, 0, 0.5, -3),
                    BorderSizePixel = 0,
                    ZIndex = 2,
                    TextSize = Library.TextSize.Normal,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Plus"]:AddToTheme({TextColor3 = "Text"})

                Items["Minus"] = Instances:Create("TextButton", {
                    Parent = Items["RealSlider"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(240, 240, 240),
                    TextTransparency = 0.30000001192092896,
                    Text = "-",
                    BorderColor3 = FromRGB(0, 0, 0),
                    AutoButtonColor = false,
                    AnchorPoint = Vector2New(1, 0.5),
                    Size = UDim2New(0, 20, 0, 20),
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, -2, 0.5, -2),
                    BorderSizePixel = 0,
                    ZIndex = 2,
                    TextSize = Library.TextSize.Normal,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Minus"]:AddToTheme({TextColor3 = "Text"})

                Items["Value"] = Instances:Create("TextLabel", {
                    Parent = Items["Slider"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(240, 240, 240),
                    TextTransparency = 0.30000001192092896,
                    Text = "50%",
                    AutomaticSize = Enum.AutomaticSize.X,
                    Size = UDim2New(0, 0, 0, 15),
                    AnchorPoint = Vector2New(1, 0),
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    Position = UDim2New(1, 0, 0, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    ZIndex = 2,
                    TextSize = Library.TextSize.Normal,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Value"]:AddToTheme({TextColor3 = "Text"})

                Items["RealSlider"]:OnHover(function()
                    Items["Icon"]:Tween(TweenInfo.new(0.15, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Size = UDim2New(0, 18, 0, 14)})
                end)

                Items["RealSlider"]:OnHoverLeave(function()
                    Items["Icon"]:Tween(TweenInfo.new(0.15, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Size = UDim2New(0, 16, 0, 12)})
                end)
            end

            --Slider.Section.Items["Fade"].Instance.Size = UDim2New(1, 0, 0, Slider.Section.Items["Content"].Instance.AbsoluteSize.X - 180)

            --Items["Value"].Instance.TextTransparency = 1
            Items["RealSlider"].Instance.Position = UDim2New(0, 80, 1, -3)
            Items["Text"].Instance.Position = UDim2New(0, 80, 0, 0)

            function Slider:Get()
                return Slider.Value 
            end

            function Slider:SetVisibility(Bool)
                Items["Slider"].Instance.Visible = Bool
            end

            function Slider:RefreshPosition(Bool)
                if Bool then 
                    Items["RealSlider"]:Tween(TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Position = UDim2New(0, 20, 1, -3)})
                    Items["Text"]:Tween(TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Position = UDim2New(0, 0, 0, 0)})
                -- Items["Value"].Instance.TextTransparency = 0.3
                else
                    Items["RealSlider"].Instance.Position = UDim2New(0, 80, 1, -3)
                    Items["Text"].Instance.Position = UDim2New(0, 80, 0, 0)
                -- Items["Value"].Instance.TextTransparency = 1
                end
            end

            function Slider:Set(Value)
                Slider.Value = Library:Round(MathClamp(Value, Slider.Min, Slider.Max), Slider.Decimals)
                Library.Flags[Slider.Flag] = Slider.Value

                Items["Accent"]:Tween(TweenInfo.new(Library.Tween.Time, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Size = UDim2New((Slider.Value - Slider.Min) / (Slider.Max - Slider.Min), 0, 1, 0)})
                Items["Value"].Instance.Text = StringFormat("%s%s", Slider.Value, Slider.Suffix)

                if Slider.Value >= Slider.Max then 
                    Items["Icon"].Instance.Position = UDim2New(1, -5, 0.5, 0)
                else
                    Items["Icon"].Instance.Position = UDim2New(1, 5, 0.5, 0)
                end

                if Slider.Callback then 
                    Library:SafeCall(Slider.Callback, Slider.Value)
                end
            end

            Library:TapConnect(Items["Plus"], function()
                Slider:Set(Slider.Value + Slider.Decimals)
            end)

            Library:TapConnect(Items["Minus"], function()
                Slider:Set(Slider.Value - Slider.Decimals)
            end)

            local InputChanged 
            
            Items["RealSlider"]:Connect("InputBegan", function(Input)
                if Input.UserInputType ~= Enum.UserInputType.MouseButton1 and Input.UserInputType ~= Enum.UserInputType.Touch then
                    return
                end

                local IsTouch = Input.UserInputType == Enum.UserInputType.Touch
                local StartPosition = Input.Position
                local Armed = not IsTouch
                local Moved = false

                local function Apply(Position)
                    local SizeX = (Position.X - Items["RealSlider"].Instance.AbsolutePosition.X) / Items["RealSlider"].Instance.AbsoluteSize.X
                    local Value = ((Slider.Max - Slider.Min) * SizeX) + Slider.Min

                    Slider:Set(Value)
                end

                if Armed then
                    Slider.Sliding = true
                    Apply(Input.Position)
                end

                if InputChanged then
                    return
                end

                InputChanged = Input.Changed:Connect(function()
                    if Input.UserInputState == Enum.UserInputState.Change then
                        if not Armed then
                            local Delta = Input.Position - StartPosition

                            if MathAbs(Delta.X) > 6 or MathAbs(Delta.Y) > 6 then
                                Moved = true
                            end

                            if MathAbs(Delta.X) > 6 and MathAbs(Delta.X) > MathAbs(Delta.Y) then
                                Armed = true
                                Slider.Sliding = true
                                Apply(Input.Position)
                            end
                        end
                    elseif Input.UserInputState == Enum.UserInputState.End then
                        if not Armed and not Moved then
                            Apply(Input.Position)
                        end

                        Slider.Sliding = false

                        if InputChanged then
                            InputChanged:Disconnect()
                            InputChanged = nil
                        end
                    end
                end)
            end)

            Library:Connect(UserInputService.InputChanged, function(Input)
                if Input.UserInputType == Enum.UserInputType.MouseMovement or Input.UserInputType == Enum.UserInputType.Touch then
                    if Slider.Sliding then
                        local SizeX = (Input.Position.X - Items["RealSlider"].Instance.AbsolutePosition.X) / Items["RealSlider"].Instance.AbsoluteSize.X
                        local Value = ((Slider.Max - Slider.Min) * SizeX) + Slider.Min

                        Slider:Set(Value)
                    end
                end
            end)

            if Slider.Default then
                Slider:Set(Slider.Default)
            end

            Library.SetFlags[Slider.Flag] = function(Value)
                Slider:Set(Value)
            end

            Library:AddTooltip(Items["RealSlider"], Data.Tooltip)

            Slider.Section.Elements[#Slider.Section.Elements+1] = Slider
            return Slider 
        end

        Library.Sections.Dropdown = function(self, Data)
            Data = Data or { }

            local Dropdown = {
                Window = self.Window,
                Page = self.Page,
                Section = self,

                Name = Data.Name or Data.name or "Dropdown",
                Flag = Data.Flag or Data.flag or Library:NextFlag(),
                Items = Data.Items or Data.items or { "One", "Two", "Three" },
                Default = Data.Default or Data.default or nil,
                Callback = Data.Callback or Data.callback or function() end,
                Size = Data.Size or Data.size or 125,
                OptionHolderSize = Data.OptionHolderSize or Data.optionholder or 125,
                Multi = Data.Multi or Data.multi or false,

                Value = { },
                Options = { },
                OptionsWithIndexes = { },
                IsOpen = false
            }

            local Items = { } do 
                Items["Dropdown"] = Instances:Create("Frame", {
                    Parent = Dropdown.Section.Items["Content"].Instance,
                    Name = "\0",
                    BackgroundTransparency = 1,
                    Size = UDim2New(1, 0, 0, 25),
                    BorderColor3 = FromRGB(0, 0, 0),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })
                
                Items["Text"] = Instances:Create("TextLabel", {
                    Parent = Items["Dropdown"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(240, 240, 240),
                    TextTransparency = 0.30000001192092896,
                    Text = Dropdown.Name,
                    AutomaticSize = Enum.AutomaticSize.X,
                    Size = UDim2New(0, 0, 0, 15),
                    AnchorPoint = Vector2New(0, 0.5),
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 0, 0.5, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    ZIndex = 2,
                    TextSize = Library.TextSize.Normal,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Text"]:AddToTheme({TextColor3 = "Text"})
                
                Items["RealDropdown"] = Instances:Create("TextButton", {
                    Parent = Items["Dropdown"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(0, 0, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = "",
                    Size = UDim2New(0, Dropdown.Size or 125, 0, 25),
                    AutoButtonColor = false,
                    AnchorPoint = Vector2New(1, 0),
                    Position = UDim2New(1, 0, 0, 0),
                    BorderSizePixel = 0,
                    ZIndex = 2,
                    TextSize = Library.TextSize.Normal,
                    BackgroundColor3 = FromRGB(27, 26, 29)
                })  Items["RealDropdown"]:AddToTheme({BackgroundColor3 = "Element"})

                Instances:Create("UIStroke", {
                    Parent = Items["RealDropdown"].Instance,
                    Name = "\0",
                    Thickness = 1,
                    Transparency = 0.15,
                    Color = Library.Theme.Outline,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                }):AddToTheme({Color = "Outline"})
                
                Instances:Create("UICorner", {
                    Parent = Items["RealDropdown"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 10)
                })
                
                Items["Value"] = Instances:Create("TextLabel", {
                    Parent = Items["RealDropdown"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(240, 240, 240),
                    TextTransparency = 0.30000001192092896,
                    Text = "-",
                    Size = UDim2New(1, -40, 0, 15),
                    AnchorPoint = Vector2New(0, 0.5),
                    BorderSizePixel = 0,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 10, 0.5, -1),
                    TextXAlignment = Enum.TextXAlignment.Left,
                    BorderColor3 = FromRGB(0, 0, 0),
                    ZIndex = 2,
                    TextSize = Library.TextSize.Normal,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Value"]:AddToTheme({TextColor3 = "Text"})
                
                Items["Liner"] = Instances:Create("Frame", {
                    Parent = Items["RealDropdown"].Instance,
                    Name = "\0",
                    BorderColor3 = FromRGB(0, 0, 0),
                    AnchorPoint = Vector2New(1, 0),
                    Position = UDim2New(1, -25, 0, 0),
                    Size = UDim2New(0, 2, 1, 0),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(34, 32, 36)
                })  Items["Liner"]:AddToTheme({BackgroundColor3 = "Outline"})
                
                Items["ArrowIcon"] = Instances:Create("ImageLabel", {
                    Parent = Items["RealDropdown"].Instance,
                    Name = "\0",
                    ImageColor3 = FromRGB(141, 141, 150),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(0, 16, 0, 8),
                    AnchorPoint = Vector2New(1, 0.5),
                    Image = "rbxassetid://123317177279443",
                    BackgroundTransparency = 1,
                    Position = UDim2New(1, -5, 0.5, 0),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })

                Items["Gradient"] = Instances:Create("UIGradient", {
                    Parent = Items["ArrowIcon"].Instance,
                    Name = "\0",
                    Enabled = false,
                    Color = RGBSequence{RGBSequenceKeypoint(0, FromRGB(131, 131, 131)), RGBSequenceKeypoint(1, FromRGB(255, 255, 255))}
                })  Items["Gradient"]:AddToTheme({Color = function()
                    return RGBSequence{RGBSequenceKeypoint(0, Library.Theme.Accent), RGBSequenceKeypoint(1, Library.Theme.AccentGradient)}
                end})

                Items["OptionHolder"] = Instances:Create("TextButton", {
                    Parent = Library.UnusedHolder.Instance,
                    Text = "",
                    AutoButtonColor = false,
                    Name = "\0",
                    Visible = false,
                    Position = UDim2New(0, 897, 0, 101),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(0, 159, 0, 87),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(27, 25, 29)
                })  Items["OptionHolder"]:AddToTheme({BackgroundColor3 = "Background"})
                
                Instances:Create("UIStroke", {
                    Parent = Items["OptionHolder"].Instance,
                    Name = "\0",
                    Color = FromRGB(35, 33, 38),
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                }):AddToTheme({Color = "Outline"})
                
                Instances:Create("UICorner", {
                    Parent = Items["OptionHolder"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 5)
                })
                
                Items["Search"] = Instances:Create("TextBox", {
                    Parent = Items["OptionHolder"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    Text = "",
                    PlaceholderText = "Search..",
                    PlaceholderColor3 = FromRGB(185, 185, 185),
                    TextColor3 = FromRGB(240, 240, 240),
                    TextSize = Library.TextSize.Normal,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    ClearTextOnFocus = false,
                    ClipsDescendants = true,
                    Position = UDim2New(0, 8, 0, 8),
                    Size = UDim2New(1, -16, 0, 26),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(27, 26, 29)
                })  Items["Search"]:AddToTheme({TextColor3 = "Text", BackgroundColor3 = "Element"})

                Instances:Create("UICorner", {
                    Parent = Items["Search"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 6)
                })

                Instances:Create("UIPadding", {
                    Parent = Items["Search"].Instance,
                    Name = "\0",
                    PaddingLeft = UDimNew(0, 8),
                    PaddingRight = UDimNew(0, 8)
                })

                Items["Holder"] = Instances:Create("ScrollingFrame", {
                    Parent = Items["OptionHolder"].Instance,
                    Name = "\0",
                    Active = true,
                    AutomaticCanvasSize = Enum.AutomaticSize.Y,
                    ScrollBarThickness = IsMobile and 5 or 3,
                    Size = UDim2New(1, -16, 1, -50),
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 8, 0, 42),
                    BackgroundColor3 = FromRGB(255, 255, 255),
                    BorderColor3 = FromRGB(0, 0, 0),
                    BorderSizePixel = 0,
                    CanvasSize = UDim2New(0, 0, 0, 0)
                })  Items["Holder"]:AddToTheme({ScrollBarImageColor3 = "Accent"})
                
                Instances:Create("UIListLayout", {
                    Parent = Items["Holder"].Instance,
                    Name = "\0",
                    Padding = UDimNew(0, 4),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })                
            end

            --ropdown.Section.Items["Fade"].Instance.Size = UDim2New(1, 0, 0, Dropdown.Section.Items["Content"].Instance.AbsoluteSize.X - 180)

            function Dropdown:Get()
                return Dropdown.Value
            end

            function Dropdown:SetVisibility(Bool)
                Items["Dropdown"].Instance.Visible = Bool
            end

            function Dropdown:RefreshPosition(Bool)
                Items["Text"].Instance.Position = UDim2New(0, 0, 0.5, 0)
                Items["RealDropdown"].Instance.Position = UDim2New(1, 0, 0, 0)
            end

            Items["RealDropdown"]:OnHover(function()
                if Dropdown.IsOpen then
                    return 
                end

                Items["ArrowIcon"]:Tween(nil, {ImageColor3 = FromRGB(255, 255, 255)})
                Items["Gradient"].Instance.Enabled = true
            end)

            Items["RealDropdown"]:OnHoverLeave(function()
                if Dropdown.IsOpen then
                    return 
                end

                Items["ArrowIcon"]:Tween(nil, {ImageColor3 = FromRGB(141, 141, 150)})
                Items["Gradient"].Instance.Enabled = false
            end)

            local RenderStepped 

            function Dropdown:SetOpen(Bool)
                if Debounce then 
                    return
                end

                Dropdown.IsOpen = Bool

                Debounce = true 

                if Dropdown.IsOpen then 
                    Items["OptionHolder"].Instance.Visible = true
                    Items["OptionHolder"].Instance.Parent = Library.Holder.Instance

                    Items["ArrowIcon"]:Tween(nil, {Rotation = 180, ImageColor3 = FromRGB(255, 255, 255)})
                    Items["Gradient"].Instance.Enabled = true
                    
                    RenderStepped = RunService.RenderStepped:Connect(function()
                        local S = Library:SyncPopupScale(Items["OptionHolder"].Instance)
                        Items["OptionHolder"].Instance.Position = UDim2New(0, Items["RealDropdown"].Instance.AbsolutePosition.X, 0, Items["RealDropdown"].Instance.AbsolutePosition.Y + Items["RealDropdown"].Instance.AbsoluteSize.Y + 5 * S)
                        Items["OptionHolder"].Instance.Size = UDim2New(0, Items["RealDropdown"].Instance.AbsoluteSize.X / S, 0, Dropdown.OptionHolderSize + 34)
                    end)

                    for Index, Value in Library.OpenFrames do 
                        if Value ~= Dropdown and not Dropdown.Section.IsSettings then 
                            Value:SetOpen(false)
                        end
                    end

                    Library.OpenFrames[Dropdown] = Dropdown 
                else
                    Items["Search"].Instance:ReleaseFocus()
                    Items["Search"].Instance.Text = ""

                    if Library.OpenFrames[Dropdown] then 
                        Library.OpenFrames[Dropdown] = nil
                    end

                    if RenderStepped then 
                        RenderStepped:Disconnect()
                        RenderStepped = nil
                    end

                    Items["ArrowIcon"]:Tween(nil, {Rotation = 0, ImageColor3 = FromRGB(141, 141, 150)})
                    Items["Gradient"].Instance.Enabled = false
                end

                local Descendants = Items["OptionHolder"].Instance:GetDescendants()
                TableInsert(Descendants, Items["OptionHolder"].Instance)

                local NewTween

                for Index, Value in Descendants do 
                    local TransparencyProperty = Tween:GetProperty(Value)

                    if not TransparencyProperty then
                        continue 
                    end

                    if not Value.ClassName:find("UI") then 
                        Value.ZIndex = (Dropdown.IsOpen and Dropdown.Section.IsSettings and 8) or (Dropdown.IsOpen and 3) or 1
                    end

                    if type(TransparencyProperty) == "table" then 
                        for _, Property in TransparencyProperty do 
                            NewTween = Tween:FadeItem(Value, Property, Bool, Library.FadeSpeed)
                        end
                    else
                        NewTween = Tween:FadeItem(Value, TransparencyProperty, Bool, Library.FadeSpeed)
                    end
                end
                
                local CompletedSignal = NewTween and NewTween.Tween.Completed

                local function WhenFadeDone(FadeCallback)
                    if CompletedSignal then
                        CompletedSignal:Connect(FadeCallback)
                    else
                        task.delay(Library.FadeSpeed or 0.2, FadeCallback)
                    end
                end

                WhenFadeDone(function()
                    Debounce = false 
                    Items["OptionHolder"].Instance.Visible = Dropdown.IsOpen
                    task.wait(0.2)
                    Items["OptionHolder"].Instance.Parent = not Dropdown.IsOpen and Library.UnusedHolder.Instance or Library.Holder.Instance
                end)
            end

            function Dropdown:Set(Option)
                if Dropdown.Multi then
    if type(Option) ~= "table" then return end
    Option = table.clone(Option)
    Dropdown.Value = Option
    Library.Flags[Dropdown.Flag] = Option
    for _, Data in Dropdown.Options do
        Data.Selected = false
        Data:Toggle("Inactive")
    end
    for _, Value in Option do
        local OptionData = Dropdown.Options[Value]
        if OptionData then
            OptionData.Selected = true
            OptionData:Toggle("Active")
        end
    end
    Items["Value"].Instance.Text = #Option > 0 and TableConcat(Option, ", ") or "..."
                else
                    if not Dropdown.Options[Option] then
                        return
                    end

                    local OptionData = Dropdown.Options[Option]

                    Dropdown.Value = Option
                    Library.Flags[Dropdown.Flag] = Option

                    for Index, Value in Dropdown.Options do
                        if Value ~= OptionData then
                            Value.Selected = false 
                            Value:Toggle("Inactive")
                        else
                            Value.Selected = true 
                            Value:Toggle("Active")
                        end
                    end

                    Items["Value"].Instance.Text = Option
                end

                if Dropdown.Callback then   
                    Library:SafeCall(Dropdown.Callback, Dropdown.Value)
                end
            end

            local function matches(Name)
                local Query = string.lower(Items["Search"].Instance.Text)
                return Query == "" or string.find(string.lower(tostring(Name)), Query, 1, true) ~= nil
            end

            Library:Connect(Items["Search"].Instance:GetPropertyChangedSignal("Text"), function()
                for Name, Data in Dropdown.Options do
                    Data.Button.Instance.Visible = matches(Name)
                end
                Items["Holder"].Instance.CanvasPosition = Vector2New(0, 0)
            end)

            function Dropdown:Add(Option)
                local OptionButton = Instances:Create("TextButton", {
                    Parent = Items["Holder"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(0, 0, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    BackgroundTransparency = 1,
                    Size = UDim2New(1, 0, 0, 20),
                    BorderSizePixel = 0,
                    TextSize = Library.TextSize.Normal,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })
                
                local OptionAccent = Instances:Create("Frame", {
                    Parent = OptionButton.Instance,
                    Name = "\0",
                    BorderColor3 = FromRGB(0, 0, 0),
                    AnchorPoint = Vector2New(0, 0.5),
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 0, 0.5, 0),
                    Size = UDim2New(0, 6, 0, 6),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  --OptionAccent:AddToTheme({BackgroundColor3 = "Accent"})

                Instances:Create("UIGradient", {
                    Parent = OptionAccent.Instance,
                    Name = "\0",
                    Enabled = true,
                    Rotation = -115,
                    Color = RGBSequence{RGBSequenceKeypoint(0, FromRGB(255, 255, 255)), RGBSequenceKeypoint(1, FromRGB(143, 143, 143))}
                }):AddToTheme({Color = function()
                    return RGBSequence{RGBSequenceKeypoint(0, Library.Theme.Accent), RGBSequenceKeypoint(1, Library.Theme.AccentGradient)}
                end})
                
                Instances:Create("UICorner", {
                    Parent = OptionAccent.Instance,
                    Name = "\0"
                })
                
                local OptionText = Instances:Create("TextLabel", {
                    Parent = OptionAccent.Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(255, 255, 255),
                    TextTransparency = 0.30000001192092896,
                    Text = Option,
                    Size = UDim2New(0, 0, 0, 15),
                    AnchorPoint = Vector2New(0, 0.5),
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 30, 0.5, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.X,
                    TextSize = Library.TextSize.Normal,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  OptionText:AddToTheme({TextColor3 = "Text"})
                
                local OptionData = {
                    Button = OptionButton,
                    Name = Option,
                    OptionText = OptionText,
                    OptionAccent = OptionAccent,
                    Selected = false
                }
                
                function OptionData:Toggle(Value)
                    if Value == "Active" then
                        OptionText:Tween(nil, {TextTransparency = 0, Position = UDim2New(0, 15, 0.5, 0)})
                        OptionAccent:Tween(nil, {BackgroundTransparency = 0})
                    else
                        OptionText:Tween(nil, {TextTransparency = 0.3, Position = UDim2New(0, 0, 0.5, 0)})
                        OptionAccent:Tween(nil, {BackgroundTransparency = 1})
                    end
                end

                function OptionData:RefreshPosition()
                    OptionAccent.Instance.Position = UDim2New(0, 0, 0.5, 0)
                    OptionText.Instance.Position = UDim2New(0, OptionData.Selected and 15 or 0, 0.5, 0)
                end

                function OptionData:Set()
                    OptionData.Selected = not OptionData.Selected

                    if Dropdown.Multi then 
                        local Index = TableFind(Dropdown.Value, OptionData.Name)

                        if Index then 
                            TableRemove(Dropdown.Value, Index)
                        else
                            TableInsert(Dropdown.Value, OptionData.Name)
                        end

                        OptionData:Toggle(Index and "Inactive" or "Active")

                        Library.Flags[Dropdown.Flag] = Dropdown.Value

                        local TextFormat = #Dropdown.Value > 0 and TableConcat(Dropdown.Value, ", ") or "..."
                        Items["Value"].Instance.Text = TextFormat
                    else
                        if OptionData.Selected then 
                            Dropdown.Value = OptionData.Name
                            Library.Flags[Dropdown.Flag] = OptionData.Name

                            OptionData.Selected = true
                            OptionData:Toggle("Active")

                            for Index, Value in Dropdown.Options do 
                                if Value ~= OptionData then
                                    Value.Selected = false 
                                    Value:Toggle("Inactive")
                                end
                            end

                            Items["Value"].Instance.Text = OptionData.Name
                        else
                            Dropdown.Value = nil
                            Library.Flags[Dropdown.Flag] = nil

                            OptionData.Selected = false
                            OptionData:Toggle("Inactive")

                            Items["Value"].Instance.Text = "..."
                        end
                    end

                    if Dropdown.Callback then
                        Library:SafeCall(Dropdown.Callback, Dropdown.Value)
                    end
                end

                Library:TapConnect(OptionData.Button, function()
                    OptionData:Set()
                end)

                Dropdown.Options[OptionData.Name] = OptionData
                Dropdown.OptionsWithIndexes[#Dropdown.OptionsWithIndexes+1] = OptionData
                OptionData:RefreshPosition()
                OptionButton.Instance.Visible = matches(Option)

                if Dropdown.IsOpen then
                    local Z = Dropdown.Section.IsSettings and 8 or 3
                    OptionButton.Instance.ZIndex = Z
                    for _, Child in OptionButton.Instance:GetDescendants() do
                        if Child:IsA("GuiObject") then Child.ZIndex = Z end
                    end
                end

                return OptionData
            end

            function Dropdown:Remove(Option)
                if Dropdown.Options[Option] then
                    Dropdown.Options[Option].Button:Clean()
                    Dropdown.Options[Option] = nil
                end
            end

            function Dropdown:Refresh(List, DefaultVal)
    for Name in pairs(Dropdown.Options) do
        Dropdown.Options[Name].Button:Clean()
    end
    Dropdown.Options = {}
    Dropdown.OptionsWithIndexes = {}
    for _, Value in ipairs(List) do Dropdown:Add(Value) end

    if Dropdown.Multi then
        Dropdown.Value = {}
        Library.Flags[Dropdown.Flag] = Dropdown.Value
        Items["Value"].Instance.Text = "..."
        if type(DefaultVal) == "table" and #DefaultVal > 0 then
            Dropdown:Set(table.clone(DefaultVal))
        end
    elseif DefaultVal then
        Dropdown:Set(DefaultVal)
    else
        Dropdown.Value = nil
        Library.Flags[Dropdown.Flag] = nil
        Items["Value"].Instance.Text = "..."
    end
end

            Library:TapConnect(Items["RealDropdown"], function()
                Dropdown:SetOpen(not Dropdown.IsOpen)
            end)

            Library:Connect(UserInputService.InputBegan, function(Input)
                if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                    if Dropdown.IsOpen then
                        if Library:IsMouseOverFrame(Items["OptionHolder"]) then
                            return
                        end

                        Dropdown:SetOpen(false)
                    end
                end
            end)

            Items["RealDropdown"]:Connect("Changed", function(Property)
                if Property == "AbsolutePosition" and Dropdown.IsOpen then
                    Dropdown.IsOpen = not Library:IsClipped(Items["OptionHolder"].Instance, Dropdown.Section.Items["Section"].Instance.Parent)
                    Items["OptionHolder"].Instance.Visible = Dropdown.IsOpen
                end
            end)

            for Index, Value in Dropdown.Items do 
                Dropdown:Add(Value)
            end

            if Dropdown.Default then 
                Dropdown:Set(Dropdown.Default)
            end

            Library.SetFlags[Dropdown.Flag] = function(Value)
                Dropdown:Set(Value)
            end

            Library:AddTooltip(Items["RealDropdown"], Data.Tooltip)

            Dropdown.Section.Elements[#Dropdown.Section.Elements+1] = Dropdown
            return Dropdown
        end

        Library.Sections.Label = function(self, Name)
            local Label = {
                Window = self.Window,
                Page = self.Page,
                Section = self,

                Name = Name or "Label"
            }

            local Items = { } do 
                Items["Label"] = Instances:Create("Frame", {
                    Parent = Label.Section.Items["Content"].Instance,
                    Name = "\0",
                    BackgroundTransparency = 1,
                    Size = UDim2New(1, 0, 0, 20),
                    BorderColor3 = FromRGB(0, 0, 0),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.Y,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })
                
                Items["Text"] = Instances:Create("TextLabel", {
                    Parent = Items["Label"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(240, 240, 240),
                    TextTransparency = 0.30000001192092896,
                    Text = Label.Name,
                    AutomaticSize = Enum.AutomaticSize.X,
                    Size = UDim2New(0, 0, 0, 15),
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 30, 0, 5),
                    BorderColor3 = FromRGB(0, 0, 0),
                    ZIndex = 2,
                    TextSize = Library.TextSize.Normal,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Text"]:AddToTheme({TextColor3 = "Text"})          
            end

            --Label.Section.Items["Fade"].Instance.Size = UDim2New(1, 0, 0, Label.Section.Items["Content"].Instance.AbsoluteSize.X - 180)

            function Label:SetText(Text)
                Text = tostring(Text)
                Items["Text"].Instance.Text = Text
            end

            function Label:SetVisibility(Bool)
                Items["Label"].Instance.Visible = Bool
            end

            function Label:RefreshPosition(Bool)
                if Bool then 
                    Items["Text"]:Tween(TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Position = UDim2New(0, 0, 0, 5)})

                    if Items["SubElements"] then
                        Items["SubElements"]:Tween(TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Position = UDim2New(0, 0, 0, 30)})
                        Tween:Create(Items["Label"].Instance:FindFirstChild("nig"), TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Position = UDim2New(1, -16, 1, -6)}, true)
                    end
                else 
                    Items["Text"].Instance.Position = UDim2New(0, 30, 0, 5)

                    if Items["SubElements"] then
                        Items["SubElements"]:Tween(TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Position = UDim2New(0, 30, 0, 30)})
                        Tween:Create(Items["Label"].Instance:FindFirstChild("nig"), TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Position = UDim2New(1, 30, 1, -6)}, true)
                    end
                end
            end

            function Label:Colorpicker(Data)
                Data = Data or { }

                local Colorpicker = {
                    Window = Label.Window,
                    Page = Label.Page,
                    Section = Label.Section,

                    Flag = Data.Flag or Data.flag or Library:NextFlag(),
                    Default = Data.Default or Data.default or Color3.fromRGB(255, 255, 255),
                    Callback = Data.Callback or Data.callback or function() end,
                    Alpha = Data.Alpha or Data.alpha or false
                }

                if not Items["SubElements"] then
                    Items["SubElements"] = Instances:Create("Frame", {
                        Parent = Items["Label"].Instance,
                        Name = "\0",
                        Size = UDim2New(1, 0, 0, 30),
                        Position = UDim2New(0, 0, 0, 30),
                        BorderColor3 = FromRGB(0, 0, 0),
                        ZIndex = 2,
                        BorderSizePixel = 0,
                        BackgroundColor3 = FromRGB(27, 26, 29)
                    })  Items["SubElements"]:AddToTheme({BackgroundColor3 = "Element"})
                    
                    Instances:Create("UICorner", {
                        Parent = Items["SubElements"].Instance,
                        Name = "\0",
                        CornerRadius = UDimNew(0, 5)
                    })
                    
                    Instances:Create("UIListLayout", {
                        Parent = Items["SubElements"].Instance,
                        Name = "\0",
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        FillDirection = Enum.FillDirection.Horizontal,
                        Padding = UDimNew(0, 5),
                        SortOrder = Enum.SortOrder.LayoutOrder
                    })

                    Instances:Create("UIPadding", {
                        Parent = Items["SubElements"].Instance,
                        Name = "\0",
                        PaddingLeft = UDimNew(0, 6)
                    })                
                end

                --Label.Section.Items["Fade"].Instance.Size = UDim2New(1, 0, 0, Label.Section.Items["Content"].Instance.AbsoluteSize.X - 180)

                local NewColorpicker, ColorpickerItems = Library:CreateColorpicker({
                    Parent = Items["SubElements"],
                    Page = Colorpicker.Page,
                    Section = Colorpicker.Section,
                    Flag = Colorpicker.Flag,
                    Default = Colorpicker.Default,
                    Callback = Colorpicker.Callback,
                    Parent2 = Items["Label"],
                    Alpha = Colorpicker.Alpha
                })

                return NewColorpicker
            end

            Label.Section.Elements[#Label.Section.Elements+1] = Label
            return Label
        end

        Library.Sections.Divider = function(self)
            local Divider = {
                Window = self.Window,
                Page = self.Page,
                Section = self,
                Name = "Divider"
            }

            local Items = { } do
                Items["Divider"] = Instances:Create("Frame", {
                    Parent = Divider.Section.Items["Content"].Instance,
                    Name = "\0",
                    BackgroundTransparency = 1,
                    Size = UDim2New(1, 0, 0, 12),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })

                Items["Line"] = Instances:Create("Frame", {
                    Parent = Items["Divider"].Instance,
                    Name = "\0",
                    BackgroundTransparency = 0.7,
                    AnchorPoint = Vector2New(0, 0.5),
                    Position = UDim2New(0, 0, 0.5, 0),
                    Size = UDim2New(1, 0, 0, 1),
                    BorderSizePixel = 0,
                    ZIndex = 2,
                    BackgroundColor3 = FromRGB(42, 44, 52)
                })  Items["Line"]:AddToTheme({BackgroundColor3 = "Outline"})
            end

            function Divider:SetVisibility(Bool)
                Items["Divider"].Instance.Visible = Bool
            end

            function Divider:RefreshPosition(Bool)
            end

            Divider.Items = Items
            Divider.Section.Elements[#Divider.Section.Elements+1] = Divider
            return Divider
        end

        -- Card: a framed block inside a section. Every section element (Button, Toggle, Slider, Dropdown, Label...)
        -- can be created on the card itself: Card:Slider({...})
        Library.Sections.Card = function(self, Data)
            Data = Data or { }

            local Card = {
                Window = self.Window,
                Page = self.Page,
                Section = self,

                Name = Data.Name or Data.name or "Card",
                Items = { },
                Elements = { },
                Lines = { },
                IsSettings = false
            }

            local Items = Card.Items

            local function Text(Parent, Value, Font, Order)
                local Label = Instances:Create("TextLabel", {
                    Parent = Parent,
                    Name = "\0",
                    FontFace = Font,
                    Text = Value,
                    TextColor3 = FromRGB(240, 240, 240),
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextWrapped = true,
                    Size = UDim2New(1, 0, 0, 14),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    LayoutOrder = Order,
                    ZIndex = 2,
                    TextSize = Library.TextSize.Normal
                })  Label:AddToTheme({TextColor3 = "Text"})
                return Label
            end

            local function List(Parent, Padding)
                Instances:Create("UIListLayout", {
                    Parent = Parent,
                    Name = "\0",
                    Padding = UDimNew(0, Padding),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })
            end

            local function Box(Parent, Order)
                return Instances:Create("Frame", {
                    Parent = Parent,
                    Name = "\0",
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Size = UDim2New(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    LayoutOrder = Order
                })
            end

            Items["Card"] = Instances:Create("Frame", {
                Parent = self.Items["Content"].Instance,
                Name = "\0",
                BorderSizePixel = 0,
                Size = UDim2New(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                LayoutOrder = Data.Order or 0,
                ZIndex = 2,
                BackgroundColor3 = FromRGB(27, 26, 29)
            })  Items["Card"]:AddToTheme({BackgroundColor3 = "Element"})

            Instances:Create("UICorner", { Parent = Items["Card"].Instance, Name = "\0", CornerRadius = UDimNew(0, 10) })

            Items["Stroke"] = Instances:Create("UIStroke", {
                Parent = Items["Card"].Instance,
                Name = "\0",
                Thickness = 1,
                Color = Library.Theme.Outline,
                ApplyStrokeMode = Enum.ApplyStrokeMode.Border
            })  Items["Stroke"]:AddToTheme({Color = "Outline"})

            Instances:Create("UIPadding", {
                Parent = Items["Card"].Instance,
                Name = "\0",
                PaddingTop = UDimNew(0, 10),
                PaddingBottom = UDimNew(0, 10),
                PaddingLeft = UDimNew(0, 10),
                PaddingRight = UDimNew(0, 10)
            })
            List(Items["Card"].Instance, 8)

            Items["Header"] = Box(Items["Card"].Instance, 1)

            Items["Image"] = Instances:Create("ImageLabel", {
                Parent = Items["Header"].Instance,
                Name = "\0",
                BackgroundTransparency = 1,
                Size = UDim2New(0, 52, 0, 52),
                ScaleType = Enum.ScaleType.Fit,
                Visible = false,
                ZIndex = 2
            })

            Items["Info"] = Box(Items["Header"].Instance, 2)
            List(Items["Info"].Instance, 3)
            Items["Title"] = Text(Items["Info"].Instance, Card.Name, Library.FontBold or Library.Font, 0)

            Items["Content"] = Box(Items["Card"].Instance, 2)
            List(Items["Content"].Instance, 8)

            function Card:SetTitle(Value)
                Items["Title"].Instance.Text = tostring(Value)
            end

            -- line Index below the title, created on first use
            function Card:SetLine(Index, Value, Color)
                local Line = Card.Lines[Index]
                if not Line then
                    Line = Text(Items["Info"].Instance, "", Library.FontRegular or Library.Font, Index)
                    Card.Lines[Index] = Line
                end
                Line.Instance.Text = tostring(Value)
                if Color and Line.Color ~= Color then
                    Line.Color = Color
                    Line:ChangeItemTheme({TextColor3 = function() return Color end})
                end
            end

            -- accent of the border and the title
            function Card:SetColor(Color)
                if Card.Color == Color then return end
                Card.Color = Color
                Items["Stroke"]:ChangeItemTheme({Color = function() return Color end})
                Items["Title"]:ChangeItemTheme({TextColor3 = function() return Color end})
            end

            function Card:SetImage(Id)
                Id = tostring(Id or "")
                if tonumber(Id) then Id = "rbxassetid://" .. Id end
                local Shown = Id ~= ""
                Items["Image"].Instance.Image = Id
                Items["Image"].Instance.Visible = Shown
                Items["Info"].Instance.Position = UDim2New(0, Shown and 62 or 0, 0, 0)
                Items["Info"].Instance.Size = UDim2New(1, Shown and -62 or 0, 0, 0)
            end

            function Card:SetOrder(Order)
                Items["Card"].Instance.LayoutOrder = Order
            end

            -- several buttons side by side: { {Name = "...", Callback = function() end}, ... }
            function Card:Buttons(List_)
                local Row = Instances:Create("Frame", {
                    Parent = Items["Content"].Instance,
                    Name = "\0",
                    BackgroundTransparency = 1,
                    Size = UDim2New(1, 0, 0, Touch(40, 30))
                })
                for Index, Info in List_ do
                    local Button = Instances:Create("TextButton", {
                        Parent = Row.Instance,
                        Name = "\0",
                        FontFace = Library.Font,
                        Text = Info.Name or "Button",
                        TextColor3 = FromRGB(240, 240, 240),
                        TextSize = Library.TextSize.Normal,
                        AutoButtonColor = true,
                        BorderSizePixel = 0,
                        Position = UDim2New((Index - 1) / #List_, Index == 1 and 0 or 3, 0, 0),
                        Size = UDim2New(1 / #List_, #List_ > 1 and -3 or 0, 1, 0),
                        ZIndex = 2,
                        BackgroundColor3 = Library.Theme.Accent
                    })  Button:AddToTheme({BackgroundColor3 = Index == 1 and "Accent" or "Section Background", TextColor3 = "Text"})
                    Instances:Create("UICorner", { Parent = Button.Instance, Name = "\0", CornerRadius = UDimNew(0, 8) })
                    Library:TapConnect(Button, function()
                        Library:SafeCall(Info.Callback or function() end)
                    end)
                end
                return Row
            end

            function Card:SetVisibility(Bool)
                Items["Card"].Instance.Visible = Bool
            end

            function Card:RefreshPosition(Bool)
                for _, Element in Card.Elements do
                    Element:RefreshPosition(Bool)
                end
            end

            function Card:Destroy()
                local Root = Items["Card"].Instance
                for _, Element in Card.Elements do
                    if Element.Flag then
                        Library.Flags[Element.Flag] = nil
                        Library.SetFlags[Element.Flag] = nil
                    end
                end
                for Index = #Library.ThemeItems, 1, -1 do
                    local Item = Library.ThemeItems[Index].Item
                    if Item == Root or Item:IsDescendantOf(Root) then
                        Library.ThemeMap[Item] = nil
                        table.remove(Library.ThemeItems, Index)
                    end
                end
                local Siblings = Card.Section.Elements
                local Found = table.find(Siblings, Card)
                if Found then table.remove(Siblings, Found) end
                Root:Destroy()
                -- Roblox disconnects events of destroyed instances: drop those records
                task.defer(function()
                    for Index = #Library.Connections, 1, -1 do
                        local Connection = Library.Connections[Index].Connection
                        if Connection and not Connection.Connected then
                            table.remove(Library.Connections, Index)
                        end
                    end
                end)
            end

            if Data.Image then Card:SetImage(Data.Image) else Card:SetImage("") end
            if Data.Color then Card:SetColor(Data.Color) end
            for Index, Value in Data.Lines or { } do Card:SetLine(Index, Value) end

            Card.Section.Elements[#Card.Section.Elements+1] = Card
            return setmetatable(Card, { __index = Library.Sections })
        end

        Library.Sections.Paragraph = function(self, Data)
            Data = Data or { }

            local Paragraph = {
                Window = self.Window,
                Page = self.Page,
                Section = self,

                Name = Data.Name or Data.name or "Paragraph",
                Text = Data.Text or Data.text or ""
            }

            local Items = { } do
                Items["Paragraph"] = Instances:Create("Frame", {
                    Parent = Paragraph.Section.Items["Content"].Instance,
                    Name = "\0",
                    BackgroundTransparency = 1,
                    Size = UDim2New(1, 0, 0, 20),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })

                Instances:Create("UIListLayout", {
                    Parent = Items["Paragraph"].Instance,
                    Name = "\0",
                    Padding = UDimNew(0, 4),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })

                Items["Title"] = Instances:Create("TextLabel", {
                    Parent = Items["Paragraph"].Instance,
                    Name = "\0",
                    FontFace = Library.FontBold or Library.Font,
                    Text = Paragraph.Name,
                    TextColor3 = FromRGB(240, 240, 240),
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Size = UDim2New(1, 0, 0, 16),
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    ZIndex = 2,
                    TextSize = Library.TextSize.Normal,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Title"]:AddToTheme({TextColor3 = "Text"})

                Items["Body"] = Instances:Create("TextLabel", {
                    Parent = Items["Paragraph"].Instance,
                    Name = "\0",
                    FontFace = Library.FontRegular,
                    Text = Paragraph.Text,
                    TextColor3 = FromRGB(240, 240, 240),
                    TextTransparency = 0.35,
                    TextWrapped = true,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextYAlignment = Enum.TextYAlignment.Top,
                    Size = UDim2New(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    ZIndex = 2,
                    TextSize = Library.TextSize.Normal,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Body"]:AddToTheme({TextColor3 = "Text"})
            end

            function Paragraph:SetText(Text)
                Paragraph.Text = tostring(Text)
                Items["Body"].Instance.Text = Paragraph.Text
            end

            function Paragraph:SetVisibility(Bool)
                Items["Paragraph"].Instance.Visible = Bool
            end

            function Paragraph:RefreshPosition(Bool)
            end

            Paragraph.Items = Items
            Paragraph.Section.Elements[#Paragraph.Section.Elements+1] = Paragraph
            return Paragraph
        end

        Library.Sections.ProgressBar = function(self, Data)
            Data = Data or { }

            local Progress = {
                Window = self.Window,
                Page = self.Page,
                Section = self,

                Name = Data.Name or Data.name or "Progress",
                Min = Data.Min or Data.min or 0,
                Max = Data.Max or Data.max or 100,
                Suffix = Data.Suffix or Data.suffix or "%",
                Default = Data.Default or Data.default or 0,

                Value = 0
            }

            local Items = { } do
                Items["Progress"] = Instances:Create("Frame", {
                    Parent = Progress.Section.Items["Content"].Instance,
                    Name = "\0",
                    BackgroundTransparency = 1,
                    Size = UDim2New(1, 0, 0, 30),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })

                Items["Text"] = Instances:Create("TextLabel", {
                    Parent = Items["Progress"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    Text = Progress.Name,
                    TextColor3 = FromRGB(240, 240, 240),
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Size = UDim2New(1, 0, 0, 14),
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    ZIndex = 2,
                    TextSize = Library.TextSize.Normal,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Text"]:AddToTheme({TextColor3 = "Text"})

                Items["Track"] = Instances:Create("Frame", {
                    Parent = Items["Progress"].Instance,
                    Name = "\0",
                    Position = UDim2New(0, 0, 0, 20),
                    Size = UDim2New(1, 0, 0, 6),
                    BorderSizePixel = 0,
                    ZIndex = 2,
                    BackgroundColor3 = FromRGB(30, 33, 41)
                })  Items["Track"]:AddToTheme({BackgroundColor3 = "Element"})

                Instances:Create("UICorner", {
                    Parent = Items["Track"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(1, 0)
                })

                Items["Fill"] = Instances:Create("Frame", {
                    Parent = Items["Track"].Instance,
                    Name = "\0",
                    Size = UDim2New(0, 0, 1, 0),
                    BorderSizePixel = 0,
                    ZIndex = 3,
                    BackgroundColor3 = FromRGB(59, 130, 246)
                })  Items["Fill"]:AddToTheme({BackgroundColor3 = "Accent"})

                Instances:Create("UICorner", {
                    Parent = Items["Fill"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(1, 0)
                })
            end

            function Progress:Set(Value)
                Value = MathClamp(tonumber(Value) or 0, Progress.Min, Progress.Max)
                Progress.Value = Value

                local Alpha = (Value - Progress.Min) / math.max(Progress.Max - Progress.Min, 1)

                Items["Fill"]:Tween(nil, {Size = UDim2New(Alpha, 0, 1, 0)})
                Items["Text"].Instance.Text = Progress.Name .. " - " .. tostring(Library:Round(Value, 1)) .. Progress.Suffix
            end

            function Progress:SetVisibility(Bool)
                Items["Progress"].Instance.Visible = Bool
            end

            function Progress:RefreshPosition(Bool)
            end

            Progress:Set(Progress.Default)

            Progress.Items = Items
            Progress.Section.Elements[#Progress.Section.Elements+1] = Progress
            return Progress
        end

        Library.Sections.Image = function(self, Data)
            Data = Data or { }

            local Image = {
                Window = self.Window,
                Page = self.Page,
                Section = self,

                Name = Data.Name or Data.name or "Image",
                Id = Data.Id or Data.id or Data.Image or "",
                Height = Data.Height or Data.height or 90,
                Rounded = Data.Rounded ~= false
            }

            local Items = { } do
                Items["Image"] = Instances:Create("ImageLabel", {
                    Parent = Image.Section.Items["Content"].Instance,
                    Name = "\0",
                    Image = Library:ResolveImage(Image.Id),
                    ImageColor3 = FromRGB(255, 255, 255),
                    ScaleType = Enum.ScaleType.Crop,
                    BackgroundTransparency = 1,
                    Size = UDim2New(1, 0, 0, Image.Height),
                    BorderSizePixel = 0,
                    ZIndex = 2,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })

                if Image.Rounded then
                    Instances:Create("UICorner", {
                        Parent = Items["Image"].Instance,
                        Name = "\0",
                        CornerRadius = UDimNew(0, 6)
                    })
                end
            end

            function Image:Set(Id)
                Image.Id = Id
                Items["Image"].Instance.Image = Library:ResolveImage(Id)
            end

            function Image:SetVisibility(Bool)
                Items["Image"].Instance.Visible = Bool
            end

            function Image:RefreshPosition(Bool)
            end

            Image.Items = Items
            Image.Section.Elements[#Image.Section.Elements+1] = Image
            return Image
        end

        -- ===== Chart: values over time =====
        -- Section:Chart({ Name = "Trophies", Height = 130, Suffix = "", Decimals = 1,
        --     Ranges = {{"24H", 86400}, {"7D", 604800}, {"30D", 2592000}, {"ALL", 0}}, Default = "24H" })
        -- Chart:AddPoint(value [, unixTime])
        -- Chart:SetData({ {t = unix, v = value}, ... })  /  Chart:GetData()  /  Chart:Clear()
        -- Chart:SetRange("7D")
        Library.Sections.Chart = function(self, Data)
            Data = Data or { }

            local Chart = {
                Window = self.Window,
                Page = self.Page,
                Section = self,

                Name = Data.Name or Data.name or "Chart",
                Flag = Data.Flag or Data.flag or Library:NextFlag(),
                Height = Data.Height or Data.height or 130,
                Prefix = Data.Prefix or Data.prefix or "",
                Suffix = Data.Suffix or Data.suffix or "",
                Decimals = Data.Decimals or Data.decimals or 1,
                Color = Data.Color or Data.color,
                Ranges = Data.Ranges or Data.ranges or {{"24H", 86400}, {"7D", 604800}, {"30D", 2592000}, {"ALL", 0}},
                Format = Data.Format or Data.format,
                MaxStored = Data.MaxStored or Data.maxstored or 5000,
                Callback = Data.Callback or Data.callback or function() end,

                Range = nil,
                Points = { }
            }

            Chart.Range = Data.Default or Data.default or Chart.Ranges[1][1]

            local Up, Down = FromRGB(94, 203, 127), FromRGB(235, 87, 87)
            local HeaderH = Touch(30, 24)
            local SummaryH = 18
            local AxisH = 16
            local ButtonW = Touch(40, 34)
            local ButtonH = Touch(26, 22)
            local ColumnW = Touch(4, 3)
            local Thickness = Touch(3, 2)

            local View = nil
            local RenderQueued = false
            local TouchToken = 0
            local SegPool, ColPool = { }, { }

            local function FormatNumber(Value)
                if Chart.Format then
                    local Ok, Result = pcall(Chart.Format, Value)
                    if Ok then
                        return tostring(Result)
                    end
                end

                Value = Library:Round(Value, Chart.Decimals)

                local Digits = 0
                if Chart.Decimals < 1 then
                    Digits = MathClamp(MathFloor(-math.log10(Chart.Decimals) + 0.5), 0, 3)
                end

                local Text = StringFormat("%." .. Digits .. "f", MathAbs(Value))
                local Whole, Fraction = string.match(Text, "^(%d+)(.*)$")
                Whole = string.reverse((string.gsub(string.reverse(Whole), "(%d%d%d)", "%1,")))

                if string.sub(Whole, 1, 1) == "," then
                    Whole = string.sub(Whole, 2)
                end

                return (Value < 0 and "-" or "") .. Chart.Prefix .. Whole .. Fraction .. Chart.Suffix
            end

            local function FormatDelta(Value)
                if Value == 0 then
                    return FormatNumber(0)
                end

                return (Value > 0 and "+" or "") .. FormatNumber(Value)
            end

            local function FormatTime(T, Long)
                return os.date(Long and "%d.%m" or "%d.%m %H:%M", T)
            end

            local function RangeSeconds()
                for _, Entry in Chart.Ranges do
                    if Entry[1] == Chart.Range then
                        return Entry[2] or 0
                    end
                end

                return 0
            end

            local Items = { } do
                Items["Chart"] = Instances:Create("Frame", {
                    Parent = Chart.Section.Items["Content"].Instance,
                    Name = "\0",
                    BackgroundTransparency = 1,
                    Size = UDim2New(1, 0, 0, HeaderH + SummaryH + Chart.Height + AxisH + 6),
                    BorderSizePixel = 0,
                    ZIndex = 2,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })

                local ButtonsWidth = #Chart.Ranges * ButtonW + (#Chart.Ranges - 1) * 3

                Items["Title"] = Instances:Create("TextLabel", {
                    Parent = Items["Chart"].Instance,
                    Name = "\0",
                    FontFace = Library.FontBold or Library.Font,
                    Text = Chart.Name,
                    TextColor3 = FromRGB(240, 240, 240),
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                    Size = UDim2New(1, -(ButtonsWidth + 6), 0, HeaderH),
                    BackgroundTransparency = 1,
                    ZIndex = 3,
                    TextSize = Library.TextSize.Normal,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Title"]:AddToTheme({TextColor3 = "Text"})

                Items["Buttons"] = Instances:Create("Frame", {
                    Parent = Items["Chart"].Instance,
                    Name = "\0",
                    BackgroundTransparency = 1,
                    AnchorPoint = Vector2New(1, 0),
                    Position = UDim2New(1, 0, 0, 0),
                    Size = UDim2New(0, ButtonsWidth, 0, HeaderH),
                    ZIndex = 3,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })

                Instances:Create("UIListLayout", {
                    Parent = Items["Buttons"].Instance,
                    Name = "\0",
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = Enum.HorizontalAlignment.Right,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    Padding = UDimNew(0, 3),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })

                Items["RangeButtons"] = { }

                for Index, Entry in Chart.Ranges do
                    local Button = Instances:Create("TextButton", {
                        Parent = Items["Buttons"].Instance,
                        Name = "\0",
                        FontFace = Library.Font,
                        Text = tostring(Entry[1]),
                        TextColor3 = FromRGB(240, 240, 240),
                        AutoButtonColor = false,
                        LayoutOrder = Index,
                        Size = UDim2New(0, ButtonW, 0, ButtonH),
                        ZIndex = 3,
                        TextSize = Library.TextSize.Small,
                        BackgroundColor3 = FromRGB(31, 30, 41)
                    })  Button:AddToTheme({BackgroundColor3 = "Element", TextColor3 = "Text"})

                    Instances:Create("UICorner", {
                        Parent = Button.Instance,
                        Name = "\0",
                        CornerRadius = UDimNew(0, 5)
                    })

                    Items["RangeButtons"][Entry[1]] = Button
                end

                Items["Summary"] = Instances:Create("TextLabel", {
                    Parent = Items["Chart"].Instance,
                    Name = "\0",
                    FontFace = Library.FontRegular or Library.Font,
                    Text = "",
                    RichText = true,
                    TextColor3 = FromRGB(240, 240, 240),
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Position = UDim2New(0, 0, 0, HeaderH),
                    Size = UDim2New(1, 0, 0, SummaryH),
                    BackgroundTransparency = 1,
                    ZIndex = 3,
                    TextSize = Library.TextSize.Normal,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Summary"]:AddToTheme({TextColor3 = "Text"})

                Items["Plot"] = Instances:Create("Frame", {
                    Parent = Items["Chart"].Instance,
                    Name = "\0",
                    Position = UDim2New(0, 0, 0, HeaderH + SummaryH + 2),
                    Size = UDim2New(1, 0, 0, Chart.Height),
                    ClipsDescendants = true,
                    ZIndex = 2,
                    BackgroundColor3 = FromRGB(31, 30, 41)
                })  Items["Plot"]:AddToTheme({BackgroundColor3 = "Element"})

                Instances:Create("UICorner", {
                    Parent = Items["Plot"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 6)
                })

                Items["PlotStroke"] = Instances:Create("UIStroke", {
                    Parent = Items["Plot"].Instance,
                    Name = "\0",
                    Thickness = 1,
                    Transparency = 0.2,
                    Color = Library.Theme.Outline,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                })  Items["PlotStroke"]:AddToTheme({Color = "Outline"})

                for _, Fraction in {0.25, 0.5, 0.75} do
                    local Grid = Instances:Create("Frame", {
                        Parent = Items["Plot"].Instance,
                        Name = "\0",
                        Position = UDim2New(0, 0, Fraction, 0),
                        Size = UDim2New(1, 0, 0, 1),
                        BackgroundTransparency = 0.6,
                        ZIndex = 2,
                        BackgroundColor3 = FromRGB(46, 45, 60)
                    })  Grid:AddToTheme({BackgroundColor3 = "Outline"})
                end

                Items["Canvas"] = Instances:Create("Frame", {
                    Parent = Items["Plot"].Instance,
                    Name = "\0",
                    BackgroundTransparency = 1,
                    Size = UDim2New(1, 0, 1, 0),
                    ZIndex = 3,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })

                Items["Empty"] = Instances:Create("TextLabel", {
                    Parent = Items["Plot"].Instance,
                    Name = "\0",
                    FontFace = Library.FontRegular or Library.Font,
                    Text = "",
                    TextColor3 = FromRGB(240, 240, 240),
                    TextTransparency = 0.45,
                    TextWrapped = true,
                    Size = UDim2New(1, 0, 1, 0),
                    BackgroundTransparency = 1,
                    Visible = false,
                    ZIndex = 4,
                    TextSize = Library.TextSize.Small,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Empty"]:AddToTheme({TextColor3 = "Text"})

                Items["High"] = Instances:Create("TextLabel", {
                    Parent = Items["Plot"].Instance,
                    Name = "\0",
                    FontFace = Library.FontRegular or Library.Font,
                    Text = "",
                    TextColor3 = FromRGB(240, 240, 240),
                    TextTransparency = 0.4,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Position = UDim2New(0, 6, 0, 2),
                    Size = UDim2New(0.5, -6, 0, 14),
                    BackgroundTransparency = 1,
                    ZIndex = 4,
                    TextSize = Library.TextSize.Small,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["High"]:AddToTheme({TextColor3 = "Text"})

                Items["Low"] = Instances:Create("TextLabel", {
                    Parent = Items["Plot"].Instance,
                    Name = "\0",
                    FontFace = Library.FontRegular or Library.Font,
                    Text = "",
                    TextColor3 = FromRGB(240, 240, 240),
                    TextTransparency = 0.4,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    AnchorPoint = Vector2New(0, 1),
                    Position = UDim2New(0, 6, 1, -2),
                    Size = UDim2New(0.5, -6, 0, 14),
                    BackgroundTransparency = 1,
                    ZIndex = 4,
                    TextSize = Library.TextSize.Small,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Low"]:AddToTheme({TextColor3 = "Text"})

                Items["EndDot"] = Instances:Create("Frame", {
                    Parent = Items["Canvas"].Instance,
                    Name = "\0",
                    AnchorPoint = Vector2New(0.5, 0.5),
                    Size = UDim2New(0, 7, 0, 7),
                    Visible = false,
                    ZIndex = 6,
                    BackgroundColor3 = Up
                })

                Instances:Create("UICorner", {
                    Parent = Items["EndDot"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(1, 0)
                })

                Items["VLine"] = Instances:Create("Frame", {
                    Parent = Items["Canvas"].Instance,
                    Name = "\0",
                    AnchorPoint = Vector2New(0.5, 0),
                    Size = UDim2New(0, 1, 1, 0),
                    BackgroundTransparency = 0.6,
                    Visible = false,
                    ZIndex = 5,
                    BackgroundColor3 = FromRGB(240, 240, 240)
                })  Items["VLine"]:AddToTheme({BackgroundColor3 = "Text"})

                Items["HoverDot"] = Instances:Create("Frame", {
                    Parent = Items["Canvas"].Instance,
                    Name = "\0",
                    AnchorPoint = Vector2New(0.5, 0.5),
                    Size = UDim2New(0, 9, 0, 9),
                    Visible = false,
                    ZIndex = 7,
                    BackgroundColor3 = Up
                })

                Instances:Create("UICorner", {
                    Parent = Items["HoverDot"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(1, 0)
                })

                Instances:Create("UIStroke", {
                    Parent = Items["HoverDot"].Instance,
                    Name = "\0",
                    Thickness = 2,
                    Color = FromRGB(15, 15, 20)
                })

                Items["Tooltip"] = Instances:Create("TextLabel", {
                    Parent = Items["Plot"].Instance,
                    Name = "\0",
                    FontFace = Library.FontRegular or Library.Font,
                    Text = "",
                    RichText = true,
                    TextColor3 = FromRGB(240, 240, 240),
                    TextXAlignment = Enum.TextXAlignment.Left,
                    AutomaticSize = Enum.AutomaticSize.XY,
                    Size = UDim2New(0, 0, 0, 0),
                    Visible = false,
                    ZIndex = 9,
                    TextSize = Library.TextSize.Small,
                    BackgroundColor3 = FromRGB(9, 9, 13)
                })  Items["Tooltip"]:AddToTheme({TextColor3 = "Text", BackgroundColor3 = "Background 2"})

                Instances:Create("UIPadding", {
                    Parent = Items["Tooltip"].Instance,
                    Name = "\0",
                    PaddingTop = UDimNew(0, 5),
                    PaddingBottom = UDimNew(0, 5),
                    PaddingLeft = UDimNew(0, 7),
                    PaddingRight = UDimNew(0, 7)
                })

                Instances:Create("UICorner", {
                    Parent = Items["Tooltip"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 6)
                })

                Items["TooltipStroke"] = Instances:Create("UIStroke", {
                    Parent = Items["Tooltip"].Instance,
                    Name = "\0",
                    Thickness = 1,
                    Color = Library.Theme.Outline,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                })  Items["TooltipStroke"]:AddToTheme({Color = "Outline"})

                Items["Hit"] = Instances:Create("Frame", {
                    Parent = Items["Plot"].Instance,
                    Name = "\0",
                    BackgroundTransparency = 1,
                    Size = UDim2New(1, 0, 1, 0),
                    ZIndex = 10,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })

                local AxisY = HeaderH + SummaryH + Chart.Height + 4

                Items["AxisLeft"] = Instances:Create("TextLabel", {
                    Parent = Items["Chart"].Instance,
                    Name = "\0",
                    FontFace = Library.FontRegular or Library.Font,
                    Text = "",
                    TextColor3 = FromRGB(240, 240, 240),
                    TextTransparency = 0.45,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Position = UDim2New(0, 0, 0, AxisY),
                    Size = UDim2New(0.5, 0, 0, AxisH),
                    BackgroundTransparency = 1,
                    ZIndex = 3,
                    TextSize = Library.TextSize.Small,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["AxisLeft"]:AddToTheme({TextColor3 = "Text"})

                Items["AxisRight"] = Instances:Create("TextLabel", {
                    Parent = Items["Chart"].Instance,
                    Name = "\0",
                    FontFace = Library.FontRegular or Library.Font,
                    Text = "",
                    TextColor3 = FromRGB(240, 240, 240),
                    TextTransparency = 0.45,
                    TextXAlignment = Enum.TextXAlignment.Right,
                    AnchorPoint = Vector2New(1, 0),
                    Position = UDim2New(1, 0, 0, AxisY),
                    Size = UDim2New(0.5, 0, 0, AxisH),
                    BackgroundTransparency = 1,
                    ZIndex = 3,
                    TextSize = Library.TextSize.Small,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["AxisRight"]:AddToTheme({TextColor3 = "Text"})
            end

            local function HideHover()
                Items["VLine"].Instance.Visible = false
                Items["HoverDot"].Instance.Visible = false
                Items["Tooltip"].Instance.Visible = false
            end

            local function PoolItem(Pool, Index, Parent, ZIndex)
                local Item = Pool[Index]

                if not Item then
                    Item = InstanceNew("Frame")
                    Item.Name = "\0"
                    Item.BorderSizePixel = 0
                    Item.ZIndex = ZIndex
                    Item.Parent = Parent
                    Pool[Index] = Item
                end

                Item.Visible = true
                return Item
            end

            local function HidePool(Pool, From)
                for Index = From, #Pool do
                    Pool[Index].Visible = false
                end
            end

            local function UpdateRangeButtons()
                for Name, Button in Items["RangeButtons"] do
                    if Name == Chart.Range then
                        Button:ChangeItemTheme({BackgroundColor3 = "Accent", TextColor3 = "Text"})
                    else
                        Button:ChangeItemTheme({BackgroundColor3 = "Element", TextColor3 = "Text"})
                    end

                    Button.Instance.TextTransparency = Name == Chart.Range and 0 or 0.35
                end
            end

            local function ShowEmpty(Text)
                View = nil
                Items["Empty"].Instance.Text = Text
                Items["Empty"].Instance.Visible = true
                Items["High"].Instance.Text = ""
                Items["Low"].Instance.Text = ""
                Items["Summary"].Instance.Text = ""
                Items["AxisLeft"].Instance.Text = ""
                Items["AxisRight"].Instance.Text = ""
                Items["EndDot"].Instance.Visible = false
                HidePool(SegPool, 1)
                HidePool(ColPool, 1)
                HideHover()
            end

            local function Render()
                RenderQueued = false

                local Plot = Items["Plot"].Instance
                -- AbsoluteSize is already multiplied by UIScale, but child offsets get scaled again, so divide it out
                local Scale = 1
                local Node = Plot

                while Node do
                    local UIScale = Node:FindFirstChildOfClass("UIScale")

                    if UIScale then
                        Scale *= UIScale.Scale
                    end

                    Node = Node.Parent
                end

                Scale = math.max(Scale, 0.01)
                local W, H = Plot.AbsoluteSize.X / Scale, Plot.AbsoluteSize.Y / Scale

                if W < 20 or H < 20 then
                    return
                end

                local Limit = RangeSeconds()
                local FromT = Limit > 0 and (os.time() - Limit) or -math.huge
                local List = { }

                for _, Point in Chart.Points do
                    if Point.t >= FromT then
                        List[#List + 1] = Point
                    end
                end

                if #List < 2 then
                    ShowEmpty(#Chart.Points < 2 and "No data yet" or "Not enough data for this range")
                    return
                end

                Items["Empty"].Instance.Visible = false

                local First, Last = List[1], List[#List]
                local Delta = Last.v - First.v
                local Color = Chart.Color or (Delta > 0 and Up or Delta < 0 and Down or Library.Theme.Accent)

                local Min, Max = math.huge, -math.huge

                for _, Point in List do
                    if Point.v < Min then Min = Point.v end
                    if Point.v > Max then Max = Point.v end
                end

                local T0 = First.t
                local T1 = Last.t > T0 and Last.t or T0 + 1
                local Flat = Max == Min
                local Span = Flat and 1 or (Max - Min)
                local PadTop, PadBottom = 18, 18

                local function X(T)
                    return (T - T0) / (T1 - T0) * W
                end

                local function Y(V)
                    if Flat then
                        return H / 2
                    end

                    return H - PadBottom - (V - Min) / Span * (H - PadTop - PadBottom)
                end

                local Buckets = MathClamp(MathFloor(W / 6), 20, 120)
                local Pts = { }

                if #List <= Buckets * 2 then
                    Pts = List
                else
                    local Current, MinP, MaxP = nil, nil, nil

                    local function Flush()
                        if not MinP then
                            return
                        end

                        if MinP == MaxP then
                            Pts[#Pts + 1] = MinP
                        elseif MinP.t <= MaxP.t then
                            Pts[#Pts + 1] = MinP
                            Pts[#Pts + 1] = MaxP
                        else
                            Pts[#Pts + 1] = MaxP
                            Pts[#Pts + 1] = MinP
                        end

                        MinP, MaxP = nil, nil
                    end

                    for _, Point in List do
                        local Bucket = MathClamp(MathFloor((Point.t - T0) / (T1 - T0) * Buckets), 0, Buckets - 1)

                        if Bucket ~= Current then
                            Flush()
                            Current = Bucket
                        end

                        if not MinP or Point.v < MinP.v then MinP = Point end
                        if not MaxP or Point.v > MaxP.v then MaxP = Point end
                    end

                    Flush()

                    if Pts[1] ~= First then
                        TableInsert(Pts, 1, First)
                    end

                    if Pts[#Pts] ~= Last then
                        Pts[#Pts + 1] = Last
                    end
                end

                local Xs, Ys = { }, { }

                for Index, Point in Pts do
                    Xs[Index] = X(Point.t)
                    Ys[Index] = Y(Point.v)
                end

                local Canvas = Items["Canvas"].Instance

                local Columns = math.ceil(W / ColumnW)
                local Seg = 1

                for Column = 1, Columns do
                    local Left = (Column - 1) * ColumnW
                    local Mid = Left + ColumnW / 2

                    while Seg < #Pts - 1 and Xs[Seg + 1] < Mid do
                        Seg += 1
                    end

                    local X1, X2, Y1, Y2 = Xs[Seg], Xs[Seg + 1], Ys[Seg], Ys[Seg + 1]
                    local Alpha = X2 > X1 and MathClamp((Mid - X1) / (X2 - X1), 0, 1) or 0
                    local Top = Y1 + (Y2 - Y1) * Alpha

                    local Col = PoolItem(ColPool, Column, Canvas, 3)
                    Col.BackgroundColor3 = Color
                    Col.BackgroundTransparency = 0.86
                    Col.Position = UDim2FromOffset(Left, Top)
                    Col.Size = UDim2FromOffset(ColumnW, math.max(H - Top, 0))
                end

                HidePool(ColPool, Columns + 1)

                for Index = 1, #Pts - 1 do
                    local X1, Y1, X2, Y2 = Xs[Index], Ys[Index], Xs[Index + 1], Ys[Index + 1]
                    local DX, DY = X2 - X1, Y2 - Y1

                    local Line = PoolItem(SegPool, Index, Canvas, 4)
                    Line.BackgroundColor3 = Color
                    Line.AnchorPoint = Vector2New(0.5, 0.5)
                    Line.Size = UDim2FromOffset(math.sqrt(DX * DX + DY * DY) + 1, Thickness)
                    Line.Position = UDim2FromOffset((X1 + X2) / 2, (Y1 + Y2) / 2)
                    Line.Rotation = math.deg(math.atan2(DY, DX))
                end

                HidePool(SegPool, #Pts)

                Items["EndDot"].Instance.BackgroundColor3 = Color
                Items["EndDot"].Instance.Position = UDim2FromOffset(Xs[#Pts], Ys[#Pts])
                Items["EndDot"].Instance.Visible = true

                local Long = (T1 - T0) > 2 * 86400

                Items["Summary"].Instance.Text = StringFormat(
                    "<b>%s</b>   %s",
                    FormatNumber(Last.v),
                    Library:ToRich((Delta > 0 and "▲ " or Delta < 0 and "▼ " or "") .. FormatDelta(Delta), Color)
                )
                Items["High"].Instance.Text = "High " .. FormatNumber(Max)
                Items["Low"].Instance.Text = "Low " .. FormatNumber(Min)
                Items["AxisLeft"].Instance.Text = FormatTime(T0, Long)
                Items["AxisRight"].Instance.Text = FormatTime(T1, Long)

                View = { List = List, T0 = T0, T1 = T1, W = W, H = H, X = X, Y = Y, First = First, Color = Color, Long = Long }
                HideHover()
            end

            local function QueueRender()
                if RenderQueued then
                    return
                end

                RenderQueued = true
                task.defer(Render)
            end

            local function Inspect(ScreenX)
                if not View then
                    return
                end

                local Plot = Items["Plot"].Instance
                local Alpha = MathClamp((ScreenX - Plot.AbsolutePosition.X) / math.max(Plot.AbsoluteSize.X, 1), 0, 1)
                local Target = View.T0 + Alpha * (View.T1 - View.T0)

                local List = View.List
                local Low, High = 1, #List

                while Low < High do
                    local Mid = MathFloor((Low + High) / 2)

                    if List[Mid].t < Target then
                        Low = Mid + 1
                    else
                        High = Mid
                    end
                end

                local Best = List[Low]

                if Low > 1 and MathAbs(List[Low - 1].t - Target) < MathAbs(Best.t - Target) then
                    Best = List[Low - 1]
                end

                local PX, PY = View.X(Best.t), View.Y(Best.v)
                local Change = Best.v - View.First.v

                local DeltaColor = Change > 0 and Up or Change < 0 and Down or FromRGB(160, 160, 170)

                Items["VLine"].Instance.Position = UDim2FromOffset(PX, 0)
                Items["VLine"].Instance.Visible = true

                Items["HoverDot"].Instance.BackgroundColor3 = View.Color
                Items["HoverDot"].Instance.Position = UDim2FromOffset(PX, PY)
                Items["HoverDot"].Instance.Visible = true

                local Tip = Items["Tooltip"].Instance
                Tip.Text = StringFormat(
                    "<b>%s</b>\n%s\n%s",
                    FormatNumber(Best.v),
                    os.date("%d.%m.%Y %H:%M", Best.t),
                    Library:ToRich(FormatDelta(Change) .. " from start", DeltaColor)
                )

                local FractionX = PX / View.W
                local AnchorX = FractionX < 0.3 and 0 or FractionX > 0.7 and 1 or 0.5
                local Below = PY < View.H * 0.5

                Tip.AnchorPoint = Vector2New(AnchorX, Below and 0 or 1)
                Tip.Position = UDim2FromOffset(MathClamp(PX, 6, View.W - 6), Below and PY + 12 or PY - 12)
                Tip.Visible = true
            end

            Library:Connect(Items["Hit"].Instance.MouseMoved, function(X)
                Inspect(X)
            end)

            Library:Connect(Items["Hit"].Instance.MouseLeave, function()
                HideHover()
            end)

            Items["Hit"]:Connect("InputBegan", function(Input)
                if Input.UserInputType ~= Enum.UserInputType.Touch then
                    return
                end

                local StartPosition = Input.Position
                local Armed = false
                local Moved = false
                local Changed

                Changed = Input.Changed:Connect(function()
                    if Input.UserInputState == Enum.UserInputState.Change then
                        local Delta = Input.Position - StartPosition

                        if MathAbs(Delta.X) > 6 or MathAbs(Delta.Y) > 6 then
                            Moved = true
                        end

                        if not Armed and MathAbs(Delta.X) > 6 and MathAbs(Delta.X) > MathAbs(Delta.Y) then
                            Armed = true
                        end

                        if Armed then
                            Inspect(Input.Position.X)
                        end
                    elseif Input.UserInputState == Enum.UserInputState.End then
                        if Changed then
                            Changed:Disconnect()
                            Changed = nil
                        end

                        if not Armed and not Moved then
                            Inspect(Input.Position.X)
                        end

                        TouchToken += 1
                        local Token = TouchToken

                        task.delay(2.5, function()
                            if Token == TouchToken then
                                HideHover()
                            end
                        end)
                    end
                end)
            end)

            for Name, Button in Items["RangeButtons"] do
                Library:TapConnect(Button, function()
                    Chart:SetRange(Name)
                end)
            end

            Library:Connect(Items["Plot"].Instance:GetPropertyChangedSignal("AbsoluteSize"), QueueRender)

            function Chart:SetRange(Name)
                local Found = false

                for _, Entry in Chart.Ranges do
                    if Entry[1] == Name then
                        Found = true
                        break
                    end
                end

                if not Found then
                    return
                end

                Chart.Range = Name
                Library.Flags[Chart.Flag] = Name

                UpdateRangeButtons()
                Render()

                if Chart.Callback then
                    Library:SafeCall(Chart.Callback, Name)
                end
            end

            local function Normalize(List)
                local Result = { }

                for _, Entry in List or { } do
                    local T = Entry.t or Entry.T or Entry[1]
                    local V = Entry.v or Entry.V or Entry[2]

                    if type(Entry) == "table" and tonumber(T) and tonumber(V) then
                        Result[#Result + 1] = { t = tonumber(T), v = tonumber(V) }
                    end
                end

                table.sort(Result, function(A, B)
                    return A.t < B.t
                end)

                return Result
            end

            function Chart:SetData(List)
                Chart.Points = Normalize(List)

                while #Chart.Points > Chart.MaxStored do
                    TableRemove(Chart.Points, 1)
                end

                QueueRender()
            end

            function Chart:AddPoint(Value, T)
                Value = tonumber(Value)

                if not Value then
                    return
                end

                T = tonumber(T) or os.time()

                local Points = Chart.Points
                Points[#Points + 1] = { t = T, v = Value }

                if #Points > 1 and Points[#Points - 1].t > T then
                    table.sort(Points, function(A, B)
                        return A.t < B.t
                    end)
                end

                if #Points > Chart.MaxStored then
                    TableRemove(Points, 1)
                end

                QueueRender()
            end

            function Chart:GetData()
                return TableClone(Chart.Points)
            end

            function Chart:Clear()
                Chart.Points = { }
                QueueRender()
            end

            function Chart:Refresh()
                QueueRender()
            end

            function Chart:SetVisibility(Bool)
                Items["Chart"].Instance.Visible = Bool
            end

            function Chart:RefreshPosition(Bool)
            end

            if Data.Points or Data.points or Data.Data then
                Chart.Points = Normalize(Data.Points or Data.points or Data.Data)
            end

            Library.Flags[Chart.Flag] = Chart.Range

            Library.SetFlags[Chart.Flag] = function(Value)
                Chart:SetRange(Value)
            end

            UpdateRangeButtons()
            QueueRender()

            Chart.Items = Items
            Chart.Section.Elements[#Chart.Section.Elements + 1] = Chart
            return Chart
        end

        Library.Sections.Keybind = function(self, Data)
            Data = Data or { }

            local Keybind = {
                Window = self.Window,
                Page = self.Page,
                Section = self,

                Name = Data.Name or Data.name or "Keybind",
                Flag = Data.Flag or Data.flag or Library:NextFlag(),
                Default = Data.Default or Data.default or Enum.KeyCode.RightShift,
                Callback = Data.Callback or Data.callback or function() end,
                Mode = Data.Mode or Data.mode or "Toggle",

                Value = "",
                ModeSelected = Data.Mode or Data.mode or "Toggle",
                Toggled = false,
                Picking = false
            }

            local Items = { } do
                Items["Label"] = Instances:Create("Frame", {
                    Parent = Keybind.Section.Items["Content"].Instance,
                    Name = "\0",
                    BackgroundTransparency = 1,
                    Size = UDim2New(1, 0, 0, 20),
                    BorderColor3 = FromRGB(0, 0, 0),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.Y,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })
                
                Items["SubElements"] = Instances:Create("Frame", {
                    Parent = Items["Label"].Instance,
                    Name = "\0",
                    Size = UDim2New(1, 0, 0, 30),
                    Position = UDim2New(0, 0, 0, 30),
                    BorderColor3 = FromRGB(0, 0, 0),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(27, 26, 29)
                })  Items["SubElements"]:AddToTheme({BackgroundColor3 = "Element"})
                
                Instances:Create("UICorner", {
                    Parent = Items["SubElements"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 5)
                })
                
                Instances:Create("UIListLayout", {
                    Parent = Items["SubElements"].Instance,
                    Name = "\0",
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    FillDirection = Enum.FillDirection.Horizontal,
                    Padding = UDimNew(0, 5),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })
                
                Instances:Create("UIPadding", {
                    Parent = Items["SubElements"].Instance,
                    Name = "\0",
                    PaddingLeft = UDimNew(0, 6)
                })
                
                Items["KeyButton"] = Instances:Create("TextButton", {
                    Parent = Items["SubElements"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(240, 240, 240),
                    TextTransparency = 0.30000001192092896,
                    Text = "MouseButton2",
                    AutoButtonColor = false,
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(1, 0, 1, 0),
                    BackgroundTransparency = 1,
                    SelectionOrder = 2,
                    BorderSizePixel = 0,
                    ZIndex = 2,
                    TextSize = Library.TextSize.Normal,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["KeyButton"]:AddToTheme({TextColor3 = "Text"})
                
                Items["Text"] = Instances:Create("TextLabel", {
                    Parent = Items["Label"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(240, 240, 240),
                    TextTransparency = 0.30000001192092896,
                    Text = Keybind.Name,
                    AutomaticSize = Enum.AutomaticSize.X,
                    Size = UDim2New(0, 0, 0, 15),
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 0, 0, 5),
                    BorderColor3 = FromRGB(0, 0, 0),
                    ZIndex = 2,
                    TextSize = Library.TextSize.Normal,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Text"]:AddToTheme({TextColor3 = "Text"})
                
                Items["Modes"] = Instances:Create("Frame", {
                    Parent = Items["Label"].Instance,
                    Name = "\0",
                    BorderColor3 = FromRGB(0, 0, 0),
                    AnchorPoint = Vector2New(1, 0),
                    Position = UDim2New(1, 0, 0, 0),
                    Size = UDim2New(0, 200, 0, 25),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(27, 26, 29)
                })  Items["Modes"]:AddToTheme({BackgroundColor3 = "Element"})
                
                Instances:Create("UICorner", {
                    Parent = Items["Modes"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 5)
                })
                
                Items["Background"] = Instances:Create("Frame", {
                    Parent = Items["Modes"].Instance,
                    Name = "\0",
                    Size = UDim2New(0.35, 0, 1, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundTransparency = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  --Items["Background"]:AddToTheme({BackgroundColor3 = "Accent"})
                
                Instances:Create("UICorner", {
                    Parent = Items["Background"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 5)
                })
                
                Instances:Create("UIGradient", {
                    Parent = Items["Background"].Instance,
                    Name = "\0",
                    Rotation = -115,
                    Color = RGBSequence{RGBSequenceKeypoint(0, FromRGB(255, 255, 255)), RGBSequenceKeypoint(1, FromRGB(166, 166, 166))}
                }):AddToTheme({Color = function()
                    return RGBSequence{RGBSequenceKeypoint(0, Library.Theme.Accent), RGBSequenceKeypoint(1, Library.Theme.AccentGradient)}
                end})
                
                Items["Toggle"] = Instances:Create("TextButton", {
                    Parent = Items["Modes"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(0, 0, 0),
                    TextTransparency = 0.30000001192092896,
                    Text = "Toggle",
                    AutoButtonColor = false,
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(0.35, 0, 1, 0),
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 0, 0, -1),
                    BorderSizePixel = 0,
                    ZIndex = 2,
                    TextSize = Library.TextSize.Normal,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Toggle"]:AddToTheme({TextColor3 = function()
                    return Library.Theme.Text
                end})
                
                Items["Hold"] = Instances:Create("TextButton", {
                    Parent = Items["Modes"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(240, 240, 240),
                    TextTransparency = 0.20000000298023224,
                    Text = "Hold",
                    BorderColor3 = FromRGB(0, 0, 0),
                    AutoButtonColor = false,
                    AnchorPoint = Vector2New(0, 0),
                    Size = UDim2New(0.35, 0, 1, 0),
                    BackgroundTransparency = 1,
                    Position = UDim2New(0.35, 0, 0, -1),
                    BorderSizePixel = 0,
                    ZIndex = 2,
                    TextSize = Library.TextSize.Normal,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Hold"]:AddToTheme({TextColor3 = function()
                    return Library.Theme.Text
                end})        
                
                Items["Always"] = Instances:Create("TextButton", {
                    Parent = Items["Modes"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(240, 240, 240),
                    TextTransparency = 0.20000000298023224,
                    Text = "Always",
                    BorderColor3 = FromRGB(0, 0, 0),
                    AutoButtonColor = false,
                    AnchorPoint = Vector2New(0, 0),
                    Size = UDim2New(0.4, 0, 1, 0),
                    BackgroundTransparency = 1,
                    Position = UDim2New(0.7, -12, 0, -1),
                    BorderSizePixel = 0,
                    ZIndex = 2,
                    TextSize = Library.TextSize.Normal,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Always"]:AddToTheme({TextColor3 = function()
                    return Library.Theme.Text
                end})              
            end

            --Keybind.Section.Items["Fade"].Instance.Size = UDim2New(1, 0, 0, Keybind.Section.Items["Content"].Instance.AbsoluteSize.X - 180)

            local KeyListItem 

            if Library.KeyList then 
                KeyListItem = Library.KeyList:Add("", "")
            end

            local Update = function()
                if KeyListItem then 
                    KeyListItem:Set(Data.Name, Keybind.Value)
                    KeyListItem:SetStatus(Keybind.Toggled)
                end
            end

            function Keybind:RefreshPosition(Bool)
                if Bool then 
                    Items["Text"]:Tween(TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Position = UDim2New(0, 0, 0, 5)})
                    Items["SubElements"]:Tween(TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Position = UDim2New(0, 0, 0, 30)})
                    Items["Modes"]:Tween(TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Position = UDim2New(1, 0, 0, 0)})
                else
                    Items["Text"].Instance.Position = UDim2New(0, 30, 0, 5)
                    Items["SubElements"].Instance.Position = UDim2New(0, 30, 0, 30)
                    Items["Modes"].Instance.Position = UDim2New(1, 30, 0, 0)
                end
            end

            function Keybind:SetMode(Mode) -- hard coded
                if Mode == "Toggle" then
                    Items["Background"]:Tween(TweenInfo.new(0.4, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Position = UDim2New(0, 0, 0, 0), Size = UDim2New(0.35, 0, 1, 0)})
                    Items["Toggle"]:ChangeItemTheme({TextColor3 = function()
                        return FromRGB(0, 0, 0)
                    end})
                    Items["Toggle"]:Tween(nil, {TextColor3 = FromRGB(0, 0, 0)})

                    Items["Hold"]:ChangeItemTheme({TextColor3 = function()
                        return Library.Theme.Text
                    end})
                    Items["Hold"]:Tween(nil, {TextColor3 = Library.Theme.Text})

                    Items["Always"]:ChangeItemTheme({TextColor3 = function()
                        return Library.Theme.Text
                    end})
                    Items["Always"]:Tween(nil, {TextColor3 = Library.Theme.Text})
                elseif Mode == "Hold" then
                    Items["Background"]:Tween(TweenInfo.new(0.4, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Position = UDim2New(0.35, 0, 0, 0), Size = UDim2New(0.35, 0, 1, 0)})
                
                    Items["Toggle"]:ChangeItemTheme({TextColor3 = function()
                        return Library.Theme.Text
                    end})
                    Items["Toggle"]:Tween(nil, {TextColor3 = Library.Theme.Text})

                    Items["Hold"]:ChangeItemTheme({TextColor3 = function()
                        return FromRGB(0, 0, 0)
                    end})
                    Items["Hold"]:Tween(nil, {TextColor3 = FromRGB(0, 0, 0)})

                    Items["Always"]:ChangeItemTheme({TextColor3 = function()
                        return Library.Theme.Text
                    end})
                    Items["Always"]:Tween(nil, {TextColor3 = Library.Theme.Text})
                elseif Mode == "Always" then
                    Items["Background"]:Tween(TweenInfo.new(0.4, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Position = UDim2New(0.7, 0, 0, 0), Size = UDim2New(0.3, 0, 1, 0)})
                
                    Items["Toggle"]:ChangeItemTheme({TextColor3 = function()
                        return Library.Theme.Text
                    end})
                    Items["Toggle"]:Tween(nil, {TextColor3 = Library.Theme.Text})

                    Items["Hold"]:ChangeItemTheme({TextColor3 = function()
                        return Library.Theme.Text
                    end})
                    Items["Hold"]:Tween(nil, {TextColor3 = Library.Theme.Text})

                    Items["Always"]:ChangeItemTheme({TextColor3 = function()
                        return FromRGB(0, 0, 0)
                    end})
                    Items["Always"]:Tween(nil, {TextColor3 = FromRGB(0, 0, 0)})
                end

                Library.Flags[Keybind.Flag] = {
                    Mode = Keybind.ModeSelected,
                    Key = Keybind.Key,
                    Toggled = Keybind.Toggled
                }

                if Data.Callback then 
                    Library:SafeCall(Data.Callback, Keybind.Toggled)
                end
            end

            function Keybind:Press(Bool)
                if Keybind.ModeSelected == "Toggle" then 
                    Keybind.Toggled = not Keybind.Toggled
                elseif Keybind.ModeSelected == "Hold" then 
                    Keybind.Toggled = Bool
                elseif Keybind.ModeSelected == "Always" then 
                    Keybind.Toggled = true
                end

                Library.Flags[Keybind.Flag] = {
                    Mode = Keybind.ModeSelected,
                    Key = Keybind.Key,
                    Toggled = Keybind.Toggled
                }

                if Data.Callback then 
                    Library:SafeCall(Data.Callback, Keybind.Toggled)
                end

                Update()
            end

            function Keybind:Get()
                return Keybind.Key, Keybind.ModeSelected, Keybind.Toggled
            end

            function Keybind:Set(Key)
                if StringFind(tostring(Key), "Enum") then 
                    Keybind.Key = tostring(Key)

                    Key = Key.Name == "Backspace" and "None" or Key.Name

                    local KeyString = Keys[Keybind.Key] or StringGSub(Key, "Enum.", "") or "None"
                    local TextToDisplay = StringGSub(StringGSub(KeyString, "KeyCode.", ""), "UserInputType.", "") or "None"

                    Keybind.Value = TextToDisplay
                    Items["KeyButton"].Instance.Text = TextToDisplay

                    Library.Flags[Keybind.Flag] = {
                        Mode = Keybind.ModeSelected,
                        Key = Keybind.Key,
                        Toggled = Keybind.Toggled
                    }

                    if Data.Callback then 
                        Library:SafeCall(Data.Callback, Keybind.Toggled)
                    end

                    Update()
                elseif type(Key) == "table" then
                    local RealKey = Key.Key == "Backspace" and "None" or Key.Key
                    Keybind.Key = tostring(Key.Key)

                    if Key.ModeSelected then
                        Keybind.ModeSelected = Key.Mode
                        Keybind:SetMode(Key.Mode)
                    else
                        Keybind.ModeSelected = "Toggle"
                        Keybind:SetMode("Toggle")
                    end

                    local KeyString = Keys[Keybind.Key] or StringGSub(tostring(RealKey), "Enum.", "") or RealKey
                    local TextToDisplay = KeyString and StringGSub(StringGSub(KeyString, "KeyCode.", ""), "UserInputType.", "") or "None"

                    TextToDisplay = StringGSub(StringGSub(KeyString, "KeyCode.", ""), "UserInputType.", "")

                    Keybind.Value = TextToDisplay
                    Items["KeyButton"].Instance.Text = TextToDisplay

                    if Data.Callback then 
                        Library:SafeCall(Data.Callback, Keybind.Toggled)
                    end

                    Update()
                elseif TableFind({"Toggle", "Hold", "Always"}, Key) then
                    Keybind.ModeSelected = Key
                    Keybind:SetMode(Key)

                    if Data.Callback then 
                        Library:SafeCall(Data.Callback, Keybind.Toggled)
                    end

                    Update()
                end

                --Items["KeyButton"].Instance.Position = UDim2New(0, Data.Text.Instance.TextBounds.X + 12, 0, 0)
                Keybind.Picking = false
            end

           Library:TapConnect(Items["KeyButton"], function(TapInput)
        Keybind.Picking = true 

        Items["KeyButton"].Instance.Text = "."
        Library:Thread(function()
            local Count = 1

            while true do 
                if not Keybind.Picking then 
                    break
                end

                if Count == 4 then
                    Count = 1
                end

                Items["KeyButton"].Instance.Text = Count == 1 and "." or Count == 2 and ".." or Count == 3 and "..."
                Count += 1
                task.wait(0.35)
            end
        end)

        local InputBegan
        InputBegan = UserInputService.InputBegan:Connect(function(Input)
            if Input.UserInputType == Enum.UserInputType.Keyboard then 
                Keybind:Set(Input.KeyCode)
            else
                Keybind:Set(Input.UserInputType)
            end

            InputBegan:Disconnect()
            InputBegan = nil
        end)
end)

            Library:Connect(UserInputService.InputBegan, function(Input)
                if Keybind.Value == "None" then
                    return
                end

                if tostring(Input.KeyCode) == Keybind.Key then
                    if Keybind.ModeSelected == "Toggle" then 
                        Keybind:Press()
                    elseif Keybind.ModeSelected == "Hold" then 
                        Keybind:Press(true)
                    elseif Keybind.ModeSelected == "Always" then 
                        Keybind:Press(true)
                    end
                elseif tostring(Input.UserInputType) == Keybind.Key then
                    if Keybind.ModeSelected == "Toggle" then 
                        Keybind:Press()
                    elseif Keybind.ModeSelected == "Hold" then 
                        Keybind:Press(true)
                    elseif Keybind.ModeSelected == "Always" then 
                        Keybind:Press(true)
                    end
                end

                if Input.UserInputType == Enum.UserInputType.MouseButton1 then
                    if not Keybind.IsOpen then
                        return
                    end

                    if Library:IsMouseOverFrame(Items["KeybindWindow"]) or Library:IsMouseOverFrame(Items["OptionHolder"]) then
                        return
                    end

                    Keybind:SetOpen(false)
                end
            end)

            Library:Connect(UserInputService.InputEnded, function(Input)
                if Keybind.Value == "None" then
                    return
                end

                if tostring(Input.KeyCode) == Keybind.Key then
                    if Keybind.ModeSelected == "Hold" then 
                        Keybind:Press(false)
                    elseif Keybind.ModeSelected == "Always" then 
                        Keybind:Press(true)
                    end
                elseif tostring(Input.UserInputType) == Keybind.Key then
                    if Keybind.ModeSelected == "Hold" then 
                        Keybind:Press(false)
                    elseif Keybind.ModeSelected == "Always" then 
                        Keybind:Press(true)
                    end
                end
            end)

            Library:TapConnect(Items["Toggle"], function()
                Keybind.ModeSelected = "Toggle"
                Keybind:SetMode("Toggle")
            end)

            Library:TapConnect(Items["Hold"], function()
                Keybind.ModeSelected = "Hold"
                Keybind:SetMode("Hold")
            end)

            Library:TapConnect(Items["Always"], function()
                Keybind.ModeSelected = "Always"
                Keybind:SetMode("Always")
            end)

            if Keybind.Default then 
                Keybind:Set({
                    Mode = Keybind.Mode or "Toggle",
                    Key = Keybind.Default,
                })
            end

            Library.SetFlags[Keybind.Flag] = function(Value)
                Keybind:Set(Value)
            end

            Keybind.Section.Elements[#Keybind.Section.Elements+1] = Keybind
            return Keybind 
        end

        Library.Sections.Textbox = function(self, Data)
            Data = Data or { }

            local Textbox = {
                Window = self.Window,
                Page = self.Page,
                Section = self,

                Flag = Data.Flag or Data.flag or Library:NextFlag(),
                Default = Data.Default or Data.default or "",
                Callback = Data.Callback or Data.callback or function() end,
                Placeholder = Data.Placeholder or Data.placeholder or "Placeholder",
                Numeric = Data.Numeric or Data.numeric or false,
                Finished = Data.Finished or Data.finished or false,

                Value = ""
            }

            local Items = { } do 
                Items["Textbox"] = Instances:Create("Frame", {
                    Parent = Textbox.Section.Items["Content"].Instance,
                    Name = "\0",
                    Active = true,
                    BorderColor3 = FromRGB(0, 0, 0),
                    BackgroundTransparency = 1,
                    Selectable = true,
                    Size = UDim2New(1, 0, 0, 32),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(27, 26, 29)
                }) 
                
                Instances:Create("UICorner", {
                    Parent = Items["Textbox"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 7)
                })
                
                Items["Background"] = Instances:Create("Frame", {
                    Parent = Items["Textbox"].Instance,
                    Name = "\0",
                    Active = true,
                    BorderColor3 = FromRGB(0, 0, 0),
                    Size = UDim2New(1, 0, 1, 0),
                    Selectable = true,
                    ZIndex = 2,
                    ClipsDescendants = true,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(27, 26, 29)
                })  Items["Background"]:AddToTheme({BackgroundColor3 = "Element"})
                
                Instances:Create("UICorner", {
                    Parent = Items["Background"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 7)
                })
                
                Items["Input"] = Instances:Create("TextBox", {
                    Parent = Items["Background"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(240, 240, 240),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = "",
                    ZIndex = 2,
                    Size = UDim2New(1, -20, 0, 15),
                    Position = UDim2New(0, 10, 0, 8),
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    PlaceholderColor3 = FromRGB(185, 185, 185),
                    TextXAlignment = Enum.TextXAlignment.Left,
                    PlaceholderText = Textbox.Placeholder,
                    TextSize = Library.TextSize.Normal,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  Items["Input"]:AddToTheme({TextColor3 = "Text"})               
            end
            
            Textbox.Input = Items["Input"]

            function Textbox:Get()
                return Textbox.Value
            end

            function Textbox:SetVisibility(Bool)
                Items["Textbox"].Instance.Visible = Bool
            end

            function Textbox:RefreshPosition(Bool)
                if Bool then
                    Items["Background"]:Tween(TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Position = UDim2New(0, 0, 0, 0)})
                else
                    Items["Background"].Instance.Position = UDim2New(0, 30, 0, 0)
                end
            end

            function Textbox:Set(Value)
                if Textbox.Numeric then
                    if (not tonumber(Value)) and StringLen(tostring(Value)) > 0 then
                        Value = Textbox.Value
                    end
                end

                Textbox.Value = Value
                Items["Input"].Instance.Text = Value
                Library.Flags[Textbox.Flag] = Value

                if Textbox.Callback then
                    Library:SafeCall(Textbox.Callback, Value)
                end
            end

            if Textbox.Finished then 
                Items["Input"]:Connect("FocusLost", function(PressedEnterQuestionMark)
                    if PressedEnterQuestionMark then
                        Textbox:Set(Items["Input"].Instance.Text)
                    end
                end)
            else
                Library:Connect(Items["Input"].Instance:GetPropertyChangedSignal("Text"), function()
                    Textbox:Set(Items["Input"].Instance.Text)
                end)
            end

            if Textbox.Default then
                Textbox:Set(Textbox.Default)
            end

            Library.SetFlags[Textbox.Flag] = function(Value)
                Textbox:Set(Value)
            end

            Library:AddTooltip(Items["Textbox"], Data.Tooltip)

            Textbox.Section.Elements[#Textbox.Section.Elements+1] = Textbox
            return Textbox
        end

        Library.Sections.Listbox = function(self, Data)
            -- basically just dropdowns so i jsut copied dropdowns
            Data = Data or { }

            local Dropdown = {
                Window = self.Window,
                Page = self.Page,
                Section = self,

                Flag = Data.Flag or Data.flag or Library:NextFlag(),
                Items = Data.Items or Data.items or { "One", "Two", "Three" },
                Default = Data.Default or Data.default or nil,
                Callback = Data.Callback or Data.callback or function() end,
                Size = Data.Size or Data.size or 125,
                Multi = Data.Multi or Data.multi or false,

                Value = { },
                Options = { },
                IsOpen = false
            }

            local Items = { } do 
                Items["Listbox"] = Instances:Create("Frame", {
                    Parent = Dropdown.Section.Items["Content"].Instance,
                    Name = "\0",
                    BackgroundTransparency = 1,
                    Size = UDim2New(1, 0, 0, Dropdown.Size),
                    BorderColor3 = FromRGB(0, 0, 0),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })
                
                Items["Search"] = Instances:Create("TextBox", {
                    Parent = Items["Listbox"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    CursorPosition = -1,
                    TextColor3 = FromRGB(240, 240, 240),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = "",
                    ZIndex = 2,
                    Size = UDim2New(1, 0, 0, 30),
                    BorderSizePixel = 0,
                    PlaceholderColor3 = FromRGB(185, 185, 185),
                    TextXAlignment = Enum.TextXAlignment.Left,
                    PlaceholderText = "Search..",
                    TextSize = Library.TextSize.Normal,
                    BackgroundColor3 = FromRGB(27, 26, 29)
                })  Items["Search"]:AddToTheme({TextColor3 = "Text", BackgroundColor3 = "Element"})
                
                Instances:Create("UICorner", {
                    Parent = Items["Search"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 10)
                })
                
                Instances:Create("UIPadding", {
                    Parent = Items["Search"].Instance,
                    Name = "\0",
                    PaddingTop = UDimNew(0, 4),
                    PaddingLeft = UDimNew(0, 8)
                })

                Items["Background"] = Instances:Create("Frame", {
                    Parent = Items["Listbox"].Instance,
                    Name = "\0",
                    Active = true,
                    Size = UDim2New(1, 0, 1, -30),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Position = UDim2New(0, 0, 0, 30),
                    BackgroundColor3 = FromRGB(27, 26, 29),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                })  Items["Background"]:AddToTheme({BackgroundColor3 = "Element"})
                
                Items["Holder"] = Instances:Create("ScrollingFrame", {
                    Parent = Items["Background"].Instance,
                    Name = "\0",
                    ScrollBarImageColor3 = FromRGB(0, 0, 0),
                    Active = true,
                    AutomaticCanvasSize = Enum.AutomaticSize.Y,
                    ScrollBarThickness = IsMobile and 5 or 3,
                    Size = UDim2New(1, -4, 1, -8),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Position = UDim2New(0, 0, 0, 4),
                    BackgroundColor3 = FromRGB(27, 26, 29),
                    ZIndex = 2,
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    CanvasSize = UDim2New(0, 0, 0, 0)
                })  Items["Holder"]:AddToTheme({ScrollBarImageColor3 = "Accent"})
                
                Instances:Create("UICorner", {
                    Parent = Items["Background"].Instance,
                    Name = "\0",
                    CornerRadius = UDimNew(0, 10)
                })
                
                Instances:Create("UIListLayout", {
                    Parent = Items["Holder"].Instance,
                    Name = "\0",
                    Padding = UDimNew(0, 4),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })
                
                Instances:Create("UIPadding", {
                    Parent = Items["Holder"].Instance,
                    Name = "\0",
                    PaddingTop = UDimNew(0, 8),
                    PaddingBottom = UDimNew(0, 8),
                    PaddingRight = UDimNew(0, 12),
                    PaddingLeft = UDimNew(0, 8)
                })      
                
                Items["_"] = Instances:Create("Frame", {
                    Parent = Items["Listbox"].Instance,
                    Name = "\0",
                    Size = UDim2New(1, 0, 0, 10),
                    Position = UDim2New(0, 0, 0, 25),
                    BorderColor3 = FromRGB(0, 0, 0),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(27, 26, 29)
                })  Items["_"]:AddToTheme({BackgroundColor3 = "Element"})

                Instances:Create("Frame", {
                    Parent = Items["_"].Instance,
                    Name = "\0",
                    Size = UDim2New(1, 0, 0, 1),
                    Position = UDim2New(0, 0, 1, -3),
                    AnchorPoint = Vector2New(0, 1),
                    BorderColor3 = FromRGB(0, 0, 0),
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(27, 26, 29),
                }):AddToTheme({BackgroundColor3 = "Outline"})
            end

            function Dropdown:Get()
                return Dropdown.Value
            end

            function Dropdown:SetVisibility(Bool)
                Items["Listbox"].Instance.Visible = Bool
            end

            function Dropdown:RefreshPosition(Bool)
                if Bool then
                    Items["Background"]:Tween(TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Position = UDim2New(0, 0, 0, 30)})
                    Items["Search"]:Tween(TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Position = UDim2New(0, 0, 0, 0)})
                    Items["_"]:Tween(TweenInfo.new(1, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Position = UDim2New(0, 0, 0, 25)})
                else
                    Items["Background"].Instance.Position = UDim2New(0, 30, 0, 30)
                    Items["Search"].Instance.Position = UDim2New(0, 30, 0, 0)
                    Items["_"].Instance.Position = UDim2New(0, 30, 0, 25)
                end
            end

            function Dropdown:Set(Option)
                if Dropdown.Multi then 
                    if type(Option) ~= "table" then 
                        return
                    end

                    Dropdown.Value = Option
                    Library.Flags[Dropdown.Flag] = Option

                    for Index, Value in Option do
                        local OptionData = Dropdown.Options[Value]
                        
                        if not OptionData then
                            continue
                        end

                        OptionData.Selected = true 
                        OptionData:Toggle("Active")
                    end
                else
                    if not Dropdown.Options[Option] then
                        return
                    end

                    local OptionData = Dropdown.Options[Option]

                    Dropdown.Value = Option
                    Library.Flags[Dropdown.Flag] = Option

                    for Index, Value in Dropdown.Options do
                        if Value ~= OptionData then
                            Value.Selected = false 
                            Value:Toggle("Inactive")
                        else
                            Value.Selected = true 
                            Value:Toggle("Active")
                        end
                    end
                end

                if Dropdown.Callback then   
                    Library:SafeCall(Dropdown.Callback, Dropdown.Value)
                end
            end

            function Dropdown:Add(Option)
                local OptionButton = Instances:Create("TextButton", {
                    Parent = Items["Holder"].Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(0, 0, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    BackgroundTransparency = 1,
                    Size = UDim2New(1, 0, 0, 20),
                    BorderSizePixel = 0,
                    ZIndex = 2,
                    TextSize = Library.TextSize.Normal,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })
                
                local OptionAccent = Instances:Create("Frame", {
                    Parent = OptionButton.Instance,
                    Name = "\0",
                    BorderColor3 = FromRGB(0, 0, 0),
                    AnchorPoint = Vector2New(0, 0.5),
                    BackgroundTransparency = 1,
                    ZIndex = 2,
                    Position = UDim2New(0, 0, 0.5, 0),
                    Size = UDim2New(0, 6, 0, 6),
                    BorderSizePixel = 0,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  --OptionAccent:AddToTheme({BackgroundColor3 = "Accent"})
                
                Instances:Create("UIGradient", {
                    Parent = OptionAccent.Instance,
                    Name = "\0",
                    Enabled = true,
                    Rotation = -115,
                    Color = RGBSequence{RGBSequenceKeypoint(0, FromRGB(255, 255, 255)), RGBSequenceKeypoint(1, FromRGB(143, 143, 143))}
                }):AddToTheme({Color = function()
                    return RGBSequence{RGBSequenceKeypoint(0, Library.Theme.Accent), RGBSequenceKeypoint(1, Library.Theme.AccentGradient)}
                end})
                
                Instances:Create("UICorner", {
                    Parent = OptionAccent.Instance,
                    Name = "\0"
                })
                
                local OptionText = Instances:Create("TextLabel", {
                    Parent = OptionButton.Instance,
                    Name = "\0",
                    FontFace = Library.Font,
                    TextColor3 = FromRGB(255, 255, 255),
                    TextTransparency = 0.30000001192092896,
                    Text = Option,
                    Size = UDim2New(0, 0, 0, 15),
                    AnchorPoint = Vector2New(0, 0.5),
                    BorderSizePixel = 0,
                    ZIndex = 2,
                    BackgroundTransparency = 1,
                    Position = UDim2New(0, 0, 0.5, 0),
                    BorderColor3 = FromRGB(0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.X,
                    TextSize = Library.TextSize.Normal,
                    BackgroundColor3 = FromRGB(255, 255, 255)
                })  OptionText:AddToTheme({TextColor3 = "Text"})
                
                local OptionData = {
                    Button = OptionButton,
                    Name = Option,
                    OptionText = OptionText,
                    IsSearching = false,
                    OptionAccent = OptionAccent,
                    Selected = false
                }
                
                function OptionData:Toggle(Value)
                    if Value == "Active" then
                        OptionText:Tween(nil, {TextTransparency = 0, Position = UDim2New(0, 15, 0.5, 0)})
                        OptionAccent:Tween(nil, {BackgroundTransparency = 0})
                    else
                        OptionText:Tween(nil, {TextTransparency = 0.3, Position = UDim2New(0, 0, 0.5, 0)})
                        OptionAccent:Tween(nil, {BackgroundTransparency = 1})
                    end
                end

                function OptionData:Search(Bool)
                    Library:Thread(function()
                        if Bool then 
                            OptionData.IsSearching = true
                            OptionText:Tween(TweenInfo.new(0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {TextTransparency = 1})
                            task.wait(0.08)
                            OptionButton:Tween(TweenInfo.new(0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Size = UDim2New(1, 0, 0, 0)})
                            
                            if OptionData.Selected then 
                                OptionAccent:Tween(TweenInfo.new(0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {BackgroundTransparency = 1})
                            end
                        else
                            OptionData.IsSearching = false
                            OptionText:Tween(TweenInfo.new(0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {TextTransparency = OptionData.Selected and 0 or 0.3})
                            task.wait(0.08)
                            OptionButton:Tween(TweenInfo.new(0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Size = UDim2New(1, 0, 0, 20)})
                            
                            if OptionData.Selected then 
                                OptionAccent:Tween(TweenInfo.new(0.5, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {BackgroundTransparency = 0})
                            end
                        end
                    end)
                end

                function OptionData:Set()
                    OptionData.Selected = not OptionData.Selected

                    if Dropdown.Multi then 
                        local Index = TableFind(Dropdown.Value, OptionData.Name)

                        if Index then 
                            TableRemove(Dropdown.Value, Index)
                        else
                            TableInsert(Dropdown.Value, OptionData.Name)
                        end

                        OptionData:Toggle(Index and "Inactive" or "Active")

                        Library.Flags[Dropdown.Flag] = Dropdown.Value
                    else
                        if OptionData.Selected then 
                            Dropdown.Value = OptionData.Name
                            Library.Flags[Dropdown.Flag] = OptionData.Name

                            OptionData.Selected = true
                            OptionData:Toggle("Active")

                            for Index, Value in Dropdown.Options do 
                                if Value ~= OptionData and not Value.IsSearching then
                                    Value.Selected = false 
                                    Value:Toggle("Inactive")
                                end
                            end
                        else
                            Dropdown.Value = nil
                            Library.Flags[Dropdown.Flag] = nil

                            OptionData.Selected = false
                            OptionData:Toggle("Inactive")
                        end
                    end

                    if Dropdown.Callback then
                        Library:SafeCall(Dropdown.Callback, Dropdown.Value)
                    end
                end

                Library:TapConnect(OptionData.Button, function()
                    OptionData:Set()
                end)

                Dropdown.Options[OptionData.Name] = OptionData
                return OptionData
            end

            function Dropdown:Remove(Option)
                if Dropdown.Options[Option] then
                    Dropdown.Options[Option].Button:Clean()
                    Dropdown.Options[Option] = nil
                end
            end

            function Dropdown:Refresh(List)
                for Index, Value in Dropdown.Options do 
                    Dropdown:Remove(Value.Name)
                end

                for Index, Value in List do 
                    Dropdown:Add(Value)
                end
            end

            Library:Connect(Items["Search"].Instance:GetPropertyChangedSignal("Text"), function()
                Library:Thread(function()
                    for Index, Value in Dropdown.Options do
                        local InputText = Items["Search"].Instance.Text
                        if InputText ~= "" then
                            if StringFind(StringLower(Value.Name), Library:EscapePattern(StringLower(InputText))) then
                                Value.Button.Instance.Visible = true
                                Value:Search(false)
                            else
                                Value:Search(true)
                                Value.Button.Instance.Visible = false
                            end
                        else
                            Value:Search(false)
                            Value.Button.Instance.Visible = true
                        end
                    end
                end)
            end)


            for Index, Value in Dropdown.Items do 
                Dropdown:Add(Value)
            end

            if Dropdown.Default then 
                Dropdown:Set(Dropdown.Default)
            end

            Library.SetFlags[Dropdown.Flag] = function(Value)
                Dropdown:Set(Value)
            end

            Dropdown.Section.Elements[#Dropdown.Section.Elements+1] = Dropdown
            return Dropdown
        end
    end


     Library.CreateUiPage = function(self, Window)
        local Page = Window:Page({Name = "UI", Icon = "https://i.postimg.cc/KYFvMNsW/Bez-imeni-1.png"})

        local AccentColorpicker
        local AccentGradientColorpicker
        local InterfaceColorpicker
        local UseImage
        local ImageUrlInput
        local ApplyBackgroundFunc

        local ThemeOrder = {
    "Preset", "Midnight", "Ocean", "Rose", "Mono", "Ember",
    "Amethyst", "Emerald", "Crimson", "Sakura", "Cyber",
    "Arctic", "Toxic", "Sunset", "Coffee", "Void",
    "Lavender", "Gold", "Matrix", "Blood", "Aqua",
    "Grape", "Steel", "Peach", "Nebula", "Mint"
}

        -- ==================== THEME PRESETS ====================
        --   ["Colette"] = {
        --       Url = "https://...jpg",
        --       ["Background 2"] = FromRGB(9, 9, 11),
        --       ["Background"] = FromRGB(15, 15, 17),
        --       ["Section Background 2"] = FromRGB(24, 24, 27),
        --       ["Section Background"] = FromRGB(19, 19, 22),
        --       ["Section Top"] = FromRGB(28, 28, 31),
        --       ["Element"] = FromRGB(33, 33, 37),
        --       ["Outline"] = FromRGB(44, 44, 48),
        --       ["Text"] = FromRGB(244, 244, 245),
        --   },
        -- background presets: any keys may be given, or Scheme = "Rose", or Interface = FromRGB(...)
        local ThemePresets = {
            ["None"]       = { Url = "" },
            ["Komaru"]     = {
                Url = "https://i.pinimg.com/736x/45/54/22/455422b179773ef4d869da5f045c0a87.jpg",
                ["AccentGradient"] = FromRGB(251, 146, 190),
                ["Accent"] = FromRGB(244, 63, 118),
                ["Background 2"] = FromRGB(16, 8, 12),
                ["Background"] = FromRGB(22, 13, 18),
                ["Section Background 2"] = FromRGB(32, 19, 26),
                ["Section Background"] = FromRGB(27, 16, 22),
                ["Section Top"] = FromRGB(38, 22, 30),
                ["Element"] = FromRGB(45, 27, 36),
                ["Outline"] = FromRGB(58, 36, 46),
                ["Text"] = FromRGB(247, 235, 241),
            },
            ["Colette"]    = {
                Url = "https://wimg.rule34.xxx//samples/2118/sample_51a5204c1e81bddee13b7917bf9a2dab.jpg?12937938",
                ["AccentGradient"] = FromRGB(254, 202, 182),
                ["Accent"] = FromRGB(251, 146, 120),
                ["Background 2"] = FromRGB(17, 11, 9),
                ["Background"] = FromRGB(24, 16, 13),
                ["Section Background 2"] = FromRGB(37, 25, 20),
                ["Section Background"] = FromRGB(31, 21, 17),
                ["Section Top"] = FromRGB(43, 29, 24),
                ["Element"] = FromRGB(51, 35, 29),
                ["Outline"] = FromRGB(69, 47, 39),
                ["Text"] = FromRGB(252, 240, 234),
            },
            ["Cool Cat"]   = {
                Url = "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQSJC4BF9BZKrLhTM1CfGXq99AmAa5LUa5xSF3fB9Iv--C4Y7_JsCfU8WM5&s=10",
                ["AccentGradient"] = FromRGB(94, 234, 212),
                ["Accent"] = FromRGB(20, 184, 166),
                ["Background 2"] = FromRGB(6, 14, 18),
                ["Background"] = FromRGB(10, 20, 26),
                ["Section Background 2"] = FromRGB(17, 30, 37),
                ["Section Background"] = FromRGB(13, 25, 31),
                ["Section Top"] = FromRGB(19, 34, 42),
                ["Element"] = FromRGB(24, 42, 50),
                ["Outline"] = FromRGB(32, 52, 60),
                ["Text"] = FromRGB(226, 244, 245),
            },
            ["Manul"]      = {
                Url = "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT7DUQIPkF7LEDBmIwTvsnAqy0-x3HqnWOGtFqeuj-43VaTxs7vutkEJHct&s=10",
                ["AccentGradient"] = FromRGB(231, 196, 155),
                ["Accent"] = FromRGB(193, 138, 89),
                ["Background 2"] = FromRGB(14, 11, 8),
                ["Background"] = FromRGB(20, 16, 12),
                ["Section Background 2"] = FromRGB(31, 25, 19),
                ["Section Background"] = FromRGB(26, 21, 16),
                ["Section Top"] = FromRGB(36, 29, 22),
                ["Element"] = FromRGB(44, 35, 27),
                ["Outline"] = FromRGB(58, 47, 36),
                ["Text"] = FromRGB(245, 238, 229),
            },
            ["Kimono girl"]     = {
                Url = "https://steamcdn-a.akamaihd.net/steamcommunity/public/images/items/1148510/4c6bd678919010d9f7cd7fd691eec647ce972634.jpg",
                ["AccentGradient"] = FromRGB(248, 113, 113),
                ["Accent"] = FromRGB(220, 38, 38),
                ["Background 2"] = FromRGB(16, 7, 7),
                ["Background"] = FromRGB(23, 11, 11),
                ["Section Background 2"] = FromRGB(35, 17, 17),
                ["Section Background"] = FromRGB(30, 14, 14),
                ["Section Top"] = FromRGB(41, 20, 20),
                ["Element"] = FromRGB(49, 24, 24),
                ["Outline"] = FromRGB(66, 33, 33),
                ["Text"] = FromRGB(247, 233, 233),
            },
            ["Pink Forest"]    = {
                Url = "https://steamcdn-a.akamaihd.net/steamcommunity/public/images/items/592660/08b604ae36bf422340ece2500abe06f74db32d21.jpg",
                ["AccentGradient"] = FromRGB(252, 190, 222),
                ["Accent"] = FromRGB(236, 110, 173),
                ["Background 2"] = FromRGB(18, 12, 16),
                ["Background"] = FromRGB(25, 17, 22),
                ["Section Background 2"] = FromRGB(38, 26, 33),
                ["Section Background"] = FromRGB(32, 22, 28),
                ["Section Top"] = FromRGB(44, 30, 39),
                ["Element"] = FromRGB(53, 36, 46),
                ["Outline"] = FromRGB(70, 48, 61),
                ["Text"] = FromRGB(250, 238, 245),
            },
            ["Cherry blossom"] = {
                Url = "https://steamcdn-a.akamaihd.net/steamcommunity/public/images/items/1451160/b62b4c80386fcfe43305119da5a175cd60c762ef.jpg",
                ["AccentGradient"] = FromRGB(252, 190, 222),
                ["Accent"] = FromRGB(236, 110, 173),
                ["Background 2"] = FromRGB(18, 12, 16),
                ["Background"] = FromRGB(25, 17, 22),
                ["Section Background 2"] = FromRGB(38, 26, 33),
                ["Section Background"] = FromRGB(32, 22, 28),
                ["Section Top"] = FromRGB(44, 30, 39),
                ["Element"] = FromRGB(53, 36, 46),
                ["Outline"] = FromRGB(70, 48, 61),
                ["Text"] = FromRGB(250, 238, 245),
            },
            ["Sky 2"]   = {
                Url = "https://steamcdn-a.akamaihd.net/steamcommunity/public/images/items/251410/a19ecc90dd9ba74cc4f2555309494bad7f181b36.jpg",
                ["AccentGradient"] = FromRGB(224, 242, 254),
                ["Accent"] = FromRGB(125, 211, 252),
                ["Background 2"] = FromRGB(10, 14, 18),
                ["Background"] = FromRGB(15, 20, 26),
                ["Section Background 2"] = FromRGB(24, 31, 40),
                ["Section Background"] = FromRGB(20, 26, 34),
                ["Section Top"] = FromRGB(28, 36, 47),
                ["Element"] = FromRGB(34, 43, 56),
                ["Outline"] = FromRGB(46, 58, 74),
                ["Text"] = FromRGB(238, 246, 252),
            },
            ["Meteor Shower"]      = {
                Url = "https://steamcdn-a.akamaihd.net/steamcommunity/public/images/items/386480/119a5e4828facc5f55a992cb27d4a4b25dd57241.jpg",
                ["AccentGradient"] = FromRGB(129, 140, 248),
                ["Accent"] = FromRGB(99, 102, 241),
                ["Background 2"] = FromRGB(7, 8, 14),
                ["Background"] = FromRGB(12, 13, 22),
                ["Section Background 2"] = FromRGB(20, 22, 34),
                ["Section Background"] = FromRGB(16, 17, 28),
                ["Section Top"] = FromRGB(23, 25, 38),
                ["Element"] = FromRGB(28, 30, 45),
                ["Outline"] = FromRGB(38, 41, 58),
                ["Text"] = FromRGB(233, 236, 245),
            },
            ["hellolady09"]      = {
                Url = "https://steamcdn-a.akamaihd.net/steamcommunity/public/images/items/783120/af467105962854ada8e20e5d76e5fdf3080c3a15.jpg",
                ["AccentGradient"] = FromRGB(216, 206, 255),
                ["Accent"] = FromRGB(167, 139, 250),
                ["Background 2"] = FromRGB(12, 10, 18),
                ["Background"] = FromRGB(18, 15, 26),
                ["Section Background 2"] = FromRGB(28, 24, 40),
                ["Section Background"] = FromRGB(23, 20, 34),
                ["Section Top"] = FromRGB(33, 28, 47),
                ["Element"] = FromRGB(39, 34, 56),
                ["Outline"] = FromRGB(53, 46, 74),
                ["Text"] = FromRGB(240, 237, 250),
            },
            ["waiter"]     = {
                Url = "https://steamcdn-a.akamaihd.net/steamcommunity/public/images/items/1740000/836c12da5ed7086e3aa23be74b8f7dfd021ee3cd.jpg",
                ["AccentGradient"] = FromRGB(212, 212, 216),
                ["Accent"] = FromRGB(161, 161, 170),
                ["Background 2"] = FromRGB(9, 9, 11),
                ["Background"] = FromRGB(15, 15, 17),
                ["Section Background 2"] = FromRGB(24, 24, 27),
                ["Section Background"] = FromRGB(19, 19, 22),
                ["Section Top"] = FromRGB(28, 28, 31),
                ["Element"] = FromRGB(33, 33, 37),
                ["Outline"] = FromRGB(44, 44, 48),
                ["Text"] = FromRGB(244, 244, 245),
            },
            ["Violet space!"]    = {
                Url = "https://steamcdn-a.akamaihd.net/steamcommunity/public/images/items/683830/814ae91d5b72ed0ab13abfd7bedc1d1eb759101a.jpg",
                ["AccentGradient"] = FromRGB(216, 160, 255),
                ["Accent"] = FromRGB(168, 85, 247),
                ["Background 2"] = FromRGB(13, 8, 18),
                ["Background"] = FromRGB(19, 12, 26),
                ["Section Background 2"] = FromRGB(30, 20, 40),
                ["Section Background"] = FromRGB(25, 16, 34),
                ["Section Top"] = FromRGB(35, 23, 47),
                ["Element"] = FromRGB(42, 28, 56),
                ["Outline"] = FromRGB(56, 38, 74),
                ["Text"] = FromRGB(240, 235, 248),
            },
            ["Cloudy Sky"]   = {
                Url = "https://steamcdn-a.akamaihd.net/steamcommunity/public/images/items/963690/16e8267f1d5da51ed0eb24f46184f44fc4338541.jpg",
                ["AccentGradient"] = FromRGB(148, 163, 184),
                ["Accent"] = FromRGB(100, 116, 139),
                ["Background 2"] = FromRGB(10, 12, 15),
                ["Background"] = FromRGB(15, 18, 22),
                ["Section Background 2"] = FromRGB(24, 28, 35),
                ["Section Background"] = FromRGB(20, 24, 29),
                ["Section Top"] = FromRGB(28, 33, 41),
                ["Element"] = FromRGB(34, 40, 49),
                ["Outline"] = FromRGB(46, 54, 66),
                ["Text"] = FromRGB(241, 245, 249),
            },
            ["Maid"]      = {
                Url = "https://steamcdn-a.akamaihd.net/steamcommunity/public/images/items/1148510/c71963b9fba8b79bc480e363d16f9faac5f44445.jpg",
                ["AccentGradient"] = FromRGB(196, 181, 253),
                ["Accent"] = FromRGB(139, 92, 246),
                ["Background 2"] = FromRGB(11, 7, 20),
                ["Background"] = FromRGB(16, 11, 29),
                ["Section Background 2"] = FromRGB(25, 18, 45),
                ["Section Background"] = FromRGB(21, 15, 38),
                ["Section Top"] = FromRGB(29, 21, 52),
                ["Element"] = FromRGB(35, 25, 63),
                ["Outline"] = FromRGB(48, 34, 84),
                ["Text"] = FromRGB(238, 234, 250),
            },
            ["暗泽之上，荼蘼盛开"]     = {
                Url = "https://steamcdn-a.akamaihd.net/steamcommunity/public/images/items/645690/06e52a6057125c91e4d88fd00e1f486bdee9a654.jpg",
                ["AccentGradient"] = FromRGB(160, 160, 160),
                ["Accent"] = FromRGB(255, 255, 255),
                ["Background 2"] = FromRGB(0, 0, 0),
                ["Background"] = FromRGB(6, 6, 6),
                ["Section Background 2"] = FromRGB(14, 14, 14),
                ["Section Background"] = FromRGB(10, 10, 10),
                ["Section Top"] = FromRGB(18, 18, 18),
                ["Element"] = FromRGB(24, 24, 24),
                ["Outline"] = FromRGB(40, 40, 40),
                ["Text"] = FromRGB(250, 250, 250),
            },
            ["Kama"]    = {
                Url = "https://steamcdn-a.akamaihd.net/steamcommunity/public/images/items/574310/3ef665fb33673b4dd67dbe6395f7841534cc6500.jpg",
                ["AccentGradient"] = FromRGB(196, 181, 253),
                ["Accent"] = FromRGB(139, 92, 246),
                ["Background 2"] = FromRGB(11, 7, 20),
                ["Background"] = FromRGB(16, 11, 29),
                ["Section Background 2"] = FromRGB(25, 18, 45),
                ["Section Background"] = FromRGB(21, 15, 38),
                ["Section Top"] = FromRGB(29, 21, 52),
                ["Element"] = FromRGB(35, 25, 63),
                ["Outline"] = FromRGB(48, 34, 84),
                ["Text"] = FromRGB(238, 234, 250),
            },
            ["Twilight Forest"]   = {
                Url = "https://steamcdn-a.akamaihd.net/steamcommunity/public/images/items/359940/38501ffcc231fb7a519c6d7a531cada4edcc42ed.jpg",
                ["AccentGradient"] = FromRGB(244, 114, 182),
                ["Accent"] = FromRGB(129, 80, 240),
                ["Background 2"] = FromRGB(9, 8, 20),
                ["Background"] = FromRGB(14, 12, 29),
                ["Section Background 2"] = FromRGB(22, 19, 45),
                ["Section Background"] = FromRGB(18, 16, 38),
                ["Section Top"] = FromRGB(26, 22, 52),
                ["Element"] = FromRGB(31, 27, 63),
                ["Outline"] = FromRGB(43, 37, 84),
                ["Text"] = FromRGB(236, 234, 252),
            },
            ["Omensight's Voden"]      = {
                Url = "https://steamcdn-a.akamaihd.net/steamcommunity/public/images/items/455820/035b78eff6f984ec077bf01c8a7bbc12629eed72.jpg",
                ["AccentGradient"] = FromRGB(253, 186, 116),
                ["Accent"] = FromRGB(249, 115, 22),
                ["Background 2"] = FromRGB(14, 10, 8),
                ["Background"] = FromRGB(20, 15, 12),
                ["Section Background 2"] = FromRGB(30, 23, 18),
                ["Section Background"] = FromRGB(25, 19, 15),
                ["Section Top"] = FromRGB(36, 27, 21),
                ["Element"] = FromRGB(43, 32, 25),
                ["Outline"] = FromRGB(56, 42, 33),
                ["Text"] = FromRGB(245, 240, 235),
            },
            ["xuemei background"]      = {
                Url = "https://steamcdn-a.akamaihd.net/steamcommunity/public/images/items/1138080/5c5fe7fb30ef98ebb3fe5a333f985056f668f5fd.jpg",
                ["AccentGradient"] = FromRGB(224, 242, 254),
                ["Accent"] = FromRGB(125, 211, 252),
                ["Background 2"] = FromRGB(10, 14, 18),
                ["Background"] = FromRGB(15, 20, 26),
                ["Section Background 2"] = FromRGB(24, 31, 40),
                ["Section Background"] = FromRGB(20, 26, 34),
                ["Section Top"] = FromRGB(28, 36, 47),
                ["Element"] = FromRGB(34, 43, 56),
                ["Outline"] = FromRGB(46, 58, 74),
                ["Text"] = FromRGB(238, 246, 252),
            },
            ["Red Moon Rising"] = {
                Url = "https://steamcdn-a.akamaihd.net/steamcommunity/public/images/items/485630/100bfd0fb764b30751b39e2b7b1e0bc1aa5f8792.jpg",
                ["AccentGradient"] = FromRGB(239, 68, 84),
                ["Accent"] = FromRGB(185, 28, 40),
                ["Background 2"] = FromRGB(12, 3, 4),
                ["Background"] = FromRGB(18, 6, 7),
                ["Section Background 2"] = FromRGB(28, 10, 12),
                ["Section Background"] = FromRGB(24, 8, 10),
                ["Section Top"] = FromRGB(33, 12, 14),
                ["Element"] = FromRGB(40, 15, 18),
                ["Outline"] = FromRGB(56, 21, 25),
                ["Text"] = FromRGB(245, 225, 227),
            },
            ["The Dimension"]   = {
                Url = "https://steamcdn-a.akamaihd.net/steamcommunity/public/images/items/454230/a4eb017fae148680b9e48a39ac857e34ddf0cc68.jpg",
                ["AccentGradient"] = FromRGB(34, 211, 238),
                ["Accent"] = FromRGB(232, 62, 168),
                ["Background 2"] = FromRGB(10, 7, 16),
                ["Background"] = FromRGB(15, 11, 24),
                ["Section Background 2"] = FromRGB(24, 17, 37),
                ["Section Background"] = FromRGB(20, 14, 31),
                ["Section Top"] = FromRGB(28, 20, 43),
                ["Element"] = FromRGB(34, 24, 52),
                ["Outline"] = FromRGB(46, 32, 69),
                ["Text"] = FromRGB(240, 236, 250),
            },
            ["Space clouds"]      = {
                Url = "https://steamcdn-a.akamaihd.net/steamcommunity/public/images/items/469890/efe44b17b3c844055387e904a558a1801b4288b9.jpg",
                ["AccentGradient"] = FromRGB(244, 114, 182),
                ["Accent"] = FromRGB(129, 80, 240),
                ["Background 2"] = FromRGB(9, 8, 20),
                ["Background"] = FromRGB(14, 12, 29),
                ["Section Background 2"] = FromRGB(22, 19, 45),
                ["Section Background"] = FromRGB(18, 16, 38),
                ["Section Top"] = FromRGB(26, 22, 52),
                ["Element"] = FromRGB(31, 27, 63),
                ["Outline"] = FromRGB(43, 37, 84),
                ["Text"] = FromRGB(236, 234, 252),
            },
            ["Idol"]      = {
                Url = "https://steamcdn-a.akamaihd.net/steamcommunity/public/images/items/1328530/71ed3e4f9b0bbf7a01fd1a9c864a2081a3ef0e5c.jpg",
                ["AccentGradient"] = FromRGB(253, 186, 116),
                ["Accent"] = FromRGB(251, 113, 133),
                ["Background 2"] = FromRGB(16, 9, 7),
                ["Background"] = FromRGB(23, 14, 11),
                ["Section Background 2"] = FromRGB(35, 22, 17),
                ["Section Background"] = FromRGB(30, 18, 14),
                ["Section Top"] = FromRGB(41, 25, 20),
                ["Element"] = FromRGB(49, 30, 24),
                ["Outline"] = FromRGB(66, 41, 32),
                ["Text"] = FromRGB(250, 238, 232),
            },
            ["Shunsetsuhen"]     = {
                Url = "https://steamcdn-a.akamaihd.net/steamcommunity/public/images/items/1031480/2f34e01a7188eb567595e0f2938d84650db50904.jpg",
                ["AccentGradient"] = FromRGB(216, 206, 255),
                ["Accent"] = FromRGB(167, 139, 250),
                ["Background 2"] = FromRGB(12, 10, 18),
                ["Background"] = FromRGB(18, 15, 26),
                ["Section Background 2"] = FromRGB(28, 24, 40),
                ["Section Background"] = FromRGB(23, 20, 34),
                ["Section Top"] = FromRGB(33, 28, 47),
                ["Element"] = FromRGB(39, 34, 56),
                ["Outline"] = FromRGB(53, 46, 74),
                ["Text"] = FromRGB(240, 237, 250),
            },
            ["Draetheus V"]    = {
                Url = "https://steamcdn-a.akamaihd.net/steamcommunity/public/images/items/277430/8180d4ba76bb9eefccd9ccad5b4c4dd1228ba302.jpg",
                ["AccentGradient"] = FromRGB(217, 249, 157),
                ["Accent"] = FromRGB(163, 230, 53),
                ["Background 2"] = FromRGB(9, 13, 5),
                ["Background"] = FromRGB(14, 19, 8),
                ["Section Background 2"] = FromRGB(22, 30, 13),
                ["Section Background"] = FromRGB(18, 25, 11),
                ["Section Top"] = FromRGB(26, 35, 16),
                ["Element"] = FromRGB(31, 42, 19),
                ["Outline"] = FromRGB(42, 56, 26),
                ["Text"] = FromRGB(238, 247, 228),
            },
            ["Rest my Hero"]   = {
                Url = "https://steamcdn-a.akamaihd.net/steamcommunity/public/images/items/1054050/e77a2dfc806e924ca9ac8adf5d45c497d6d19c92.jpg",
                ["AccentGradient"] = FromRGB(253, 224, 71),
                ["Accent"] = FromRGB(234, 179, 8),
                ["Background 2"] = FromRGB(15, 12, 5),
                ["Background"] = FromRGB(21, 17, 8),
                ["Section Background 2"] = FromRGB(32, 26, 13),
                ["Section Background"] = FromRGB(27, 22, 11),
                ["Section Top"] = FromRGB(38, 31, 16),
                ["Element"] = FromRGB(45, 37, 19),
                ["Outline"] = FromRGB(61, 50, 26),
                ["Text"] = FromRGB(250, 244, 228),
            },
            ["Shy"]      = {
                Url = "https://steamcdn-a.akamaihd.net/steamcommunity/public/images/items/1740000/b3bc5a3202bb4519e3fc7091c1cd6b46b52dec08.jpg",
                ["AccentGradient"] = FromRGB(254, 202, 182),
                ["Accent"] = FromRGB(251, 146, 120),
                ["Background 2"] = FromRGB(17, 11, 9),
                ["Background"] = FromRGB(24, 16, 13),
                ["Section Background 2"] = FromRGB(37, 25, 20),
                ["Section Background"] = FromRGB(31, 21, 17),
                ["Section Top"] = FromRGB(43, 29, 24),
                ["Element"] = FromRGB(51, 35, 29),
                ["Outline"] = FromRGB(69, 47, 39),
                ["Text"] = FromRGB(252, 240, 234),
            },
            ["Artistic Maiden"]     = {
                Url = "https://steamcdn-a.akamaihd.net/steamcommunity/public/images/items/685680/1d56ee485ec1d347a6122353a76baec76d05bf4e.jpg",
                ["AccentGradient"] = FromRGB(167, 243, 208),
                ["Accent"] = FromRGB(52, 211, 153),
                ["Background 2"] = FromRGB(7, 14, 12),
                ["Background"] = FromRGB(11, 20, 17),
                ["Section Background 2"] = FromRGB(18, 31, 27),
                ["Section Background"] = FromRGB(15, 26, 22),
                ["Section Top"] = FromRGB(21, 36, 31),
                ["Element"] = FromRGB(26, 44, 38),
                ["Outline"] = FromRGB(35, 58, 50),
                ["Text"] = FromRGB(232, 250, 243),
            },
            ["Stellar"]    = {
                Url = "https://steamcdn-a.akamaihd.net/steamcommunity/public/images/items/374050/176e2db29a385b70d31dddca063556ef1111ec02.jpg",
                ["AccentGradient"] = FromRGB(129, 140, 248),
                ["Accent"] = FromRGB(99, 102, 241),
                ["Background 2"] = FromRGB(7, 8, 14),
                ["Background"] = FromRGB(12, 13, 22),
                ["Section Background 2"] = FromRGB(20, 22, 34),
                ["Section Background"] = FromRGB(16, 17, 28),
                ["Section Top"] = FromRGB(23, 25, 38),
                ["Element"] = FromRGB(28, 30, 45),
                ["Outline"] = FromRGB(38, 41, 58),
                ["Text"] = FromRGB(233, 236, 245),
            },
            ["Green space!"] = {
                Url = "https://steamcdn-a.akamaihd.net/steamcommunity/public/images/items/683830/7a59920d91b49e211ecdcb7f0f7f655af3925298.jpg",
                ["AccentGradient"] = FromRGB(110, 231, 183),
                ["Accent"] = FromRGB(16, 185, 129),
                ["Background 2"] = FromRGB(6, 14, 11),
                ["Background"] = FromRGB(10, 20, 16),
                ["Section Background 2"] = FromRGB(16, 31, 25),
                ["Section Background"] = FromRGB(13, 26, 21),
                ["Section Top"] = FromRGB(19, 36, 29),
                ["Element"] = FromRGB(23, 44, 35),
                ["Outline"] = FromRGB(31, 58, 47),
                ["Text"] = FromRGB(230, 247, 240),
            },
            ["Paragon"]   = {
                Url = "https://steamcdn-a.akamaihd.net/steamcommunity/public/images/items/1328670/c63422cc646706b8cc99bca0a626caaf0a190633.jpg",
                ["AccentGradient"] = FromRGB(253, 224, 71),
                ["Accent"] = FromRGB(234, 179, 8),
                ["Background 2"] = FromRGB(15, 12, 5),
                ["Background"] = FromRGB(21, 17, 8),
                ["Section Background 2"] = FromRGB(32, 26, 13),
                ["Section Background"] = FromRGB(27, 22, 11),
                ["Section Top"] = FromRGB(38, 31, 16),
                ["Element"] = FromRGB(45, 37, 19),
                ["Outline"] = FromRGB(61, 50, 26),
                ["Text"] = FromRGB(250, 244, 228),
            },
            ["Gazing Sun"]      = {
                Url = "https://steamcdn-a.akamaihd.net/steamcommunity/public/images/items/582270/3ef3f78606fc5ce8d668f6a1ac0e5e13e1d24727.jpg",
                ["AccentGradient"] = FromRGB(253, 186, 116),
                ["Accent"] = FromRGB(251, 113, 133),
                ["Background 2"] = FromRGB(16, 9, 7),
                ["Background"] = FromRGB(23, 14, 11),
                ["Section Background 2"] = FromRGB(35, 22, 17),
                ["Section Background"] = FromRGB(30, 18, 14),
                ["Section Top"] = FromRGB(41, 25, 20),
                ["Element"] = FromRGB(49, 30, 24),
                ["Outline"] = FromRGB(66, 41, 32),
                ["Text"] = FromRGB(250, 238, 232),
            },
            ["Eden"]      = {
                Url = "https://steamcdn-a.akamaihd.net/steamcommunity/public/images/items/315810/183c2345205822bbbd38e7cc464f9927339cf889.jpg",
                ["AccentGradient"] = FromRGB(167, 243, 208),
                ["Accent"] = FromRGB(52, 211, 153),
                ["Background 2"] = FromRGB(7, 14, 12),
                ["Background"] = FromRGB(11, 20, 17),
                ["Section Background 2"] = FromRGB(18, 31, 27),
                ["Section Background"] = FromRGB(15, 26, 22),
                ["Section Top"] = FromRGB(21, 36, 31),
                ["Element"] = FromRGB(26, 44, 38),
                ["Outline"] = FromRGB(35, 58, 50),
                ["Text"] = FromRGB(232, 250, 243),
            },
            ["Vanilla, Chocolat"]   = {
                Url = "https://c4.wallpaperflare.com/wallpaper/851/80/843/vanilla-neko-para-neko-para-anime-anime-girls-wallpaper-preview.jpg",
                ["AccentGradient"] = FromRGB(231, 196, 155),
                ["Accent"] = FromRGB(193, 138, 89),
                ["Background 2"] = FromRGB(14, 11, 8),
                ["Background"] = FromRGB(20, 16, 12),
                ["Section Background 2"] = FromRGB(31, 25, 19),
                ["Section Background"] = FromRGB(26, 21, 16),
                ["Section Top"] = FromRGB(36, 29, 22),
                ["Element"] = FromRGB(44, 35, 27),
                ["Outline"] = FromRGB(58, 47, 36),
                ["Text"] = FromRGB(245, 238, 229),
            },
            ["The Coffin of andy and Leyley"]      = {
                Url = "https://wallpaperaccess.com/full/25774870.jpg",
                ["AccentGradient"] = FromRGB(239, 68, 84),
                ["Accent"] = FromRGB(185, 28, 40),
                ["Background 2"] = FromRGB(12, 3, 4),
                ["Background"] = FromRGB(18, 6, 7),
                ["Section Background 2"] = FromRGB(28, 10, 12),
                ["Section Background"] = FromRGB(24, 8, 10),
                ["Section Top"] = FromRGB(33, 12, 14),
                ["Element"] = FromRGB(40, 15, 18),
                ["Outline"] = FromRGB(56, 21, 25),
                ["Text"] = FromRGB(245, 225, 227),
            },
            ["Space 1"]      = {
                Url = "https://steamcdn-a.akamaihd.net/steamcommunity/public/images/items/251410/a6317be5d9441ed221855af911e0e6cadea274c3.jpg",
                ["AccentGradient"] = FromRGB(160, 160, 160),
                ["Accent"] = FromRGB(255, 255, 255),
                ["Background 2"] = FromRGB(0, 0, 0),
                ["Background"] = FromRGB(6, 6, 6),
                ["Section Background 2"] = FromRGB(14, 14, 14),
                ["Section Background"] = FromRGB(10, 10, 10),
                ["Section Top"] = FromRGB(18, 18, 18),
                ["Element"] = FromRGB(24, 24, 24),
                ["Outline"] = FromRGB(40, 40, 40),
                ["Text"] = FromRGB(250, 250, 250),
            },
            ["Forest Sunrise"] = {
                Url = "https://steamcdn-a.akamaihd.net/steamcommunity/public/images/items/359940/3667ec44115994012f6bc9b9811cf104f639c7a0.jpg",
                ["AccentGradient"] = FromRGB(253, 186, 116),
                ["Accent"] = FromRGB(249, 115, 22),
                ["Background 2"] = FromRGB(14, 10, 8),
                ["Background"] = FromRGB(20, 15, 12),
                ["Section Background 2"] = FromRGB(30, 23, 18),
                ["Section Background"] = FromRGB(25, 19, 15),
                ["Section Top"] = FromRGB(36, 27, 21),
                ["Element"] = FromRGB(43, 32, 25),
                ["Outline"] = FromRGB(56, 42, 33),
                ["Text"] = FromRGB(245, 240, 235),
            },
            ["Patricia"]   = {
                Url = "https://steamcdn-a.akamaihd.net/steamcommunity/public/images/items/1010600/3d8713ffcda749bd51aad31695cadb195e13fdc8.jpg",
                ["AccentGradient"] = FromRGB(216, 160, 255),
                ["Accent"] = FromRGB(168, 85, 247),
                ["Background 2"] = FromRGB(13, 8, 18),
                ["Background"] = FromRGB(19, 12, 26),
                ["Section Background 2"] = FromRGB(30, 20, 40),
                ["Section Background"] = FromRGB(25, 16, 34),
                ["Section Top"] = FromRGB(35, 23, 47),
                ["Element"] = FromRGB(42, 28, 56),
                ["Outline"] = FromRGB(56, 38, 74),
                ["Text"] = FromRGB(240, 235, 248),
            },
            ["Forest"]      = {
                Url = "https://steamcdn-a.akamaihd.net/steamcommunity/public/images/items/960990/02fff5d870d64d22355ce8c82dc93ec3d9dd476c.jpg",
                ["AccentGradient"] = FromRGB(110, 231, 183),
                ["Accent"] = FromRGB(16, 185, 129),
                ["Background 2"] = FromRGB(6, 14, 11),
                ["Background"] = FromRGB(10, 20, 16),
                ["Section Background 2"] = FromRGB(16, 31, 25),
                ["Section Background"] = FromRGB(13, 26, 21),
                ["Section Top"] = FromRGB(19, 36, 29),
                ["Element"] = FromRGB(23, 44, 35),
                ["Outline"] = FromRGB(31, 58, 47),
                ["Text"] = FromRGB(230, 247, 240),
            },
            ["Distant Galaxy"]      = {
                Url = "https://steamcdn-a.akamaihd.net/steamcommunity/public/images/items/372480/17468a65ef0c259e2f74bd713008d7b9725843f2.jpg",
                ["AccentGradient"] = FromRGB(244, 114, 182),
                ["Accent"] = FromRGB(129, 80, 240),
                ["Background 2"] = FromRGB(9, 8, 20),
                ["Background"] = FromRGB(14, 12, 29),
                ["Section Background 2"] = FromRGB(22, 19, 45),
                ["Section Background"] = FromRGB(18, 16, 38),
                ["Section Top"] = FromRGB(26, 22, 52),
                ["Element"] = FromRGB(31, 27, 63),
                ["Outline"] = FromRGB(43, 37, 84),
                ["Text"] = FromRGB(236, 234, 252),
            },
            ["NGC 1275"]     = {
                Url = "https://steamcdn-a.akamaihd.net/steamcommunity/public/images/items/377570/9bc4053156b36ed26b9399e0c916dc2e58d70a76.jpeg",
                ["AccentGradient"] = FromRGB(248, 113, 113),
                ["Accent"] = FromRGB(220, 38, 38),
                ["Background 2"] = FromRGB(16, 7, 7),
                ["Background"] = FromRGB(23, 11, 11),
                ["Section Background 2"] = FromRGB(35, 17, 17),
                ["Section Background"] = FromRGB(30, 14, 14),
                ["Section Top"] = FromRGB(41, 20, 20),
                ["Element"] = FromRGB(49, 24, 24),
                ["Outline"] = FromRGB(66, 33, 33),
                ["Text"] = FromRGB(247, 233, 233),
            },
            ["Singing is the best"]    = {
                Url = "https://steamcdn-a.akamaihd.net/steamcommunity/public/images/items/943980/c72bade163febce3264916971f153e9b13741742.jpg",
                ["AccentGradient"] = FromRGB(103, 232, 249),
                ["Accent"] = FromRGB(6, 182, 212),
                ["Background 2"] = FromRGB(5, 13, 16),
                ["Background"] = FromRGB(9, 19, 23),
                ["Section Background 2"] = FromRGB(15, 30, 36),
                ["Section Background"] = FromRGB(12, 25, 30),
                ["Section Top"] = FromRGB(17, 35, 42),
                ["Element"] = FromRGB(21, 43, 51),
                ["Outline"] = FromRGB(29, 57, 68),
                ["Text"] = FromRGB(228, 246, 250),
            },
            ["homeparty"]   = {
                Url = "https://steamcdn-a.akamaihd.net/steamcommunity/public/images/items/820770/a674a281510f6be4ab9765537a05f74c8cf55250.jpg",
                ["AccentGradient"] = FromRGB(254, 202, 182),
                ["Accent"] = FromRGB(251, 146, 120),
                ["Background 2"] = FromRGB(17, 11, 9),
                ["Background"] = FromRGB(24, 16, 13),
                ["Section Background 2"] = FromRGB(37, 25, 20),
                ["Section Background"] = FromRGB(31, 21, 17),
                ["Section Top"] = FromRGB(43, 29, 24),
                ["Element"] = FromRGB(51, 35, 29),
                ["Outline"] = FromRGB(69, 47, 39),
                ["Text"] = FromRGB(252, 240, 234),
            },
            ["Twin Moons"]      = {
                Url = "https://steamcdn-a.akamaihd.net/steamcommunity/public/images/items/313630/56c44cbe838d1c7ffc6033cbf05aadc1afb82705.jpg",
                ["AccentGradient"] = FromRGB(129, 140, 248),
                ["Accent"] = FromRGB(99, 102, 241),
                ["Background 2"] = FromRGB(7, 8, 14),
                ["Background"] = FromRGB(12, 13, 22),
                ["Section Background 2"] = FromRGB(20, 22, 34),
                ["Section Background"] = FromRGB(16, 17, 28),
                ["Section Top"] = FromRGB(23, 25, 38),
                ["Element"] = FromRGB(28, 30, 45),
                ["Outline"] = FromRGB(38, 41, 58),
                ["Text"] = FromRGB(233, 236, 245),
            },
            ["Nyan Space"]     = {
                Url = "https://steamcdn-a.akamaihd.net/steamcommunity/public/images/items/415420/65ac4e5dda94a9c69b262bd17444d6108a4eadce.jpg",
                ["AccentGradient"] = FromRGB(34, 211, 238),
                ["Accent"] = FromRGB(232, 62, 168),
                ["Background 2"] = FromRGB(10, 7, 16),
                ["Background"] = FromRGB(15, 11, 24),
                ["Section Background 2"] = FromRGB(24, 17, 37),
                ["Section Background"] = FromRGB(20, 14, 31),
                ["Section Top"] = FromRGB(28, 20, 43),
                ["Element"] = FromRGB(34, 24, 52),
                ["Outline"] = FromRGB(46, 32, 69),
                ["Text"] = FromRGB(240, 236, 250),
            },
            ["Spirit Dance"]    = {
                Url = "https://steamcdn-a.akamaihd.net/steamcommunity/public/images/items/785840/24fe2ce3389df1dd18919a9628a7f52ff08abc46.jpg",
                ["AccentGradient"] = FromRGB(103, 232, 249),
                ["Accent"] = FromRGB(6, 182, 212),
                ["Background 2"] = FromRGB(5, 13, 16),
                ["Background"] = FromRGB(9, 19, 23),
                ["Section Background 2"] = FromRGB(15, 30, 36),
                ["Section Background"] = FromRGB(12, 25, 30),
                ["Section Top"] = FromRGB(17, 35, 42),
                ["Element"] = FromRGB(21, 43, 51),
                ["Outline"] = FromRGB(29, 57, 68),
                ["Text"] = FromRGB(228, 246, 250),
            },
            ["Sakura Magical Beach"] = {
                Url = "https://steamcdn-a.akamaihd.net/steamcommunity/public/images/items/581520/667f4d1663a55b5f18073e6e8065603e416e8dc4.jpg",
                ["AccentGradient"] = FromRGB(252, 190, 222),
                ["Accent"] = FromRGB(236, 110, 173),
                ["Background 2"] = FromRGB(18, 12, 16),
                ["Background"] = FromRGB(25, 17, 22),
                ["Section Background 2"] = FromRGB(38, 26, 33),
                ["Section Background"] = FromRGB(32, 22, 28),
                ["Section Top"] = FromRGB(44, 30, 39),
                ["Element"] = FromRGB(53, 36, 46),
                ["Outline"] = FromRGB(70, 48, 61),
                ["Text"] = FromRGB(250, 238, 245),
            },
            ["Aisia Mayfield"]   = {
                Url = "https://steamcdn-a.akamaihd.net/steamcommunity/public/images/items/487430/24563675b825e23ca4ca05dd2e648d83ea06d9ed.jpg",
                ["AccentGradient"] = FromRGB(216, 206, 255),
                ["Accent"] = FromRGB(167, 139, 250),
                ["Background 2"] = FromRGB(12, 10, 18),
                ["Background"] = FromRGB(18, 15, 26),
                ["Section Background 2"] = FromRGB(28, 24, 40),
                ["Section Background"] = FromRGB(23, 20, 34),
                ["Section Top"] = FromRGB(33, 28, 47),
                ["Element"] = FromRGB(39, 34, 56),
                ["Outline"] = FromRGB(53, 46, 74),
                ["Text"] = FromRGB(240, 237, 250),
            },
            ["USSR"]      = {
                Url = "https://steamcdn-a.akamaihd.net/steamcommunity/public/images/items/244410/630436567ca4f651f18b597c752247e2cca6ce74.jpg",
                ["AccentGradient"] = FromRGB(248, 113, 113),
                ["Accent"] = FromRGB(220, 38, 38),
                ["Background 2"] = FromRGB(16, 7, 7),
                ["Background"] = FromRGB(23, 11, 11),
                ["Section Background 2"] = FromRGB(35, 17, 17),
                ["Section Background"] = FromRGB(30, 14, 14),
                ["Section Top"] = FromRGB(41, 20, 20),
                ["Element"] = FromRGB(49, 24, 24),
                ["Outline"] = FromRGB(66, 33, 33),
                ["Text"] = FromRGB(247, 233, 233),
            },
            ["Frozen Skies"]      = {
                Url = "https://steamcdn-a.akamaihd.net/steamcommunity/public/images/items/389650/65bae7f0e62cd8c96d83819e1bd67c507399a495.jpg",
                ["AccentGradient"] = FromRGB(224, 242, 254),
                ["Accent"] = FromRGB(125, 211, 252),
                ["Background 2"] = FromRGB(10, 14, 18),
                ["Background"] = FromRGB(15, 20, 26),
                ["Section Background 2"] = FromRGB(24, 31, 40),
                ["Section Background"] = FromRGB(20, 26, 34),
                ["Section Top"] = FromRGB(28, 36, 47),
                ["Element"] = FromRGB(34, 43, 56),
                ["Outline"] = FromRGB(46, 58, 74),
                ["Text"] = FromRGB(238, 246, 252),
            },
        }

        local BackgroundOrder = {
	"None",
	"Komaru",
	"Colette",
	"Cool Cat",
	"Manul",
	"Kimono girl",
	"Pink Forest",
	"Cherry blossom",
	"Sky 2",
	"Meteor Shower",
	"hellolady09",
	"waiter",
	"Violet space!",
	"Cloudy Sky",
	"Maid",
	"暗泽之上，荼蘼盛开",
	"Kama",
	"Twilight Forest",
	"Omensight's Voden",
	"xuemei background",
	"Red Moon Rising",
	"The Dimension",
	"Space clouds",
	"Idol",
	"Shunsetsuhen",
	"Draetheus V",
	"Rest my Hero",
	"Shy",
	"Artistic Maiden",
	"Stellar",
	"Green space!",
	"Paragon",
	"Gazing Sun",
	"Eden",
	"Vanilla, Chocolat",
	"The Coffin of andy and Leyley",
	"Space 1",
	"Forest Sunrise",
	"Patricia",
	"Forest",
	"Distant Galaxy",
	"NGC 1275",
	"Singing is the best",
	"homeparty",
	"Twin Moons",
	"Nyan Space",
	"Spirit Dance",
	"Sakura Magical Beach",
	"Aisia Mayfield",
	"USSR",
	"Frozen Skies",
}

        local function ApplyPresetColors(Spec)
            if type(Spec) ~= "table" then
                return
            end

            if Spec.Scheme then
                Library:SetThemePreset(Spec.Scheme)
            end

            if Spec.Interface and InterfaceColorpicker then
                InterfaceColorpicker:Set(Spec.Interface)
            end

            for Key, Color in Spec do
                if Key ~= "Accent" and Key ~= "AccentGradient"
                    and typeof(Color) == "Color3" and Library.Theme[Key] ~= nil then
                    Library.Theme[Key] = Color
                    Library:ChangeTheme(Key, Color)
                end
            end

            if AccentColorpicker then
                AccentColorpicker:Set(Spec.Accent or Library.Theme.Accent)
            end
            if AccentGradientColorpicker then
                AccentGradientColorpicker:Set(Spec.AccentGradient or Library.Theme.AccentGradient)
            end
        end

        do
            local InOrder = { }
            for _, Name in BackgroundOrder do
                InOrder[Name] = true
            end

            local Missing = { }
            for Name in ThemePresets do
                if not InOrder[Name] then
                    TableInsert(Missing, Name)
                end
            end

            table.sort(Missing)

            for _, Name in Missing do
                TableInsert(BackgroundOrder, Name)
            end
        end

        local DarknessStrength = 0.35

        local function HashString(Str)
            local Hash = 5381
            for i = 1, #Str do
                Hash = (Hash * 33 + string.byte(Str, i)) % 4294967296
            end
            return tostring(Hash)
        end

        -- ==================== SIDE 1 : PRESETS ====================
        local PresetsSection = Page:Section({Name = "Presets", Side = 1, icon = "https://i.postimg.cc/763r3Gbj/Bez-imeni-1.png"}) do

            PresetsSection:Paragraph({
                Name = "Theme Presets",
                Text = "Ready-to-use menu presets that let you quickly switch between different interface styles, layouts, and visual themes without having to set everything up manually each time."
            })

            PresetsSection:Divider()

            PresetsSection:Dropdown({
                Name = "Color Scheme",
                Tooltip = "Changes the whole interface color scheme in one click",
                Flag = "ThemePreset",
                Items = ThemeOrder,
		        OptionHolderSize = 220,
                Callback = function(Value)
                    Library:SetThemePreset(Value)

                    if AccentColorpicker then
                        AccentColorpicker:Set(Library.Theme.Accent)
                    end
                    if AccentGradientColorpicker then
                        AccentGradientColorpicker:Set(Library.Theme.AccentGradient)
                    end
                    if InterfaceColorpicker then
                        InterfaceColorpicker:Set(Library.Theme.Element)
                    end
                end
            })

            PresetsSection:Divider()

            PresetsSection:Dropdown({
                Name = "Theme Preset",
                Tooltip = "Changes the background image and the interface colors. None returns the default background",
                Flag = "BackgroundPreset",
                Items = BackgroundOrder,
                Default = "None",
                Callback = function(Value)
                    local Spec = ThemePresets[Value]
                    local Url = Spec and Spec.Url

                    if not ImageUrlInput or not UseImage then
                        return
                    end

                    if Url and Url ~= "" then
                        ImageUrlInput:Set(Url)
                        UseImage:Set(true)
                    else
                        UseImage:Set(false)
                        ImageUrlInput:Set("")
                    end

                    if ApplyBackgroundFunc then
                        ApplyBackgroundFunc()
                    end

                    if not Library.LoadingConfig then
                        ApplyPresetColors(Spec)
                    end
                end
            })
        end

        -- ==================== SIDE 2 : CUSTOM ====================
        local CustomSection = Page:Section({Name = "Customization", Side = 2, icon = "https://i.postimg.cc/KYFvMNsW/Bez-imeni-1.png"}) do

            CustomSection:Paragraph({
                Name = "Manual",
                Text = "Fine tune the accent gradient, repaint the whole interface and set your own background link. After pasting a link press Apply Background."
            })

            CustomSection:Divider()

            AccentColorpicker = CustomSection:Label("First gradient color"):Colorpicker({
                Flag = "AccentColor",
                Default = Library.Theme.Accent,
                Callback = function(Color)
                    Library.Theme.Accent = Color
                    Library:ChangeTheme("Accent", Color)
                end
            })

            AccentGradientColorpicker = CustomSection:Label("Second gradient color"):Colorpicker({
                Flag = "AccentGradientColor",
                Default = Library.Theme.AccentGradient,
                Callback = function(Color)
                    Library.Theme.AccentGradient = Color
                    Library:ChangeTheme("AccentGradient", Color)
                end
            })

            local function ApplyInterfaceColor(Color)
                local H, S, V = Color:ToHSV()

                local Levels = {
                    ["Background 2"]         = 0.055,
                    ["Background"]           = 0.080,
                    ["Section Background"]   = 0.105,
                    ["Section Background 2"] = 0.130,
                    ["Section Top"]          = 0.150,
                    ["Element"]              = 0.180,
                    ["Outline"]              = 0.240
                }

                local Saturation = MathClamp(S * 0.65, 0, 0.65)
                local Brightness = 0.55 + V * 0.9

                for Key, Level in Levels do
                    local New = FromHSV(H, Saturation, MathClamp(Level * Brightness, 0.02, 1))

                    Library.Theme[Key] = New
                    Library:ChangeTheme(Key, New)
                end
            end

            InterfaceColorpicker = CustomSection:Label("Interface color"):Colorpicker({
                Flag = "InterfaceColor",
                Default = Library.Theme.Element,
                Callback = function(Color)
                    ApplyInterfaceColor(Color)
                end
            })

            CustomSection:Divider()

            UseImage = CustomSection:Toggle({
                Name = "Use Custom Image",
                Tooltip = "Draw an image instead of the default menu background",
                Flag = "UseCustomBackground",
                Default = false,
            })

            ImageUrlInput = CustomSection:Textbox({
                Name = "Image URL",
                Tooltip = "Direct link to a jpg or png. The image is cached into the Assets folder",
                Placeholder = "https://i.imgur.com/abc123.jpg",
                Flag = "CustomBackgroundUrl",
                Default = "",
            })

            ApplyBackgroundFunc = function()
                local Holder = Window.Items and Window.Items["BackgroundHolder"]
                if not Holder then
                    warn("BackgroundHolder not found")
                    return
                end

                local OldBg = Holder.Instance:FindFirstChild("CustomBackground")
                if OldBg then OldBg:Destroy() end

                local useImage = Library.Flags["UseCustomBackground"] or false
                local url = Library.Flags["CustomBackgroundUrl"] or ""

                if useImage and url and url ~= "" then
                    local FileName = Library.Folders.Assets .. "/bg_" .. HashString(url) .. ".png"

                    local Success, AssetId = pcall(function()
                        if not isfile(FileName) then
                            writefile(FileName, game:HttpGet(url))
                        end
                        return getcustomasset(FileName)
                    end)

                    if not Success then
                        warn("Failed to load background: " .. tostring(AssetId))
                        return
                    end

                    local Grey = 255 * (1 - DarknessStrength)

                    local Bg = InstanceNew("ImageLabel")
                    Bg.Name = "CustomBackground"
                    Bg.Size = UDim2New(1, 0, 1, 0)
                    Bg.Position = UDim2New(0, 0, 0, 0)
                    Bg.BackgroundTransparency = 1
                    Bg.Image = AssetId
                    Bg.ImageColor3 = FromRGB(Grey, Grey, Grey)
                    Bg.ImageTransparency = 0
                    Bg.ScaleType = Enum.ScaleType.Crop
                    Bg.ZIndex = -1
                    Bg.Visible = true
                    Bg.Parent = Holder.Instance

                    local BgCorner = InstanceNew("UICorner")
                    BgCorner.CornerRadius = UDimNew(0, 6)
                    BgCorner.Parent = Bg

                    local CurrentTransparency = Library.Flags["CustomBackgroundTransparency"] or 0.1
                    Window:ApplyBackgroundTransparency(CurrentTransparency)
                else
                    Window:ApplyBackgroundTransparency(Library.Flags["CustomBackgroundTransparency"] or 0.1)
                end
            end

            CustomSection:Button({
                Name = "Apply Background",
                Tooltip = "Download and apply the image from the link above",
                Callback = function()
                    ApplyBackgroundFunc()
                end
            })

            TableInsert(Library.PostLoadHooks, function()
                ApplyBackgroundFunc()
            end)

            CustomSection:Slider({
                Name = "Background Transparency",
                Tooltip = "Transparency of the panels above the background image",
                Flag = "CustomBackgroundTransparency",
                Min = 0,
                Max = 1,
                Default = 0.1,
                Decimals = 0.01,
                Callback = function(Value)
                    Window:ApplyBackgroundTransparency(Value)
                end
            })

            CustomSection:Button({
                Name = "Reset to Default",
                Tooltip = "Remove the image and restore the default background",
                Callback = function()
                    local Holder = Window.Items and Window.Items["BackgroundHolder"]
                    if Holder then
                        local Bg = Holder.Instance:FindFirstChild("CustomBackground")
                        if Bg then Bg:Destroy() end
                    end

                    Window:ApplyBackgroundTransparency(0.1)

                    UseImage:Set(false)
                    ImageUrlInput:Set("")
                end
            })
        end

        local ExtraSection = Page:Section({Name = "Extra", Side = 1, icon = "https://i.postimg.cc/763r3Gbj/Bez-imeni-1.png"}) do

            ExtraSection:Label("Menu key")

            local MenuKeyName = "Z"
            local MenuKeyListenToken = 0
            local MenuKeyListening = false
            local MenuKeyPlaceholder = "Click here, then press a key"

            local function KeyCodeFromName(Name)
                if type(Name) ~= "string" or Name == "" then
                    return nil
                end

                local Ok, Key = pcall(function()
                    return Enum.KeyCode[Name]
                end)

                if Ok and Key and Key ~= Enum.KeyCode.Unknown then
                    return Key
                end

                return nil
            end

            local MenuKeyBox
            MenuKeyBox = ExtraSection:Textbox({
                Flag = "MenuKey",
                Default = "Z",
                Finished = true,
                Placeholder = MenuKeyPlaceholder,
                Tooltip = "Click the field, press a key - it will show / hide the menu",
                Callback = function(Value)
                    -- config values also arrive here; invalid ones are ignored
                    local Key = KeyCodeFromName(Value)

                    if Key then
                        MenuKeyName = Key.Name
                        Library.MenuKeybind = tostring(Key)
                    end
                end
            })

            local MenuKeyInput = MenuKeyBox.Input.Instance

            Library:Connect(MenuKeyInput.Focused, function()
                MenuKeyListening = true
                MenuKeyListenToken += 1
                Library.MenuKeyListening = true

                MenuKeyInput.Text = ""
                MenuKeyInput.PlaceholderText = "Press a key..."
            end)

            Library:Connect(MenuKeyInput.FocusLost, function()
                MenuKeyListening = false
                MenuKeyInput.PlaceholderText = MenuKeyPlaceholder

                local Token = MenuKeyListenToken

                task.delay(0.1, function()
                    MenuKeyBox:Set(MenuKeyName)
                end)

                task.delay(0.3, function()
                    if Token == MenuKeyListenToken then
                        Library.MenuKeyListening = false
                    end
                end)
            end)

            local DigitNames = {
                ["0"] = "Zero", ["1"] = "One", ["2"] = "Two", ["3"] = "Three", ["4"] = "Four",
                ["5"] = "Five", ["6"] = "Six", ["7"] = "Seven", ["8"] = "Eight", ["9"] = "Nine"
            }

            local function CommitMenuKey(Code)
                if not MenuKeyListening then
                    return
                end

                MenuKeyListening = false
                Window.LastToggle = tick()

                if Code ~= Enum.KeyCode.Escape and Code ~= Enum.KeyCode.Return then
                    MenuKeyName = Code.Name
                    Library.MenuKeybind = tostring(Code)
                end

                MenuKeyInput:ReleaseFocus()
            end

            Library:Connect(UserInputService.InputBegan, function(Input)
                if not MenuKeyListening then
                    return
                end

                if Input.UserInputType ~= Enum.UserInputType.Keyboard then
                    return
                end

                if Input.KeyCode == Enum.KeyCode.Unknown then
                    return
                end

                CommitMenuKey(Input.KeyCode)
            end)

            Library:Connect(MenuKeyInput:GetPropertyChangedSignal("Text"), function()
                if not MenuKeyListening or MenuKeyInput.Text == "" then
                    return
                end

                local Char = string.upper(string.sub(MenuKeyInput.Text, 1, 1))
                local Code = KeyCodeFromName(DigitNames[Char] or Char)

                if Code then
                    CommitMenuKey(Code)
                else
                    MenuKeyInput.Text = ""
                end
            end)

            ExtraSection:Slider({
                Name = "UI Scale",
                Tooltip = "Scale of the whole window",
                Flag = "UIScaleMultiplier",
                Min = 60,
                Max = 140,
                Default = 100,
                Decimals = 1,
                Suffix = "%",
                Callback = function(Value)
                    if Library.ApplyUIScale then
                        Library:ApplyUIScale(Value / 100)
                    end
                end
            })

            ExtraSection:Toggle({
                Name = "Window Shadow",
                Tooltip = "Soft shadow under the window",
                Flag = "WindowShadow",
                Default = true,
                Callback = function(Value)
                    if Library.WindowShadow then
                        Library.WindowShadow.Instance.Visible = Value
                    end

                    if Library.MiniBarShadow then
                        Library.MiniBarShadow.Instance.Visible = Value
                    end
                end
            })

        end

        local TransparencySection = Page:Section({Name = "Transparency", Side = 2, icon = "https://i.postimg.cc/763r3Gbj/Bez-imeni-1.png"}) do

            TransparencySection:Slider({
                Name = "Panels",
                Tooltip = "Main panel and tab list",
                Flag = "PanelTransparency",
                Min = 0,
                Max = 100,
                Default = 82,
                Decimals = 1,
                Suffix = "%",
                Callback = function(Value)
                    for _, Name in {"Content", "LeftTabs"} do
                        local Panel = Window.Items and Window.Items[Name]
                        if Panel then
                            Panel.Instance.BackgroundTransparency = Value / 100
                        end
                    end
                end
            })

            TransparencySection:Slider({
                Name = "Cards",
                Tooltip = "Settings cards inside tabs",
                Flag = "CardTransparency",
                Min = 0,
                Max = 90,
                Default = 0,
                Decimals = 1,
                Suffix = "%",
                Callback = function(Value)
                    Library:SetElementAlpha("Section Background", Value / 100)
                end
            })

            TransparencySection:Slider({
                Name = "Elements",
                Tooltip = "Checkboxes, dropdowns, sliders and buttons",
                Flag = "ElementTransparency",
                Min = 0,
                Max = 90,
                Default = 0,
                Decimals = 1,
                Suffix = "%",
                Callback = function(Value)
                    Library:SetElementAlpha("Element", Value / 100)
                end
            })

            TransparencySection:Slider({
                Name = "Image Darkness",
                Tooltip = "How much the custom background image is darkened",
                Flag = "BackgroundDarkness",
                Min = 0,
                Max = 100,
                Default = 35,
                Decimals = 1,
                Suffix = "%",
                Callback = function(Value)
                    DarknessStrength = Value / 100

                    local Holder = Window.Items and Window.Items["BackgroundHolder"]
                    local Bg = Holder and Holder.Instance:FindFirstChild("CustomBackground")
                    if Bg then
                        local Grey = 255 * (1 - DarknessStrength)
                        Bg.ImageColor3 = FromRGB(Grey, Grey, Grey)
                    end
                end
            })
        end

        return Page
    end

     Library.CreateSettingsPage = function(self, Window, KeybindList)
        local Page = Window:Page({Name = "Settings", Icon = "122669828593160"})

        local ConfigsDropdown
        local UpdateAutoLoadVisual

        local ConfigsSection = Page:Section({Name = "Configs", Side = 1, icon = "https://i.postimg.cc/jSx2LT3V/Bez-imeni-1.png"}) do 
    local ConfigSelected = nil

    ConfigsDropdown = ConfigsSection:Listbox({
        Flag = "ConfigsList", 
        Items = { }, 
        Multi = false,
        Callback = function(Value)
            ConfigSelected = Value
        end
    })

    UpdateAutoLoadVisual = function()
        local Current = Library:GetAutoLoadConfig()

        for Name, OptionData in ConfigsDropdown.Options do
            if Name == Current then
                OptionData.OptionText.Instance.Text = "★ " .. Name
                OptionData.OptionText.Instance.TextColor3 = Library.Theme.Accent
            else
                OptionData.OptionText.Instance.Text = Name
                OptionData.OptionText.Instance.TextColor3 = Library.Theme.Text
            end
        end
    end

    ConfigsSection:Textbox({
        Flag = "ConfigsName",
        Placeholder = "Name",
        Numeric = false,
        Finished = false,
        Callback = function(Value) end
    })

    ConfigsSection:Button({
        Name = "Create",
        Callback = function()
            local InputName = Library.Flags["ConfigsName"]
            if InputName and InputName ~= "" then
                if not isfolder(Library.Folders.Configs) then
                    makefolder(Library.Folders.Configs)
                end
                local FinalName = InputName:find(".json") and InputName or InputName .. ".json"
                writefile(Library.Folders.Configs .. "/" .. FinalName, Library:GetConfig())

                Library:RefreshConfigsList(ConfigsDropdown)
                UpdateAutoLoadVisual()
            end
        end
    })

    ConfigsSection:Button({
        Name = "Delete",
        Callback = function()
            if ConfigSelected and isfile(Library.Folders.Configs .. "/" .. ConfigSelected) then
                if Library:GetAutoLoadConfig() == ConfigSelected then
                    Library:SetAutoLoadConfig(nil)
                end

                delfile(Library.Folders.Configs .. "/" .. ConfigSelected)
                Library:RefreshConfigsList(ConfigsDropdown)
                ConfigSelected = nil
                UpdateAutoLoadVisual()
            end
        end
    })

    ConfigsSection:Button({
        Name = "Load",
        Callback = function()
            if ConfigSelected and isfile(Library.Folders.Configs .. "/" .. ConfigSelected) then
                Library:LoadConfig(readfile(Library.Folders.Configs .. "/" .. ConfigSelected))
            end
        end
    })

    ConfigsSection:Button({
        Name = "Save",
        Callback = function()
            if ConfigSelected and isfile(Library.Folders.Configs .. "/" .. ConfigSelected) then
                writefile(Library.Folders.Configs .. "/" .. ConfigSelected, Library:GetConfig())
            end
        end
    })

    ConfigsSection:Button({
        Name = "Auto Load",
        Callback = function()
            if not ConfigSelected then return end

            local Current = Library:GetAutoLoadConfig()

            if Current == ConfigSelected then
                Library:SetAutoLoadConfig(nil)
            else
                Library:SetAutoLoadConfig(ConfigSelected)
            end

            UpdateAutoLoadVisual()
        end
    })

    ConfigsSection:Button({
        Name = "Refresh",
        Callback = function()
            Library:RefreshConfigsList(ConfigsDropdown)
            UpdateAutoLoadVisual()
        end
    })

    if not isfolder(Library.Folders.Configs) then
        makefolder(Library.Folders.Configs)
    end
    Library:RefreshConfigsList(ConfigsDropdown)
    UpdateAutoLoadVisual()
end

        local UISection = Page:Section({Name = "UI Settings", Side = 2}) do
            local StartHiddenToggle = UISection:Toggle({
                Name = "Start Hidden",
                Tooltip = "The menu stays hidden on launch: open it with the menu key or the floating button",
                Flag = "StartHidden",
                Default = Library.StartHidden,
                Callback = function(Value)
                    Library:SetStartHidden(Value)
                end
            })
            -- not part of configs and not switched off when the GUI is closed
            Library.SetFlags["StartHidden"] = nil

            -- test: _G.StartHiddenTest(true / false) sets it, _G.StartHiddenTest() shows the state
            _G.StartHiddenTest = function(Value)
                if Value ~= nil then StartHiddenToggle:Set(Value and true or false) end
                Library:Notification({ Title = "Start Hidden", Description = tostring(Library.StartHidden), Duration = 4 })
                return Library.StartHidden
            end

            UISection:Toggle({
                Name = "Watermark",
                Flag = "WatermarkToggle",
                Default = false,
                Callback = function(Value)
                    if Library.WatermarkFrame then
                        Library.WatermarkFrame.Instance.Visible = Value
                    end
                end
            })

            UISection:Toggle({
                Name = "Keybind List",
                Flag = "KeybindListToggle",
                Default = false,
                Callback = function(Value)
                    if KeybindList then
                        KeybindList:SetVisibility(Value)
                    end
                end
            })
        end


 local AutoLoadName = Library:GetAutoLoadConfig()
        if AutoLoadName and isfile(Library.Folders.Configs .. "/" .. AutoLoadName) then
            Library:SafeCall(function()
                Library:LoadConfig(readfile(Library.Folders.Configs .. "/" .. AutoLoadName))
            end)
            ConfigsDropdown:Set(AutoLoadName)
            UpdateAutoLoadVisual()
        end

local InfoSection = Page:Section({Name = "Info", Side = 2, icon = "https://i.postimg.cc/zDQVt4f0/Bez-imeni-1.png"})

InfoSection:Image({
    Id = "https://i.pinimg.com/736x/45/54/22/455422b179773ef4d869da5f045c0a87.jpg",
    Height = 110,
    Rounded = true
})

InfoSection:Paragraph({
    Name = "Meowl Sploit",
    Text = "You can change the key combination used to open the menu in the UI tab. On mobile, simply use the floating button instead."
})

InfoSection:Divider()

InfoSection:Button({
    Name = "Copy Discord",
    Tooltip = "Copies the link to the disk into the exchange buffer",
    Callback = function()
        if setclipboard then
            setclipboard("https://discord.gg/")
            Library:Notification({Name = "UI", Description = "Link copied", Time = 3})
        end
    end
})


        return Page
    end
end

getgenv().Library = Library
return Library
