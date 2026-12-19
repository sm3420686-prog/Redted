local Players: Players = game:GetService("Players")
local TweenService: TweenService = game:GetService("TweenService")
local RunService: RunService = game:GetService("RunService")
local UserInputService: UserInputService = game:GetService("UserInputService")
local CoreGui: CoreGui = game:GetService("CoreGui")
local InsertService: InsertService = game:GetService("InsertService")
local HttpService: HttpService = game:GetService("HttpService")

local NightZSettings = {
    Logo = "rbxassetid://93076575693709",
    Glow = "rbxassetid://127417757716538",
    Topo = "rbxassetid://131358528667987",
    DevicePath = "Susan/Device.json",
    Size = Vector2.new(960, 660),
    Accent = Color3.fromRGB(235, 40, 40),
    AccentDeep = Color3.fromRGB(95, 9, 11),
    Surface = Color3.fromRGB(17, 17, 20),
    Black = Color3.fromRGB(6, 6, 7),
    White = Color3.fromRGB(250, 250, 250),
    Muted = Color3.fromRGB(165, 165, 172),
    FrontSign = -1,
    SideSign = 1,
    NoGethui = false,
    Folder = "SUSAN.lua",
    ToggleKey = Enum.KeyCode.RightControl,
    Icons = {
        ["swords"] = "rbxassetid://121269994906309",
        ["zap"] = "rbxassetid://92903770725027",
        ["eye"] = "rbxassetid://127610307163102",
        ["server"] = "rbxassetid://76014017390530",
        ["save"] = "rbxassetid://85647365869803",
        ["settings"] = "rbxassetid://137160583372151",
        ["message-circle"] = "rbxassetid://140396679292419",
        ["sliders-horizontal"] = "rbxassetid://106956847098135",
        ["crosshair"] = "rbxassetid://96540695322546",
        ["crown"] = "rbxassetid://115037727318634",
        ["globe"] = "rbxassetid://71756905856178",
        ["tag"] = "rbxassetid://92979743806353",
        ["arrow-left"] = "rbxassetid://107407814139868",
        ["chevron-right"] = "rbxassetid://122935920580153",
        ["user"] = "rbxassetid://111882894665866",
    },
    Fonts = {
        Heavy = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Heavy),
        Bold = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold),
        Medium = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium),
    },
    Poses = {
        Home = { Yaw = 28, Pitch = 4, Distance = 3.05, Fov = 17, Lift = 0.07, Shift = 0 },
        Page = { Yaw = 28, Pitch = 10, Distance = 3, Fov = 17, Lift = 0, Shift = 0 },
        About = { Yaw = 84, Pitch = 3, Distance = 2.4, Fov = 17, Lift = 0, Shift = -130 },
        Intro = { Yaw = 90, Pitch = 2, Distance = 2.5, Fov = 17, Lift = 0.02, Shift = 0 },
        IntroNear = { Yaw = 90, Pitch = 3, Distance = 2.2, Fov = 17, Lift = 0.02, Shift = 0 },
    },
    IntroWipe = 2.8,
    IntroHold = 0.9,
    IntroReveal = 2,
    Dim = { Home = 1, Page = 0.72, Tab = 0.36, About = 0.86 },
    Scale = 0.8,
    GhostY = 186,
    BadgeTilt = 29,
    BadgeSpin = 90,
    CarParts = {
        { Name = "Carbon1", Mesh = "rbxassetid://96885118544362", Size = Vector3.new(5.1137, 1.0817, 2.0712), Position = Vector3.new(0.0452, 0.5830, -0.0000) },
        { Name = "Cover1", Mesh = "rbxassetid://128815395666130", Size = Vector3.new(3.6145, 0.5400, 2.0300), Position = Vector3.new(0.0000, 0.3700, 0.0000) },
        { Name = "Dash1", Mesh = "rbxassetid://111741507523362", Size = Vector3.new(0.0120, 0.0420, 1.0013), Position = Vector3.new(-0.9500, 0.8150, 0.0000) },
        { Name = "Glass1", Mesh = "rbxassetid://116142228796539", Size = Vector3.new(3.7597, 0.6063, 1.5593), Position = Vector3.new(-0.0500, 0.7912, 0.0000) },
        { Name = "GlossBlack1", Mesh = "rbxassetid://82937876311316", Size = Vector3.new(4.3215, 0.9579, 2.0071), Position = Vector3.new(0.3758, 0.5739, 0.0000) },
        { Name = "Glow1", Mesh = "rbxassetid://76291700910901", Size = Vector3.new(0.7128, 0.5886, 1.8855), Position = Vector3.new(-1.9336, 0.5589, -0.0000) },
        { Name = "Gun1", Mesh = "rbxassetid://78144924814802", Size = Vector3.new(3.6207, 0.6007, 1.9900), Position = Vector3.new(0.0000, 0.3700, 0.0000) },
        { Name = "Light1", Mesh = "rbxassetid://94558931971558", Size = Vector3.new(0.6913, 0.5621, 1.8365), Position = Vector3.new(-1.9250, 0.5478, -0.0000) },
        { Name = "Logo1", Mesh = "rbxassetid://85676145000940", Size = Vector3.new(0.1310, 0.0731, 0.1500), Position = Vector3.new(-2.2019, 0.6127, 0.0000) },
        { Name = "Paint1", Mesh = "rbxassetid://72456424034231", Size = Vector3.new(1.8256, 0.7764, 2.0420), Position = Vector3.new(1.5063, 0.5218, 0.0000) },
        { Name = "Paint2", Mesh = "rbxassetid://108194475163777", Size = Vector3.new(1.3975, 0.7281, 2.0420), Position = Vector3.new(-1.6946, 0.4548, 0.0000) },
        { Name = "Paint3", Mesh = "rbxassetid://70715501449707", Size = Vector3.new(1.6095, 0.7205, 2.0219), Position = Vector3.new(-0.1985, 0.4863, -0.0000) },
        { Name = "Tail1", Mesh = "rbxassetid://87090353621085", Size = Vector3.new(0.4425, 0.5206, 1.7966), Position = Vector3.new(2.2994, 0.6160, 0.0000) },
        { Name = "TailGlow1", Mesh = "rbxassetid://97875385361027", Size = Vector3.new(0.5050, 0.5831, 1.8586), Position = Vector3.new(2.2992, 0.6162, 0.0000) },
        { Name = "Text1", Mesh = "rbxassetid://123692243246315", Size = Vector3.new(0.0040, 0.0456, 0.1971), Position = Vector3.new(2.5040, 0.5263, -0.0015) },
        { Name = "Tire1", Mesh = "rbxassetid://75032771680899", Size = Vector3.new(3.7600, 0.7400, 2.0080), Position = Vector3.new(0.0000, 0.3700, 0.0000) },
        { Name = "Trim1", Mesh = "rbxassetid://104420356737513", Size = Vector3.new(4.6220, 1.0530, 2.0414), Position = Vector3.new(0.2910, 0.5235, 0.0000) },
    },
    TabTurn = 14,
    SlideTime = 1.05,
    SlideDrop = 34,
    Looks = {
        { Prefix = "TailGlow", Color = Color3.fromRGB(255, 30, 24), Transparency = 0.8 },
        { Prefix = "Glow", Color = Color3.fromRGB(255, 255, 255), Transparency = 0.82 },
        { Prefix = "Tail", Color = Color3.fromRGB(255, 46, 38), Transparency = 0 },
        { Prefix = "Light", Color = Color3.fromRGB(255, 255, 255), Transparency = 0 },
        { Prefix = "Dash", Color = Color3.fromRGB(255, 255, 255), Transparency = 0 },
        { Prefix = "Text", Color = Color3.fromRGB(255, 255, 255), Transparency = 0 },
    },
}

local NightZ = {}
local InstanceUtility = {}
local CardUtility = {}
local CarUtility = {}
local CameraUtility = {}
local PageUtility = {}
local TabUtility = {}
local ControlUtility = {}
local SectionUtility = {}
local WindowUtility = {}
local IntroUtility = {}
local DeviceUtility = {}
local LanguageUtility = { Dropdowns = setmetatable({}, { __mode = "k" }) }
local ConfigUtility = {}
local SearchUtility = {}

InstanceUtility.Junk = function()
    local Chars = {}

    for index = 1, math.random(8, 14) do
        Chars[index] = string.char(if math.random() < 0.5 then math.random(65, 90) else math.random(97, 122))
    end

    return table.concat(Chars)
end

InstanceUtility.Create = function(ClassName: string, Properties: { [string]: any }, Parent: Instance?)
    local Object = Instance.new(ClassName)

    for Name, Value in pairs(Properties) do
        Object[Name] = Value
    end

    if not Properties.Name or ClassName == "ScreenGui" then
        Object.Name = InstanceUtility.Junk()
    end

    Object.Parent = Parent

    return Object
end

InstanceUtility.Tween = function(Object: Instance, Time: number, Goal: { [string]: any })
    TweenService:Create(Object, TweenInfo.new(Time, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), Goal):Play()
end

InstanceUtility.Slide = function(Object: Instance, Goal: { [string]: any })
    TweenService:Create(Object, TweenInfo.new(NightZSettings.SlideTime, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), Goal):Play()
end

InstanceUtility.Text = function(Parent: Instance, Text: string, Size: number, FontFace: Font, Color: Color3, Position: UDim2)
    return InstanceUtility.Create("TextLabel", {
        BackgroundTransparency = 1,
        AutomaticSize = Enum.AutomaticSize.XY,
        Position = Position,
        FontFace = FontFace,
        Text = Text,
        TextSize = Size,
        TextColor3 = Color,
        TextXAlignment = Enum.TextXAlignment.Left,
        RichText = true,
    }, Parent)
end

InstanceUtility.Icon = function(Parent: Instance, Name: string, Size: number, Position: UDim2, Color: Color3)
    return InstanceUtility.Create("ImageLabel", {
        BackgroundTransparency = 1,
        Size = UDim2.fromOffset(Size, Size),
        Position = Position,
        Image = NightZSettings.Icons[Name] or "",
        ImageColor3 = Color,
    }, Parent)
end

InstanceUtility.GetHost = function(NoGethui: boolean?)
    if not NoGethui and not NightZSettings.NoGethui and typeof(gethui) == "function" then
        local ok, Host = pcall(gethui)
        if ok and Host then return Host end
    end

    local ok = pcall(function()
        return CoreGui.Name
    end)
    if ok then return CoreGui end

    return Players.LocalPlayer:WaitForChild("PlayerGui")
end

CardUtility.Create = function(Parent: Instance, Size: UDim2, Position: UDim2)
    local Card = InstanceUtility.Create("TextButton", {
        Size = Size,
        Position = Position,
        BackgroundColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = 0.07,
        AutoButtonColor = false,
        Text = "",
    }, Parent)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0, 22) }, Card)

    InstanceUtility.Create("UIGradient", {
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, NightZSettings.AccentDeep),
            ColorSequenceKeypoint.new(0.8, NightZSettings.Surface),
            ColorSequenceKeypoint.new(1, NightZSettings.Surface),
        }),
    }, Card)

    local Stroke = InstanceUtility.Create("UIStroke", {
        Color = Color3.new(1, 1, 1),
        Thickness = 1.5,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    }, Card)

    InstanceUtility.Create("UIGradient", {
        Color = ColorSequence.new(Color3.fromRGB(255, 52, 46)),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.15),
            NumberSequenceKeypoint.new(0.82, 1),
            NumberSequenceKeypoint.new(1, 1),
        }),
    }, Stroke)

    Card.MouseEnter:Connect(function()
        InstanceUtility.Tween(Stroke, 0.25, { Thickness = 2.4 })
    end)

    Card.MouseLeave:Connect(function()
        InstanceUtility.Tween(Stroke, 0.25, { Thickness = 1.5 })
    end)

    return Card
end

CardUtility.Tile = function(Card: Instance, Icon: string, Position: UDim2)
    local Tile = InstanceUtility.Create("Frame", {
        Size = UDim2.fromOffset(50, 50),
        Position = Position,
        BackgroundColor3 = NightZSettings.Accent,
        BackgroundTransparency = 0.82,
    }, Card)

    InstanceUtility.Create("UICorner", { CornerRadius = UDim.new(0, 16) }, Tile)
    InstanceUtility.Create("UIStroke", { Color = Color3.fromRGB(255, 70, 62), Transparency = 0.55 }, Tile)
    InstanceUtility.Icon(Tile, Icon, 26, UDim2.fromOffset(12, 12), NightZSettings.White)

    return Tile
end

CarUtility.GetLook = function(Part: BasePart)
    for _, Look in ipairs(NightZSettings.Looks) do
        if string.sub(Part.Name, 1, #Look.Prefix) == Look.Prefix then return Look end
    end
end

CarUtility.Paint = function(Part: BasePart)
    local Look = CarUtility.GetLook(Part)

    Part.Color = Look and Look.Color or Color3.new(1, 1, 1)
    Part.Material = Look and Enum.Material.Neon or Enum.Material.SmoothPlastic
    Part.Transparency = Look and Look.Transparency or 0
    Part.Anchored = true
    Part.CastShadow = false
end

CarUtility.AddBadge = function(Model: Model, Info: { [string]: any })
    local Plate = InstanceUtility.Create("Part", {
        Name = "Badge",
        Size = Vector3.new(0.125, 0.002, 0.125),
        CFrame = CFrame.new(Info.Position + Vector3.new(0, 0.006, 0)) * CFrame.Angles(0, 0, math.rad(NightZSettings.BadgeTilt)) * CFrame.Angles(0, math.rad(NightZSettings.BadgeSpin), 0),
        Transparency = 1,
        Anchored = true,
        CastShadow = false,
    }, Model)

    InstanceUtility.Create("Decal", { Face = Enum.NormalId.Top, Texture = NightZSettings.Logo }, Plate)
end

CarUtility.Build = function(Model: Model, Info: { [string]: any })
    local ok, Part = pcall(function()
        return InsertService:CreateMeshPartAsync(Info.Mesh, Enum.CollisionFidelity.Box, Enum.RenderFidelity.Performance)
    end)
    if not ok then return end

    Part.Name = Info.Name
    Part.Size = Info.Size
    Part.CFrame = CFrame.new(Info.Position)
    CarUtility.Paint(Part)
    Part.Parent = Model

    if string.sub(Info.Name, 1, 4) ~= "Logo" then return end

    CarUtility.AddBadge(Model, Info)
end

CarUtility.Load = function(Window: { [string]: any })
    local Model = Instance.new("Model")
    local left = #NightZSettings.CarParts
    local start = os.clock()

    for _, Info in ipairs(NightZSettings.CarParts) do
        task.spawn(function()
            CarUtility.Build(Model, Info)
            left -= 1
        end)
    end

    while left > 0 and os.clock() - start < 25 do
        task.wait(0.1)
    end

    if #Model:GetChildren() == 0 then return end

    Model.Parent = Window.Viewport

    local cf, size = Model:GetBoundingBox()
    local front = size.X > size.Z and cf.XVector or cf.ZVector

    Window.Car = {
        Model = Model,
        Center = cf.Position,
        Length = math.max(size.X, size.Z),
        Front = front * NightZSettings.FrontSign,
        Up = cf.YVector,
        Side = front:Cross(cf.YVector) * NightZSettings.SideSign * NightZSettings.FrontSign,
    }
end

CameraUtility.Copy = function(Pose: { [string]: number })
    local out = {}

    for Name, Value in pairs(Pose) do
        out[Name] = Value
    end

    return out
end

CameraUtility.Go = function(Window: { [string]: any }, Queue: { { [string]: number } })
    Window.Queue = Queue
    Window.Goal = table.remove(Queue, 1)
    Window.Speed = 1.5
end

CameraUtility.GetGap = function(Window: { [string]: any })
    local Pose = Window.Pose
    local Goal = Window.Goal

    return math.abs(Pose.Yaw - Goal.Yaw) / 60 + math.abs(Pose.Pitch - Goal.Pitch) / 40 + math.abs(Pose.Distance - Goal.Distance)
end

CameraUtility.Step = function(Window: { [string]: any }, dt: number)
    local Car = Window.Car
    if not Car then return end

    local Pose = Window.Pose
    local Goal = Window.Goal
    local moving = #Window.Queue > 0

    for Name, Value in pairs(Goal) do
        moving = moving or math.abs(Pose[Name] - Value) > 0.01
    end

    Window.Viewport.Visible = not Window.Lite and Window.Open ~= false and not Window.Sliding
    if Window.Lite then return end
    if not moving and Window.Settled == Goal then return end

    Window.Settled = if moving then nil else Goal
    Window.Speed = math.min(7, Window.Speed + dt * 9)

    local k = 1 - math.exp(-dt * Window.Speed)

    for Name, Value in pairs(Goal) do
        Pose[Name] = Pose[Name] + (Value - Pose[Name]) * k
    end

    if #Window.Queue > 0 and CameraUtility.GetGap(Window) < 0.12 then
        Window.Goal = table.remove(Window.Queue, 1)
        Window.Speed = 1.5
    end

    local yaw = math.rad(Pose.Yaw)
    local pitch = math.rad(Pose.Pitch)
    local dir = Car.Front * math.sin(yaw) * math.cos(pitch) + Car.Side * math.cos(yaw) * math.cos(pitch) + Car.Up * math.sin(pitch)
    local target = Car.Center + Car.Up * Pose.Lift * Car.Length
    local up = Pose.Pitch > 75 and Car.Front or Car.Up

    Window.Camera.FieldOfView = Pose.Fov
    Window.Camera.CFrame = CFrame.lookAt(target + dir * Pose.Distance * Car.Length, target, up)
    Window.Viewport.Position = UDim2.fromOffset(Pose.Shift, 0)
end

PageUtility.GetSlot = function(Name: string)
    if Name == "Home" then return 0 end
    if Name == "Page" then return 1 end
    if Name == "About" then return 3 end

    return 2
end

PageUtility.Create = function(Window: { [string]: any }, Name: string)
    local Page = InstanceUtility.Create("Frame", {
        Name = Name,
        Size = UDim2.fromScale(1, 1),
        Position = UDim2.fromScale(PageUtility.GetSlot(Name), 0),
        BackgroundTransparency = 1,
    }, Window.Layout)

    Window.Pages[Name] = Page

    return Page
end



PageUtility.GetPose = function(Window: { [string]: any }, Name: string)
    local Poses = NightZSettings.Poses
    local Tab = Window.TabByPage[Name]
    if not Tab and Name ~= "Page" then return Poses[Name] end

    local Pose = CameraUtility.Copy(Poses.Page)
    local step = 180 / math.max(1, #Window.Tabs)

    Pose.Yaw = Poses.Page.Yaw + step * ((Tab and Tab.Index or Window.Hover) - 1) + (Tab and NightZSettings.TabTurn or 0)

    return Pose
end

PageUtility.Show = function(Window: { [string]: any }, Name: string)
    if Window.Current == Name then return end

    local New = Window.Pages[Name]
    local Section = Window.TabByPage[Name] and "Page" or Name

    for _, Tab in ipairs(Window.Tabs) do
        Tab.Page.Visible = Tab.Page == New or Tab.PageName == Window.Current
    end

    local Old = Window.Pages[Window.Current]

    CameraUtility.Go(Window, { PageUtility.GetPose(Window, Name) })
    Window.Current = Name

    New.Position = UDim2.new(PageUtility.GetSlot(Name), 0, 0, NightZSettings.SlideDrop)
    InstanceUtility.Slide(New, { Position = UDim2.fromScale(PageUtility.GetSlot(Name), 0) })
    InstanceUtility.Slide(Old, { Position = UDim2.new(PageUtility.GetSlot(Old.Name), 0, 0, NightZSettings.SlideDrop) })
    InstanceUtility.Slide(Window.Layout, { Position = UDim2.fromScale(-PageUtility.GetSlot(Name), 0) })

    if Window.TabByPage[Old.Name] and PageUtility.GetSlot(Old.Name) == PageUtility.GetSlot(Name) then
        Old.Visible = false
    end

    task.delay(0.6, function()
        if Window.TabByPage[Old.Name] and Window.Current ~= Old.Name then
            Old.Visible = false
        end
    end)
    InstanceUtility.Tween(Window.Dim, 0.45, { BackgroundTransparency = NightZSettings.Dim[Name] or NightZSettings.Dim.Tab })
    InstanceUtility.Tween(Window.Ghost, 0.45, { TextTransparency = Name == "Home" and 0.74 or 1 })
    InstanceUtility.Tween(Window.GlowImage, 0.45, { ImageTransparency = Name == "Home" and 0.35 or 0.6 })

    for Key, Button in pairs(Window.NavButtons) do
        InstanceUtility.Tween(Button, 0.3, { TextColor3 = Key == Section and Color3.new(1, 1, 1) or NightZSettings.Muted })
    end

    WindowUtility.MovePill(Window, Section)
end

PageUtility.BuildHome = function(Window: { [string]: any })
    local Page = PageUtility.Create(Window, "Home")
    local Fonts = NightZSettings.Fonts

    InstanceUtility.Text(Page, "W E L C O M E   T O", 13, Fonts.Bold, NightZSettings.Muted, UDim2.fromOffset(46, 114))

    local Row = InstanceUtility.Create("Frame", {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(40, 132),
        AutomaticSize = Enum.AutomaticSize.XY,
    }, Page)

    InstanceUtility.Create("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 16), SortOrder = Enum.SortOrder.LayoutOrder }, Row)
    InstanceUtility.Text(Row, "SUSAN", 68, Fonts.Heavy, NightZSettings.White, UDim2.new()).LayoutOrder = 1
    InstanceUtility.Text(Row, "Z", 68, Fonts.Heavy, NightZSettings.Accent, UDim2.new()).LayoutOrder = 2
    InstanceUtility.Text(Row, "HACKING", 68, Fonts.Heavy, NightZSettings.White, UDim2.new()).LayoutOrder = 3

    InstanceUtility.Create("Frame", {
        Size = UDim2.fromOffset(50, 3),
        Position = UDim2.fromOffset(46, 238),
        BackgroundColor3 = NightZSettings.Accent,
        BorderSizePixel = 0,
    }, Page)

    InstanceUtility.Text(Page, '<font color="#EB2828">BEST</font>  ROBLOX SCRIPT IN  <font color="#EB2828">2026</font>', 15, Fonts.Bold, Color3.fromRGB(205, 205, 210), UDim2.fromOffset(110, 230))
    InstanceUtility.Text(Page, "Q U I C K   T A B S", 11, Fonts.Bold, NightZSettings.Muted, UDim2.fromOffset(44, 494))

    Window.Quick = InstanceUtility.Create("ScrollingFrame", {
        BackgroundTransparency = 1,
     