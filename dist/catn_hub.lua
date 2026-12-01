-- catn hub

local Vanta = (function(...)
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local CoreGui = game:GetService("CoreGui")
local plr = Players.LocalPlayer
local unpack = table.unpack or unpack

-- Onyx: the compact Catn Hub interface. Same calls as the old Vanta library, so every script keeps working.
local Vanta = {Version = "onyx-1.0"}
local U = {}

local SH = (function()
    local ok, env = pcall(function() return getgenv and getgenv() or _G end)
    env = (ok and type(env) == "table") and env or _G
    env.__ONYX_SHARED = env.__ONYX_SHARED or {}
    return env.__ONYX_SHARED
end)()
SH.windows = SH.windows or {}

Vanta.MissingIcons = {}
local ICONS = {

    ["a-arrow-down"] = "rbxassetid://92867583610071",
    ["a-arrow-up"] = "rbxassetid://132318504999733",
    ["a-large-small"] = "rbxassetid://111491496660216",
    ["accessibility"] = "rbxassetid://114029945302017",
    ["activity"] = "rbxassetid://94212016861936",
    ["air-vent"] = "rbxassetid://81517226012329",
    ["airplay"] = "rbxassetid://115020759309179",
    ["alarm-clock"] = "rbxassetid://126259032907535",
    ["alarm-clock-check"] = "rbxassetid://76437352099157",
    ["alarm-clock-minus"] = "rbxassetid://77364179863205",
    ["alarm-clock-off"] = "rbxassetid://97904885874823",
    ["alarm-clock-plus"] = "rbxassetid://80468822979214",
    ["alarm-smoke"] = "rbxassetid://96965448419685",
    ["album"] = "rbxassetid://127358331163602",
    ["align-center-horizontal"] = "rbxassetid://81570549209434",
    ["align-center-vertical"] = "rbxassetid://118470463752466",
    ["align-end-horizontal"] = "rbxassetid://139502909745427",
    ["align-end-vertical"] = "rbxassetid://96528869059554",
    ["align-horizontal-distribute-center"] = "rbxassetid://97220086126656",
    ["align-horizontal-distribute-end"] = "rbxassetid://106128590702022",
    ["align-horizontal-distribute-start"] = "rbxassetid://76074660002997",
    ["align-horizontal-justify-center"] = "rbxassetid://75732302772427",
    ["align-horizontal-justify-end"] = "rbxassetid://129167626402283",
    ["align-horizontal-justify-start"] = "rbxassetid://130161830325281",
    ["align-horizontal-space-around"] = "rbxassetid://91646106782950",
    ["align-horizontal-space-between"] = "rbxassetid://103886093046990",
    ["align-start-horizontal"] = "rbxassetid://125674804697729",
    ["align-start-vertical"] = "rbxassetid://105020230154823",
    ["align-vertical-distribute-center"] = "rbxassetid://93791183635525",
    ["align-vertical-distribute-end"] = "rbxassetid://139354223511433",
    ["align-vertical-distribute-start"] = "rbxassetid://74961997822126",
    ["align-vertical-justify-center"] = "rbxassetid://134754696166569",
    ["align-vertical-justify-end"] = "rbxassetid://92569381441969",
    ["align-vertical-justify-start"] = "rbxassetid://99692844572718",
    ["align-vertical-space-around"] = "rbxassetid://96206012459190",
    ["align-vertical-space-between"] = "rbxassetid://124998077349706",
    ["ambulance"] = "rbxassetid://78599995190651",
    ["ampersand"] = "rbxassetid://75272915739209",
    ["ampersands"] = "rbxassetid://126947193455996",
    ["amphora"] = "rbxassetid://137370389604364",
    ["anchor"] = "rbxassetid://92181172123618",
    ["angry"] = "rbxassetid://74237056000103",
    ["annoyed"] = "rbxassetid://80064369052011",
    ["antenna"] = "rbxassetid://99628923540956",
    ["anvil"] = "rbxassetid://100203029845919",
    ["aperture"] = "rbxassetid://83396154449972",
    ["app-window"] = "rbxassetid://93142176757189",
    ["app-window-mac"] = "rbxassetid://79587216113811",
    ["apple"] = "rbxassetid://104349242902442",
    ["archive"] = "rbxassetid://122180020814574",
    ["archive-restore"] = "rbxassetid://78956681942188",
    ["archive-x"] = "rbxassetid://75830115088395",
    ["armchair"] = "rbxassetid://105384358373973",
    ["arrow-big-down"] = "rbxassetid://81081164158885",
    ["arrow-big-down-dash"] = "rbxassetid://137987229582002",
    ["arrow-big-left"] = "rbxassetid://85973092492641",
    ["arrow-big-left-dash"] = "rbxassetid://97827621354677",
    ["arrow-big-right"] = "rbxassetid://82960676755590",
    ["arrow-big-right-dash"] = "rbxassetid://117825834972403",
    ["arrow-big-up"] = "rbxassetid://93136954756149",
    ["arrow-big-up-dash"] = "rbxassetid://99260194327483",
    ["arrow-down"] = "rbxassetid://98764963621439",
    ["arrow-down-0-1"] = "rbxassetid://120961896217875",
    ["arrow-down-1-0"] = "rbxassetid://93474255891850",
    ["arrow-down-a-z"] = "rbxassetid://99554596207900",
    ["arrow-down-from-line"] = "rbxassetid://132045845807798",
    ["arrow-down-left"] = "rbxassetid://102899325237364",
    ["arrow-down-narrow-wide"] = "rbxassetid://129105261655061",
    ["arrow-down-right"] = "rbxassetid://123109928624974",
    ["arrow-down-to-dot"] = "rbxassetid://101675355931221",
    ["arrow-down-to-line"] = "rbxassetid://87050478931254",
    ["arrow-down-up"] = "rbxassetid://85780258549577",
    ["arrow-down-wide-narrow"] = "rbxassetid://88461733425991",
    ["arrow-down-z-a"] = "rbxassetid://76115279362232",
    ["arrow-left"] = "rbxassetid://102531941843733",
    ["arrow-left-from-line"] = "rbxassetid://87857914437603",
    ["arrow-left-right"] = "rbxassetid://131324733048447",
    ["arrow-left-to-line"] = "rbxassetid://118645136026970",
    ["arrow-right"] = "rbxassetid://113692007244654",
    ["arrow-right-from-line"] = "rbxassetid://74073639809355",
    ["arrow-right-left"] = "rbxassetid://77015754304300",
    ["arrow-right-to-line"] = "rbxassetid://78632510329852",
    ["arrow-up"] = "rbxassetid://89282378235317",
    ["arrow-up-0-1"] = "rbxassetid://105257823943016",
    ["arrow-up-1-0"] = "rbxassetid://134175521693798",
    ["arrow-up-a-z"] = "rbxassetid://77763416595160",
    ["arrow-up-down"] = "rbxassetid://81019887641527",
    ["arrow-up-from-dot"] = "rbxassetid://124408496673275",
    ["arrow-up-from-line"] = "rbxassetid://95777664626453",
    ["arrow-up-left"] = "rbxassetid://123490598231261",
    ["arrow-up-narrow-wide"] = "rbxassetid://73006024672636",
    ["arrow-up-right"] = "rbxassetid://129280608535523",
    ["arrow-up-to-line"] = "rbxassetid://108818207813537",
    ["arrow-up-wide-narrow"] = "rbxassetid://87437426951568",
    ["arrow-up-z-a"] = "rbxassetid://107546173611884",
    ["arrows-up-from-line"] = "rbxassetid://133710016938621",
    ["asterisk"] = "rbxassetid://88552752106723",
    ["at-sign"] = "rbxassetid://79059152889146",
    ["atom"] = "rbxassetid://73167696981648",
    ["audio-lines"] = "rbxassetid://70930641819242",
    ["audio-waveform"] = "rbxassetid://86462036665209",
    ["award"] = "rbxassetid://132740088158419",
    ["axe"] = "rbxassetid://132405197863294",
    ["axis-3d"] = "rbxassetid://122438676546804",
    ["baby"] = "rbxassetid://93472926933440",
    ["backpack"] = "rbxassetid://140420225386018",
    ["badge"] = "rbxassetid://116620312917084",
    ["badge-alert"] = "rbxassetid://101829200081951",
    ["badge-cent"] = "rbxassetid://133345018873154",
    ["badge-check"] = "rbxassetid://76078495178149",
    ["badge-dollar-sign"] = "rbxassetid://127139803581141",
    ["badge-euro"] = "rbxassetid://120016477674659",
    ["badge-indian-rupee"] = "rbxassetid://75659682309981",
    ["badge-info"] = "rbxassetid://131995373201472",
    ["badge-japanese-yen"] = "rbxassetid://99081574588615",
    ["badge-minus"] = "rbxassetid://140321561183881",
    ["badge-percent"] = "rbxassetid://121359224294885",
    ["badge-plus"] = "rbxassetid://100325578561866",
    ["badge-pound-sterling"] = "rbxassetid://119688217279444",
    ["badge-question-mark"] = "rbxassetid://121464963737502",
    ["badge-russian-ruble"] = "rbxassetid://108839463659864",
    ["badge-swiss-franc"] = "rbxassetid://91447608372740",
    ["badge-turkish-lira"] = "rbxassetid://137839965873529",
    ["badge-x"] = "rbxassetid://122931434733842",
    ["baggage-claim"] = "rbxassetid://86922213051957",
    ["balloon"] = "rbxassetid://97489111621526",
    ["ban"] = "rbxassetid://90767043015246",
    ["banana"] = "rbxassetid://140713420056179",
    ["bandage"] = "rbxassetid://129660129590770",
    ["banknote"] = "rbxassetid://104840231536668",
    ["banknote-arrow-down"] = "rbxassetid://139366449345199",
    ["banknote-arrow-up"] = "rbxassetid://133758343082529",
    ["banknote-x"] = "rbxassetid://95348701438065",
    ["barcode"] = "rbxassetid://118473018143689",
    ["barrel"] = "rbxassetid://130647115622774",
    ["baseline"] = "rbxassetid://124677132511270",
    ["bath"] = "rbxassetid://76031400297942",
    ["battery"] = "rbxassetid://70765800346189",
    ["battery-charging"] = "rbxassetid://80139357470047",
    ["battery-full"] = "rbxassetid://70906718268972",
    ["battery-low"] = "rbxassetid://139659256984314",
    ["battery-medium"] = "rbxassetid://105934079398915",
    ["battery-plus"] = "rbxassetid://91931341486966",
    ["battery-warning"] = "rbxassetid://115230083817257",
    ["beaker"] = "rbxassetid://80902539995520",
    ["bean"] = "rbxassetid://89491967076869",
    ["bean-off"] = "rbxassetid://98164436608714",
    ["bed"] = "rbxassetid://97726529032925",
    ["bed-double"] = "rbxassetid://73820193212911",
    ["bed-single"] = "rbxassetid://113423940880634",
    ["beef"] = "rbxassetid://105850162318915",
    ["beef-off"] = "rbxassetid://99869959725200",
    ["beer"] = "rbxassetid://116404978807744",
    ["beer-off"] = "rbxassetid://120333134736361",
    ["bell"] = "rbxassetid://97392696311902",
    ["bell-dot"] = "rbxassetid://93161277118810",
    ["bell-electric"] = "rbxassetid://100277767266983",
    ["bell-minus"] = "rbxassetid://126334890449727",
    ["bell-off"] = "rbxassetid://78560046118930",
    ["bell-plus"] = "rbxassetid://77014333795836",
    ["bell-ring"] = "rbxassetid://94612128913941",
    ["between-horizontal-end"] = "rbxassetid://81602774794322",
    ["between-horizontal-start"] = "rbxassetid://76112384929846",
    ["between-vertical-end"] = "rbxassetid://72817612571631",
    ["between-vertical-start"] = "rbxassetid://85278312190301",
    ["biceps-flexed"] = "rbxassetid://82004462003936",
    ["bike"] = "rbxassetid://102930322246035",
    ["binary"] = "rbxassetid://91751953950088",
    ["binoculars"] = "rbxassetid://101460003267896",
    ["biohazard"] = "rbxassetid://95956532900432",
    ["bird"] = "rbxassetid://132284145117371",
    ["birdhouse"] = "rbxassetid://83999157401433",
    ["bitcoin"] = "rbxassetid://95459240442938",
    ["blend"] = "rbxassetid://111679612185257",
    ["blinds"] = "rbxassetid://71164165283925",
    ["blocks"] = "rbxassetid://72212693357737",
    ["bluetooth"] = "rbxassetid://90506573139443",
    ["bluetooth-connected"] = "rbxassetid://96315134002985",
    ["bluetooth-off"] = "rbxassetid://80600044218117",
    ["bluetooth-searching"] = "rbxassetid://100673019606426",
    ["bold"] = "rbxassetid://116141470019166",
    ["bolt"] = "rbxassetid://102881251417484",
    ["bomb"] = "rbxassetid://139223800924636",
    ["bone"] = "rbxassetid://111242153474115",
    ["book"] = "rbxassetid://125383279695672",
    ["book-a"] = "rbxassetid://104067275658465",
    ["book-alert"] = "rbxassetid://124159928044853",
    ["book-audio"] = "rbxassetid://109208148317037",
    ["book-check"] = "rbxassetid://115999656081696",
    ["book-copy"] = "rbxassetid://108543407492005",
    ["book-dashed"] = "rbxassetid://127430784795958",
    ["book-down"] = "rbxassetid://101011730128222",
    ["book-headphones"] = "rbxassetid://108670200799574",
    ["book-heart"] = "rbxassetid://112788845135284",
    ["book-image"] = "rbxassetid://80808285757226",
    ["book-key"] = "rbxassetid://116024426170705",
    ["book-lock"] = "rbxassetid://118765061220571",
    ["book-marked"] = "rbxassetid://73211024251780",
    ["book-minus"] = "rbxassetid://112724962046282",
    ["book-open"] = "rbxassetid://129845326810392",
    ["book-open-check"] = "rbxassetid://130848362492667",
    ["book-open-text"] = "rbxassetid://100629528672195",
    ["book-plus"] = "rbxassetid://140267785051233",
    ["book-search"] = "rbxassetid://132585409504950",
    ["book-text"] = "rbxassetid://94011772484232",
    ["book-type"] = "rbxassetid://97817304725443",
    ["book-up"] = "rbxassetid://98640174079190",
    ["book-up-2"] = "rbxassetid://130161620853665",
    ["book-user"] = "rbxassetid://128489189240523",
    ["book-x"] = "rbxassetid://118754548186537",
    ["bookmark"] = "rbxassetid://121093149326239",
    ["bookmark-check"] = "rbxassetid://93940443347986",
    ["bookmark-minus"] = "rbxassetid://96807096039910",
    ["bookmark-plus"] = "rbxassetid://121469724491615",
    ["bookmark-x"] = "rbxassetid://112272342584706",
    ["boom-box"] = "rbxassetid://99901322535868",
    ["bot"] = "rbxassetid://80451686744860",
    ["bot-message-square"] = "rbxassetid://96145330292478",
    ["bot-off"] = "rbxassetid://140417690560013",
    ["bottle-wine"] = "rbxassetid://131675403196921",
    ["bow-arrow"] = "rbxassetid://124089655150375",
    ["box"] = "rbxassetid://101768155599700",
    ["boxes"] = "rbxassetid://136372617578355",
    ["braces"] = "rbxassetid://117761094704041",
    ["brackets"] = "rbxassetid://74368995728099",
    ["brain"] = "rbxassetid://92424107303177",
    ["brain-circuit"] = "rbxassetid://70547962410202",
    ["brain-cog"] = "rbxassetid://132039205501538",
    ["brick-wall"] = "rbxassetid://112878522258821",
    ["brick-wall-fire"] = "rbxassetid://92980588705520",
    ["brick-wall-shield"] = "rbxassetid://75954432775071",
    ["briefcase"] = "rbxassetid://96754188164225",
    ["briefcase-business"] = "rbxassetid://129135125207283",
    ["briefcase-conveyor-belt"] = "rbxassetid://108665725653714",
    ["briefcase-medical"] = "rbxassetid://119917756334087",
    ["bring-to-front"] = "rbxassetid://132975903553748",
    ["brush"] = "rbxassetid://127035535799640",
    ["brush-cleaning"] = "rbxassetid://71728977448805",
    ["bubbles"] = "rbxassetid://106183424168227",
    ["bug"] = "rbxassetid://83626408925438",
    ["bug-off"] = "rbxassetid://88020025049245",
    ["bug-play"] = "rbxassetid://80107955888092",
    ["building"] = "rbxassetid://110616258983082",
    ["building-2"] = "rbxassetid://77873775611951",
    ["bus"] = "rbxassetid://133798469717463",
    ["bus-front"] = "rbxassetid://89863432456045",
    ["cable"] = "rbxassetid://128449944504901",
    ["cable-car"] = "rbxassetid://128643682205596",
    ["cake"] = "rbxassetid://103131590503275",
    ["cake-slice"] = "rbxassetid://136769828413242",
    ["calculator"] = "rbxassetid://74915716529646",
    ["calendar"] = "rbxassetid://114792700814035",
    ["calendar-1"] = "rbxassetid://98458364171044",
    ["calendar-arrow-down"] = "rbxassetid://108415736543437",
    ["calendar-arrow-up"] = "rbxassetid://70574654109118",
    ["calendar-check"] = "rbxassetid://71551019465748",
    ["calendar-check-2"] = "rbxassetid://120231170248276",
    ["calendar-clock"] = "rbxassetid://119132152594595",
    ["calendar-cog"] = "rbxassetid://122402172360287",
    ["calendar-days"] = "rbxassetid://99072017568595",
    ["calendar-fold"] = "rbxassetid://117368871270394",
    ["calendar-heart"] = "rbxassetid://88839008103676",
    ["calendar-minus"] = "rbxassetid://137354318924383",
    ["calendar-minus-2"] = "rbxassetid://98846170279891",
    ["calendar-off"] = "rbxassetid://109726151749217",
    ["calendar-plus"] = "rbxassetid://125266115249843",
    ["calendar-plus-2"] = "rbxassetid://112264562093883",
    ["calendar-range"] = "rbxassetid://103641849247576",
    ["calendar-search"] = "rbxassetid://92010083223634",
    ["calendar-sync"] = "rbxassetid://78082218499697",
    ["calendar-x"] = "rbxassetid://106703374806500",
    ["calendar-x-2"] = "rbxassetid://107518051061147",
    ["calendars"] = "rbxassetid://130944763042289",
    ["camera"] = "rbxassetid://79950339943067",
    ["camera-off"] = "rbxassetid://81057636835256",
    ["candy"] = "rbxassetid://107812129154678",
    ["candy-cane"] = "rbxassetid://71689468772492",
    ["candy-off"] = "rbxassetid://110232752314832",
    ["cannabis"] = "rbxassetid://98792006538601",
    ["cannabis-off"] = "rbxassetid://101938500363812",
    ["captions"] = "rbxassetid://104960225031445",
    ["captions-off"] = "rbxassetid://105223545364193",
    ["car"] = "rbxassetid://121065933462582",
    ["car-front"] = "rbxassetid://87380942739063",
    ["car-taxi-front"] = "rbxassetid://122455403384057",
    ["caravan"] = "rbxassetid://120070979471783",
    ["card-sim"] = "rbxassetid://134490550095771",
    ["carrot"] = "rbxassetid://119118221444304",
    ["case-lower"] = "rbxassetid://129303130603241",
    ["case-sensitive"] = "rbxassetid://125410273293056",
    ["case-upper"] = "rbxassetid://111633433531325",
    ["cassette-tape"] = "rbxassetid://137065788934157",
    ["cast"] = "rbxassetid://98202245922071",
    ["castle"] = "rbxassetid://119275077187784",
    ["cat"] = "rbxassetid://124252153404931",
    ["cctv"] = "rbxassetid://99979894766624",
    ["cctv-off"] = "rbxassetid://75925370187295",
    ["chart-area"] = "rbxassetid://123446436762366",
    ["chart-bar"] = "rbxassetid://105389816384108",
    ["chart-bar-big"] = "rbxassetid://72336824986044",
    ["chart-bar-decreasing"] = "rbxassetid://107217459044963",
    ["chart-bar-increasing"] = "rbxassetid://88268905998571",
    ["chart-bar-stacked"] = "rbxassetid://98478751113024",
    ["chart-candlestick"] = "rbxassetid://125676898615697",
    ["chart-column"] = "rbxassetid://97915995538580",
    ["chart-column-big"] = "rbxassetid://98598733210787",
    ["chart-column-decreasing"] = "rbxassetid://73586137373563",
    ["chart-column-increasing"] = "rbxassetid://120421615068601",
    ["chart-column-stacked"] = "rbxassetid://86031449675105",
    ["chart-gantt"] = "rbxassetid://88811660555940",
    ["chart-line"] = "rbxassetid://101833156055618",
    ["chart-network"] = "rbxassetid://104027882693561",
    ["chart-no-axes-column"] = "rbxassetid://94078751170351",
    ["chart-no-axes-column-decreasing"] = "rbxassetid://123371717192542",
    ["chart-no-axes-column-increasing"] = "rbxassetid://140383830943049",
    ["chart-no-axes-combined"] = "rbxassetid://121424233161912",
    ["chart-no-axes-gantt"] = "rbxassetid://131936541106368",
    ["chart-pie"] = "rbxassetid://113412261630136",
    ["chart-scatter"] = "rbxassetid://108217585014571",
    ["chart-spline"] = "rbxassetid://90307460742494",
    ["check"] = "rbxassetid://93898873302694",
    ["check-check"] = "rbxassetid://95183312173858",
    ["check-line"] = "rbxassetid://115122343485290",
    ["chef-hat"] = "rbxassetid://121744015002573",
    ["cherry"] = "rbxassetid://139519182403183",
    ["chess-bishop"] = "rbxassetid://121701705580238",
    ["chess-king"] = "rbxassetid://90885687223462",
    ["chess-knight"] = "rbxassetid://96467707042169",
    ["chess-pawn"] = "rbxassetid://111318574652751",
    ["chess-queen"] = "rbxassetid://98304702099749",
    ["chess-rook"] = "rbxassetid://76223925830262",
    ["chevron-down"] = "rbxassetid://134243273101015",
    ["chevron-first"] = "rbxassetid://105243363790238",
    ["chevron-last"] = "rbxassetid://89268452603731",
    ["chevron-left"] = "rbxassetid://73780377692148",
    ["chevron-right"] = "rbxassetid://92473583511724",
    ["chevron-up"] = "rbxassetid://122444883127455",
    ["chevrons-down"] = "rbxassetid://100524612205956",
    ["chevrons-down-up"] = "rbxassetid://139404716013205",
    ["chevrons-left"] = "rbxassetid://82617201744347",
    ["chevrons-left-right"] = "rbxassetid://87910685945204",
    ["chevrons-left-right-ellipsis"] = "rbxassetid://125035817741526",
    ["chevrons-right"] = "rbxassetid://139121276490483",
    ["chevrons-right-left"] = "rbxassetid://87149546686569",
    ["chevrons-up"] = "rbxassetid://100467452364672",
    ["chevrons-up-down"] = "rbxassetid://131833120209646",
    ["chromium"] = "rbxassetid://128165143739006",
    ["church"] = "rbxassetid://113714744350666",
    ["cigarette"] = "rbxassetid://137149549886852",
    ["cigarette-off"] = "rbxassetid://77797883078452",
    ["circle"] = "rbxassetid://130359823580534",
    ["circle-alert"] = "rbxassetid://83898160590116",
    ["circle-arrow-down"] = "rbxassetid://95901860261344",
    ["circle-arrow-left"] = "rbxassetid://102148876968988",
    ["circle-arrow-out-down-left"] = "rbxassetid://140598097856694",
    ["circle-arrow-out-down-right"] = "rbxassetid://119952801379305",
    ["circle-arrow-out-up-left"] = "rbxassetid://132858212688303",
    ["circle-arrow-out-up-right"] = "rbxassetid://81783743753173",
    ["circle-arrow-right"] = "rbxassetid://70786767999559",
    ["circle-arrow-up"] = "rbxassetid://84395128546494",
    ["circle-check"] = "rbxassetid://85262178816537",
    ["circle-check-big"] = "rbxassetid://93202927221730",
    ["circle-chevron-down"] = "rbxassetid://137069490345718",
    ["circle-chevron-left"] = "rbxassetid://130250009740827",
    ["circle-chevron-right"] = "rbxassetid://125943696958495",
    ["circle-chevron-up"] = "rbxassetid://111223574026321",
    ["circle-dashed"] = "rbxassetid://126799443883746",
    ["circle-divide"] = "rbxassetid://106398997754208",
    ["circle-dollar-sign"] = "rbxassetid://91106238890387",
    ["circle-dot"] = "rbxassetid://82947033619201",
    ["circle-dot-dashed"] = "rbxassetid://111451232827180",
    ["circle-ellipsis"] = "rbxassetid://91687150884779",
    ["circle-equal"] = "rbxassetid://95133963751438",
    ["circle-fading-arrow-up"] = "rbxassetid://104648212910336",
    ["circle-fading-plus"] = "rbxassetid://91847890443490",
    ["circle-gauge"] = "rbxassetid://108157549473765",
    ["circle-minus"] = "rbxassetid://133556159576809",
    ["circle-off"] = "rbxassetid://97923456918886",
    ["circle-parking"] = "rbxassetid://124034962915196",
    ["circle-parking-off"] = "rbxassetid://128369410981252",
    ["circle-pause"] = "rbxassetid://139337739700879",
    ["circle-percent"] = "rbxassetid://133311912860256",
    ["circle-pile"] = "rbxassetid://116353155251541",
    ["circle-play"] = "rbxassetid://120408917249739",
    ["circle-plus"] = "rbxassetid://113157136350384",
    ["circle-pound-sterling"] = "rbxassetid://105476153083828",
    ["circle-power"] = "rbxassetid://140676030155098",
    ["circle-question-mark"] = "rbxassetid://97516698664325",
    ["circle-slash"] = "rbxassetid://125206439913049",
    ["circle-slash-2"] = "rbxassetid://136766902186549",
    ["circle-small"] = "rbxassetid://73685402843600",
    ["circle-star"] = "rbxassetid://120318414957104",
    ["circle-stop"] = "rbxassetid://87400503942659",
    ["circle-user"] = "rbxassetid://136220511671311",
    ["circle-user-round"] = "rbxassetid://95489465399880",
    ["circle-x"] = "rbxassetid://76821953846248",
    ["circuit-board"] = "rbxassetid://107695264369312",
    ["citrus"] = "rbxassetid://139018222976433",
    ["clapperboard"] = "rbxassetid://132660667070200",
    ["clipboard"] = "rbxassetid://89601995828423",
    ["clipboard-check"] = "rbxassetid://92649798577170",
    ["clipboard-clock"] = "rbxassetid://123957515687745",
    ["clipboard-copy"] = "rbxassetid://125851897718493",
    ["clipboard-list"] = "rbxassetid://96460215958908",
    ["clipboard-minus"] = "rbxassetid://107968008485671",
    ["clipboard-paste"] = "rbxassetid://74382068849983",
    ["clipboard-pen"] = "rbxassetid://75290966822953",
    ["clipboard-pen-line"] = "rbxassetid://77711589791615",
    ["clipboard-plus"] = "rbxassetid://134285318675662",
    ["clipboard-type"] = "rbxassetid://89949374318028",
    ["clipboard-x"] = "rbxassetid://102222456890103",
    ["clock"] = "rbxassetid://121808839832144",
    ["clock-1"] = "rbxassetid://129363225422045",
    ["clock-10"] = "rbxassetid://104332695855541",
    ["clock-11"] = "rbxassetid://119023205186105",
    ["clock-12"] = "rbxassetid://117789618723068",
    ["clock-2"] = "rbxassetid://134710777209413",
    ["clock-3"] = "rbxassetid://136385631189327",
    ["clock-4"] = "rbxassetid://121808839832144",
    ["clock-5"] = "rbxassetid://85082019959457",
    ["clock-6"] = "rbxassetid://71009733505593",
    ["clock-7"] = "rbxassetid://103111188546225",
    ["clock-8"] = "rbxassetid://110059272125337",
    ["clock-9"] = "rbxassetid://77610027126437",
    ["clock-alert"] = "rbxassetid://97157344465162",
    ["clock-arrow-down"] = "rbxassetid://92349314416042",
    ["clock-arrow-up"] = "rbxassetid://111484286332629",
    ["clock-check"] = "rbxassetid://85231630218857",
    ["clock-fading"] = "rbxassetid://93205297285245",
    ["clock-plus"] = "rbxassetid://93367709263150",
    ["closed-caption"] = "rbxassetid://99832644030788",
    ["cloud"] = "rbxassetid://121226497050352",
    ["cloud-alert"] = "rbxassetid://91967273658626",
    ["cloud-backup"] = "rbxassetid://111649579696132",
    ["cloud-check"] = "rbxassetid://97318598202432",
    ["cloud-cog"] = "rbxassetid://96497764065749",
    ["cloud-download"] = "rbxassetid://121435581993566",
    ["cloud-drizzle"] = "rbxassetid://139525315752605",
    ["cloud-fog"] = "rbxassetid://76650233148776",
    ["cloud-hail"] = "rbxassetid://72320462748242",
    ["cloud-lightning"] = "rbxassetid://133517088924849",
    ["cloud-moon"] = "rbxassetid://71938114737914",
    ["cloud-moon-rain"] = "rbxassetid://127667837827018",
    ["cloud-off"] = "rbxassetid://131907154501444",
    ["cloud-rain"] = "rbxassetid://105547081967408",
    ["cloud-rain-wind"] = "rbxassetid://107414583736721",
    ["cloud-snow"] = "rbxassetid://72307126270226",
    ["cloud-sun"] = "rbxassetid://86114208148727",
    ["cloud-sun-rain"] = "rbxassetid://99041604425705",
    ["cloud-sync"] = "rbxassetid://79393911188593",
    ["cloud-upload"] = "rbxassetid://93307473217005",
    ["cloudy"] = "rbxassetid://105360479023346",
    ["clover"] = "rbxassetid://74925550436750",
    ["club"] = "rbxassetid://108490365816628",
    ["code"] = "rbxassetid://107380207681249",
    ["code-xml"] = "rbxassetid://130150477351734",
    ["codepen"] = "rbxassetid://135643965971885",
    ["codesandbox"] = "rbxassetid://106911852964823",
    ["coffee"] = "rbxassetid://106864403231093",
    ["cog"] = "rbxassetid://116544501716299",
    ["coins"] = "rbxassetid://116510979641930",
    ["columns-2"] = "rbxassetid://113004100221850",
    ["columns-3"] = "rbxassetid://115223357399375",
    ["columns-3-cog"] = "rbxassetid://121589691981064",
    ["columns-4"] = "rbxassetid://130807991968419",
    ["combine"] = "rbxassetid://79908476334048",
    ["command"] = "rbxassetid://93648221906330",
    ["compass"] = "rbxassetid://115123411028382",
    ["component"] = "rbxassetid://110027788875080",
    ["computer"] = "rbxassetid://77480056459407",
    ["concierge-bell"] = "rbxassetid://140384259310436",
    ["cone"] = "rbxassetid://97759550688437",
    ["construction"] = "rbxassetid://106539489968173",
    ["contact"] = "rbxassetid://75868297719012",
    ["contact-round"] = "rbxassetid://71907624112229",
    ["container"] = "rbxassetid://91507237573499",
    ["contrast"] = "rbxassetid://112796643981497",
    ["cookie"] = "rbxassetid://73159504540002",
    ["cooking-pot"] = "rbxassetid://94959783129799",
    ["copy"] = "rbxassetid://78979572434545",
    ["copy-check"] = "rbxassetid://91177247988892",
    ["copy-minus"] = "rbxassetid://109524509933035",
    ["copy-plus"] = "rbxassetid://113618379616952",
    ["copy-slash"] = "rbxassetid://93805787810390",
    ["copy-x"] = "rbxassetid://106557557978061",
    ["copyleft"] = "rbxassetid://78559055698593",
    ["copyright"] = "rbxassetid://129433635747111",
    ["corner-down-left"] = "rbxassetid://90473561177832",
    ["corner-down-right"] = "rbxassetid://86512767702085",
    ["corner-left-down"] = "rbxassetid://139876989150630",
    ["corner-left-up"] = "rbxassetid://126228268096099",
    ["corner-right-down"] = "rbxassetid://89237035551302",
    ["corner-right-up"] = "rbxassetid://112851237026705",
    ["corner-up-left"] = "rbxassetid://84669279763024",
    ["corner-up-right"] = "rbxassetid://115099889693145",
    ["cpu"] = "rbxassetid://77549309870247",
    ["creative-commons"] = "rbxassetid://90408210735312",
    ["credit-card"] = "rbxassetid://99163352872346",
    ["croissant"] = "rbxassetid://130710485559420",
    ["crop"] = "rbxassetid://116344601101413",
    ["cross"] = "rbxassetid://101833377863588",
    ["crosshair"] = "rbxassetid://134242818164054",
    ["crown"] = "rbxassetid://127843403295538",
    ["cuboid"] = "rbxassetid://75618807946111",
    ["cup-soda"] = "rbxassetid://121098640829562",
    ["currency"] = "rbxassetid://90551250119972",
    ["cylinder"] = "rbxassetid://90569677179169",
    ["dam"] = "rbxassetid://76874486231393",
    ["database"] = "rbxassetid://126791525623846",
    ["database-backup"] = "rbxassetid://103403210984699",
    ["database-search"] = "rbxassetid://92017137080138",
    ["database-zap"] = "rbxassetid://131199921258418",
    ["decimals-arrow-left"] = "rbxassetid://120198500638749",
    ["decimals-arrow-right"] = "rbxassetid://118263047146797",
    ["delete"] = "rbxassetid://126279426372342",
    ["dessert"] = "rbxassetid://71508133278830",
    ["diameter"] = "rbxassetid://97429051503783",
    ["diamond"] = "rbxassetid://105846996304890",
    ["diamond-minus"] = "rbxassetid://128989071438290",
    ["diamond-percent"] = "rbxassetid://107717860105959",
    ["diamond-plus"] = "rbxassetid://134701163723675",
    ["dice-1"] = "rbxassetid://112650149591038",
    ["dice-2"] = "rbxassetid://112278274566793",
    ["dice-3"] = "rbxassetid://118526270626312",
    ["dice-4"] = "rbxassetid://113365650364004",
    ["dice-5"] = "rbxassetid://72768312430593",
    ["dice-6"] = "rbxassetid://85376239182543",
    ["dices"] = "rbxassetid://81268120302865",
    ["diff"] = "rbxassetid://135052708609715",
    ["disc"] = "rbxassetid://101908120120777",
    ["disc-2"] = "rbxassetid://91419420404185",
    ["disc-3"] = "rbxassetid://135470554736048",
    ["disc-album"] = "rbxassetid://74693460404344",
    ["divide"] = "rbxassetid://136678191878278",
    ["dna"] = "rbxassetid://74007982981741",
    ["dna-off"] = "rbxassetid://89612426361540",
    ["dock"] = "rbxassetid://121997427160252",
    ["dog"] = "rbxassetid://71920105558570",
    ["dollar-sign"] = "rbxassetid://127320961224019",
    ["donut"] = "rbxassetid://72204922742657",
    ["door-closed"] = "rbxassetid://136249099949073",
    ["door-closed-locked"] = "rbxassetid://74027613267551",
    ["door-open"] = "rbxassetid://91306356501736",
    ["dot"] = "rbxassetid://137321056643916",
    ["download"] = "rbxassetid://134814648082393",
    ["drafting-compass"] = "rbxassetid://99701976182841",
    ["drama"] = "rbxassetid://110297795801577",
    ["dribbble"] = "rbxassetid://80231809663849",
    ["drill"] = "rbxassetid://108644821412796",
    ["drone"] = "rbxassetid://117299095794783",
    ["droplet"] = "rbxassetid://100597455015098",
    ["droplet-off"] = "rbxassetid://119365002225172",
    ["droplets"] = "rbxassetid://140111846025180",
    ["drum"] = "rbxassetid://136979060344890",
    ["drumstick"] = "rbxassetid://104662462521709",
    ["dumbbell"] = "rbxassetid://80277236776212",
    ["ear"] = "rbxassetid://121894949934209",
    ["ear-off"] = "rbxassetid://87421916192807",
    ["earth"] = "rbxassetid://76231597751076",
    ["earth-lock"] = "rbxassetid://88814147073745",
    ["eclipse"] = "rbxassetid://114829622118222",
    ["egg"] = "rbxassetid://117851493400222",
    ["egg-fried"] = "rbxassetid://90622538210545",
    ["egg-off"] = "rbxassetid://92288321309285",
    ["ellipse"] = "rbxassetid://71559658267482",
    ["ellipsis"] = "rbxassetid://140019550645825",
    ["ellipsis-vertical"] = "rbxassetid://117978708573781",
    ["equal"] = "rbxassetid://123467780715624",
    ["equal-approximately"] = "rbxassetid://105382689698323",
    ["equal-not"] = "rbxassetid://76864449458032",
    ["eraser"] = "rbxassetid://133957773112410",
    ["ethernet-port"] = "rbxassetid://75391715149314",
    ["euro"] = "rbxassetid://72229646524456",
    ["ev-charger"] = "rbxassetid://97906158859623",
    ["expand"] = "rbxassetid://137492887754537",
    ["external-link"] = "rbxassetid://129331830773832",
    ["eye"] = "rbxassetid://100033680381365",
    ["eye-closed"] = "rbxassetid://111063268625789",
    ["eye-off"] = "rbxassetid://135928786788378",
    ["facebook"] = "rbxassetid://72098528632192",
    ["factory"] = "rbxassetid://102170024318039",
    ["fan"] = "rbxassetid://78391400440696",
    ["fast-forward"] = "rbxassetid://121615540167909",
    ["feather"] = "rbxassetid://91872927606406",
    ["fence"] = "rbxassetid://123451565578029",
    ["ferris-wheel"] = "rbxassetid://79729205796176",
    ["figma"] = "rbxassetid://134182122852301",
    ["file"] = "rbxassetid://74748492079329",
    ["file-archive"] = "rbxassetid://77018106869967",
    ["file-axis-3d"] = "rbxassetid://133912328009885",
    ["file-badge"] = "rbxassetid://74564895394477",
    ["file-box"] = "rbxassetid://119264004071690",
    ["file-braces"] = "rbxassetid://95314128621234",
    ["file-braces-corner"] = "rbxassetid://77253337986109",
    ["file-chart-column"] = "rbxassetid://82048481252560",
    ["file-chart-column-increasing"] = "rbxassetid://134449481172067",
    ["file-chart-line"] = "rbxassetid://71954360551345",
    ["file-chart-pie"] = "rbxassetid://81072193564497",
    ["file-check"] = "rbxassetid://82604001452455",
    ["file-check-corner"] = "rbxassetid://76295552859171",
    ["file-clock"] = "rbxassetid://102325208830990",
    ["file-code"] = "rbxassetid://130978036895504",
    ["file-code-corner"] = "rbxassetid://78293841184371",
    ["file-cog"] = "rbxassetid://101385347151368",
    ["file-diff"] = "rbxassetid://96147216772241",
    ["file-digit"] = "rbxassetid://89220220354580",
    ["file-down"] = "rbxassetid://120650154178290",
    ["file-exclamation-point"] = "rbxassetid://102821865889635",
    ["file-headphone"] = "rbxassetid://100533735901986",
    ["file-heart"] = "rbxassetid://132214916401696",
    ["file-image"] = "rbxassetid://123334057511782",
    ["file-input"] = "rbxassetid://124728604166044",
    ["file-key"] = "rbxassetid://118790255921100",
    ["file-lock"] = "rbxassetid://72170228691242",
    ["file-minus"] = "rbxassetid://111014798459222",
    ["file-minus-corner"] = "rbxassetid://119263271735124",
    ["file-music"] = "rbxassetid://134948051536671",
    ["file-output"] = "rbxassetid://92146832572911",
    ["file-pen"] = "rbxassetid://79556179730240",
    ["file-pen-line"] = "rbxassetid://104622936345006",
    ["file-play"] = "rbxassetid://89006821567838",
    ["file-plus"] = "rbxassetid://78881710800060",
    ["file-plus-corner"] = "rbxassetid://76544604043974",
    ["file-question-mark"] = "rbxassetid://127617422859576",
    ["file-scan"] = "rbxassetid://129480105228213",
    ["file-search"] = "rbxassetid://97780235974933",
    ["file-search-corner"] = "rbxassetid://90974165234008",
    ["file-signal"] = "rbxassetid://122070252538165",
    ["file-sliders"] = "rbxassetid://85787771732439",
    ["file-spreadsheet"] = "rbxassetid://134501869359270",
    ["file-stack"] = "rbxassetid://138929929862605",
    ["file-symlink"] = "rbxassetid://91865722036510",
    ["file-terminal"] = "rbxassetid://116757454755476",
    ["file-text"] = "rbxassetid://90496405707281",
    ["file-type"] = "rbxassetid://115272552799361",
    ["file-type-corner"] = "rbxassetid://124902230275209",
    ["file-up"] = "rbxassetid://131173039312748",
    ["file-user"] = "rbxassetid://99552018455009",
    ["file-video-camera"] = "rbxassetid://81719056173960",
    ["file-volume"] = "rbxassetid://111264764438958",
    ["file-x"] = "rbxassetid://107333775515154",
    ["file-x-corner"] = "rbxassetid://87554136773609",
    ["files"] = "rbxassetid://102806336233202",
    ["film"] = "rbxassetid://120978945609706",
    ["fingerprint"] = "rbxassetid://112173305232811",
    ["fingerprint-pattern"] = "rbxassetid://80934710831288",
    ["fire-extinguisher"] = "rbxassetid://111643493006960",
    ["fish"] = "rbxassetid://124360663785796",
    ["fish-off"] = "rbxassetid://89756724887508",
    ["fish-symbol"] = "rbxassetid://118475177681618",
    ["fishing-hook"] = "rbxassetid://121038780855899",
    ["fishing-rod"] = "rbxassetid://71754848048049",
    ["flag"] = "rbxassetid://78183383236196",
    ["flag-off"] = "rbxassetid://112944528856799",
    ["flag-triangle-left"] = "rbxassetid://88045221285272",
    ["flag-triangle-right"] = "rbxassetid://108292480304566",
    ["flame"] = "rbxassetid://98218034436456",
    ["flame-kindling"] = "rbxassetid://139728976917928",
    ["flashlight"] = "rbxassetid://100286985600444",
    ["flashlight-off"] = "rbxassetid://79780362871740",
    ["flask-conical"] = "rbxassetid://128406680901165",
    ["flask-conical-off"] = "rbxassetid://112597970025298",
    ["flask-round"] = "rbxassetid://127508287324940",
    ["flip-horizontal"] = "rbxassetid://122937530107837",
    ["flip-horizontal-2"] = "rbxassetid://103726993598186",
    ["flip-vertical"] = "rbxassetid://108003917346888",
    ["flip-vertical-2"] = "rbxassetid://103836358956328",
    ["flower"] = "rbxassetid://86129438272762",
    ["flower-2"] = "rbxassetid://72934574245145",
    ["focus"] = "rbxassetid://87493973153317",
    ["fold-horizontal"] = "rbxassetid://92835712442240",
    ["fold-vertical"] = "rbxassetid://108873727253656",
    ["folder"] = "rbxassetid://80846616596607",
    ["folder-archive"] = "rbxassetid://97312009460206",
    ["folder-check"] = "rbxassetid://128492920904557",
    ["folder-clock"] = "rbxassetid://111964836738545",
    ["folder-closed"] = "rbxassetid://118286209350843",
    ["folder-code"] = "rbxassetid://70624096349370",
    ["folder-cog"] = "rbxassetid://85299519462846",
    ["folder-dot"] = "rbxassetid://138687772725278",
    ["folder-down"] = "rbxassetid://118044108459225",
    ["folder-git"] = "rbxassetid://121885778095158",
    ["folder-git-2"] = "rbxassetid://101394054141166",
    ["folder-heart"] = "rbxassetid://79104747211105",
    ["folder-input"] = "rbxassetid://90699920697871",
    ["folder-kanban"] = "rbxassetid://78313285104072",
    ["folder-key"] = "rbxassetid://85270407596791",
    ["folder-lock"] = "rbxassetid://119201572260567",
    ["folder-minus"] = "rbxassetid://85648718999010",
    ["folder-open"] = "rbxassetid://76018996254888",
    ["folder-open-dot"] = "rbxassetid://74741494767354",
    ["folder-output"] = "rbxassetid://101532447937612",
    ["folder-pen"] = "rbxassetid://112770491173911",
    ["folder-plus"] = "rbxassetid://91865663406119",
    ["folder-root"] = "rbxassetid://103333751154693",
    ["folder-search"] = "rbxassetid://110568075123861",
    ["folder-search-2"] = "rbxassetid://71276453442655",
    ["folder-symlink"] = "rbxassetid://127485747227189",
    ["folder-sync"] = "rbxassetid://91544602659796",
    ["folder-tree"] = "rbxassetid://85577554337861",
    ["folder-up"] = "rbxassetid://72008269765857",
    ["folder-x"] = "rbxassetid://91699618247635",
    ["folders"] = "rbxassetid://110351216219061",
    ["footprints"] = "rbxassetid://139192589041315",
    ["forklift"] = "rbxassetid://72030930983101",
    ["form"] = "rbxassetid://72999643971000",
    ["forward"] = "rbxassetid://97545944739523",
    ["frame"] = "rbxassetid://109080612832751",
    ["framer"] = "rbxassetid://108384807262391",
    ["frown"] = "rbxassetid://124407301067982",
    ["fuel"] = "rbxassetid://106447647274511",
    ["fullscreen"] = "rbxassetid://77793665526178",
    ["funnel"] = "rbxassetid://108829540827529",
    ["funnel-plus"] = "rbxassetid://100780233821928",
    ["funnel-x"] = "rbxassetid://70984385812555",
    ["gallery-horizontal"] = "rbxassetid://80004001442122",
    ["gallery-horizontal-end"] = "rbxassetid://74672430161161",
    ["gallery-thumbnails"] = "rbxassetid://136219289862706",
    ["gallery-vertical"] = "rbxassetid://119299431466725",
    ["gallery-vertical-end"] = "rbxassetid://106461402088317",
    ["gamepad"] = "rbxassetid://121607283959010",
    ["gamepad-2"] = "rbxassetid://92483947987410",
    ["gamepad-directional"] = "rbxassetid://84342305212226",
    ["gauge"] = "rbxassetid://110273524101447",
    ["gavel"] = "rbxassetid://78952298198456",
    ["gem"] = "rbxassetid://112904952151156",
    ["georgian-lari"] = "rbxassetid://98084432591687",
    ["ghost"] = "rbxassetid://113822048130017",
    ["gift"] = "rbxassetid://109855212076373",
    ["git-branch"] = "rbxassetid://90490195516649",
    ["git-branch-minus"] = "rbxassetid://97385010649411",
    ["git-branch-plus"] = "rbxassetid://125944221134316",
    ["git-commit-horizontal"] = "rbxassetid://133646041800147",
    ["git-commit-vertical"] = "rbxassetid://122098032990350",
    ["git-compare"] = "rbxassetid://91945124438792",
    ["git-compare-arrows"] = "rbxassetid://84874426520216",
    ["git-fork"] = "rbxassetid://89954992404765",
    ["git-graph"] = "rbxassetid://86166832019304",
    ["git-merge"] = "rbxassetid://131833355158059",
    ["git-merge-conflict"] = "rbxassetid://85677801675703",
    ["git-pull-request"] = "rbxassetid://138463010991471",
    ["git-pull-request-arrow"] = "rbxassetid://94507974577439",
    ["git-pull-request-closed"] = "rbxassetid://78070600389091",
    ["git-pull-request-create"] = "rbxassetid://105929577383926",
    ["git-pull-request-create-arrow"] = "rbxassetid://127422677061091",
    ["git-pull-request-draft"] = "rbxassetid://76173459869943",
    ["github"] = "rbxassetid://120349554354380",
    ["gitlab"] = "rbxassetid://114054627192933",
    ["glass-water"] = "rbxassetid://115526102400988",
    ["glasses"] = "rbxassetid://87936407455373",
    ["globe"] = "rbxassetid://114238209622913",
    ["globe-lock"] = "rbxassetid://134065526704402",
    ["globe-off"] = "rbxassetid://77775243585824",
    ["globe-x"] = "rbxassetid://109268097029296",
    ["goal"] = "rbxassetid://120517954878160",
    ["gpu"] = "rbxassetid://95577823614219",
    ["graduation-cap"] = "rbxassetid://93771896340220",
    ["grape"] = "rbxassetid://134760640415561",
    ["grid-2x2"] = "rbxassetid://99050491897640",
    ["grid-2x2-check"] = "rbxassetid://138468840220821",
    ["grid-2x2-plus"] = "rbxassetid://91811610580247",
    ["grid-2x2-x"] = "rbxassetid://72407303981388",
    ["grid-3x2"] = "rbxassetid://95528684210010",
    ["grid-3x3"] = "rbxassetid://70419024781206",
    ["grip"] = "rbxassetid://109058783556768",
    ["grip-horizontal"] = "rbxassetid://136255899715930",
    ["grip-vertical"] = "rbxassetid://137183678565296",
    ["group"] = "rbxassetid://107643418926671",
    ["guitar"] = "rbxassetid://75915531867926",
    ["ham"] = "rbxassetid://74465607934635",
    ["hamburger"] = "rbxassetid://93086916815495",
    ["hammer"] = "rbxassetid://83545120140895",
    ["hand"] = "rbxassetid://130703864968637",
    ["hand-coins"] = "rbxassetid://126990543175462",
    ["hand-fist"] = "rbxassetid://83341608917591",
    ["hand-grab"] = "rbxassetid://88867162163985",
    ["hand-heart"] = "rbxassetid://117507367668412",
    ["hand-helping"] = "rbxassetid://89897738419446",
    ["hand-metal"] = "rbxassetid://113619498548713",
    ["hand-platter"] = "rbxassetid://88594727743168",
    ["handbag"] = "rbxassetid://135675846264061",
    ["handshake"] = "rbxassetid://78442115255814",
    ["hard-drive"] = "rbxassetid://88183305858463",
    ["hard-drive-download"] = "rbxassetid://73913801230614",
    ["hard-drive-upload"] = "rbxassetid://85762133615118",
    ["hard-hat"] = "rbxassetid://128050846767382",
    ["hash"] = "rbxassetid://82890331678520",
    ["hat-glasses"] = "rbxassetid://101165538224815",
    ["haze"] = "rbxassetid://108857561768901",
    ["hd"] = "rbxassetid://71682790698278",
    ["hdmi-port"] = "rbxassetid://103693661037020",
    ["heading"] = "rbxassetid://129254312067735",
    ["heading-1"] = "rbxassetid://118129315662110",
    ["heading-2"] = "rbxassetid://110209069670094",
    ["heading-3"] = "rbxassetid://90267885237062",
    ["heading-4"] = "rbxassetid://129625620307602",
    ["heading-5"] = "rbxassetid://120386663181267",
    ["heading-6"] = "rbxassetid://90959079775093",
    ["headphone-off"] = "rbxassetid://85038251615641",
    ["headphones"] = "rbxassetid://118833729589183",
    ["headset"] = "rbxassetid://129269236787694",
    ["heart"] = "rbxassetid://116559368303288",
    ["heart-crack"] = "rbxassetid://110987638564119",
    ["heart-handshake"] = "rbxassetid://111483078692002",
    ["heart-minus"] = "rbxassetid://96827380163326",
    ["heart-off"] = "rbxassetid://89748414415617",
    ["heart-plus"] = "rbxassetid://94877796283249",
    ["heart-pulse"] = "rbxassetid://129352925579546",
    ["heater"] = "rbxassetid://140478466880916",
    ["helicopter"] = "rbxassetid://111557171735930",
    ["hexagon"] = "rbxassetid://127592089339199",
    ["highlighter"] = "rbxassetid://77411555641113",
    ["history"] = "rbxassetid://123980022019922",
    ["hop"] = "rbxassetid://82778923997672",
    ["hop-off"] = "rbxassetid://103386036934034",
    ["hospital"] = "rbxassetid://105868763850707",
    ["hotel"] = "rbxassetid://132283390859718",
    ["hourglass"] = "rbxassetid://86160434939203",
    ["house"] = "rbxassetid://98755624629571",
    ["house-heart"] = "rbxassetid://136054771868597",
    ["house-plug"] = "rbxassetid://71438263712075",
    ["house-plus"] = "rbxassetid://118495165208309",
    ["house-wifi"] = "rbxassetid://126495519725698",
    ["ice-cream-bowl"] = "rbxassetid://124867218454386",
    ["ice-cream-cone"] = "rbxassetid://90751397288639",
    ["id-card"] = "rbxassetid://75354294622640",
    ["id-card-lanyard"] = "rbxassetid://90761480469224",
    ["image"] = "rbxassetid://112751259236831",
    ["image-down"] = "rbxassetid://78972295741235",
    ["image-minus"] = "rbxassetid://101066016918565",
    ["image-off"] = "rbxassetid://81934811700938",
    ["image-play"] = "rbxassetid://129501806784210",
    ["image-plus"] = "rbxassetid://70391970623917",
    ["image-up"] = "rbxassetid://126610009605241",
    ["image-upscale"] = "rbxassetid://106963545024679",
    ["images"] = "rbxassetid://79350649395557",
    ["import"] = "rbxassetid://116545008906029",
    ["inbox"] = "rbxassetid://112591360302868",
    ["indian-rupee"] = "rbxassetid://113038778381805",
    ["infinity"] = "rbxassetid://98083086936965",
    ["info"] = "rbxassetid://124560466474914",
    ["inspection-panel"] = "rbxassetid://70905313146088",
    ["instagram"] = "rbxassetid://119864798614855",
    ["italic"] = "rbxassetid://96220378864282",
    ["iteration-ccw"] = "rbxassetid://140221832794083",
    ["iteration-cw"] = "rbxassetid://95534489554662",
    ["japanese-yen"] = "rbxassetid://106362863465813",
    ["joystick"] = "rbxassetid://99416790224739",
    ["kanban"] = "rbxassetid://125934100055431",
    ["kayak"] = "rbxassetid://136107544609389",
    ["key"] = "rbxassetid://96510194465420",
    ["key-round"] = "rbxassetid://83619031955390",
    ["key-square"] = "rbxassetid://94621420033649",
    ["keyboard"] = "rbxassetid://121474456068237",
    ["keyboard-music"] = "rbxassetid://121058541758636",
    ["keyboard-off"] = "rbxassetid://92466375369772",
    ["lamp"] = "rbxassetid://110730830653382",
    ["lamp-ceiling"] = "rbxassetid://80032758469141",
    ["lamp-desk"] = "rbxassetid://85290686983238",
    ["lamp-floor"] = "rbxassetid://104585881375892",
    ["lamp-wall-down"] = "rbxassetid://91271394132073",
    ["lamp-wall-up"] = "rbxassetid://132141464337445",
    ["land-plot"] = "rbxassetid://96449039620294",
    ["landmark"] = "rbxassetid://76885079756393",
    ["languages"] = "rbxassetid://90816903776498",
    ["laptop"] = "rbxassetid://111387063244975",
    ["laptop-minimal"] = "rbxassetid://136705765566068",
    ["laptop-minimal-check"] = "rbxassetid://114352019833865",
    ["lasso"] = "rbxassetid://121072936884007",
    ["lasso-select"] = "rbxassetid://105609719912753",
    ["laugh"] = "rbxassetid://104491311361166",
    ["layers"] = "rbxassetid://81973586053257",
    ["layers-2"] = "rbxassetid://70536710516357",
    ["layers-plus"] = "rbxassetid://77587765623057",
    ["layout-dashboard"] = "rbxassetid://139929981863901",
    ["layout-grid"] = "rbxassetid://81344910161871",
    ["layout-list"] = "rbxassetid://87462136296578",
    ["layout-panel-left"] = "rbxassetid://125092469751491",
    ["layout-panel-top"] = "rbxassetid://91943941515944",
    ["layout-template"] = "rbxassetid://115564446417985",
    ["leaf"] = "rbxassetid://119951075637174",
    ["leafy-green"] = "rbxassetid://105146290493154",
    ["lectern"] = "rbxassetid://106166425183862",
    ["lens-concave"] = "rbxassetid://94819631937027",
    ["lens-convex"] = "rbxassetid://74736504195474",
    ["library"] = "rbxassetid://114334671982047",
    ["library-big"] = "rbxassetid://106794530191412",
    ["life-buoy"] = "rbxassetid://81168450671956",
    ["ligature"] = "rbxassetid://111397873269411",
    ["lightbulb"] = "rbxassetid://103871245626488",
    ["lightbulb-off"] = "rbxassetid://83795722296178",
    ["line-dot-right-horizontal"] = "rbxassetid://104718593155221",
    ["line-squiggle"] = "rbxassetid://109555164424447",
    ["line-style"] = "rbxassetid://90176717785772",
    ["link"] = "rbxassetid://131607023382430",
    ["link-2"] = "rbxassetid://86072351557466",
    ["link-2-off"] = "rbxassetid://76885956296867",
    ["linkedin"] = "rbxassetid://132842789255788",
    ["list"] = "rbxassetid://113179976918783",
    ["list-check"] = "rbxassetid://72374358471156",
    ["list-checks"] = "rbxassetid://99809353635593",
    ["list-chevrons-down-up"] = "rbxassetid://137409641500711",
    ["list-chevrons-up-down"] = "rbxassetid://81825351389084",
    ["list-collapse"] = "rbxassetid://124505247702401",
    ["list-end"] = "rbxassetid://77650610048119",
    ["list-filter"] = "rbxassetid://103321376129527",
    ["list-filter-plus"] = "rbxassetid://96385120752336",
    ["list-indent-decrease"] = "rbxassetid://137879979228193",
    ["list-indent-increase"] = "rbxassetid://79051053161201",
    ["list-minus"] = "rbxassetid://138507965142671",
    ["list-music"] = "rbxassetid://126380635781840",
    ["list-ordered"] = "rbxassetid://83212528113913",
    ["list-plus"] = "rbxassetid://112384738137814",
    ["list-restart"] = "rbxassetid://91703153577421",
    ["list-start"] = "rbxassetid://84828348299727",
    ["list-todo"] = "rbxassetid://132980603752108",
    ["list-tree"] = "rbxassetid://97685396239010",
    ["list-video"] = "rbxassetid://93648525452489",
    ["list-x"] = "rbxassetid://113025303988861",
    ["loader"] = "rbxassetid://78408734580845",
    ["loader-circle"] = "rbxassetid://116535712789945",
    ["loader-pinwheel"] = "rbxassetid://108513357940900",
    ["locate"] = "rbxassetid://84467676590391",
    ["locate-fixed"] = "rbxassetid://137367361548433",
    ["locate-off"] = "rbxassetid://73729216338137",
    ["lock"] = "rbxassetid://134724289526879",
    ["lock-keyhole"] = "rbxassetid://78672912777756",
    ["lock-keyhole-open"] = "rbxassetid://110863509313073",
    ["lock-open"] = "rbxassetid://93597915325122",
    ["log-in"] = "rbxassetid://103768533135201",
    ["log-out"] = "rbxassetid://84895399304975",
    ["logs"] = "rbxassetid://89772091251787",
    ["lollipop"] = "rbxassetid://84681611583044",
    ["luggage"] = "rbxassetid://76619236486400",
    ["magnet"] = "rbxassetid://135162361226972",
    ["mail"] = "rbxassetid://103945161245599",
    ["mail-check"] = "rbxassetid://86921536259917",
    ["mail-minus"] = "rbxassetid://81989813236553",
    ["mail-open"] = "rbxassetid://122785416858638",
    ["mail-plus"] = "rbxassetid://104886401588341",
    ["mail-question-mark"] = "rbxassetid://126540170949819",
    ["mail-search"] = "rbxassetid://135616173775287",
    ["mail-warning"] = "rbxassetid://81495303676089",
    ["mail-x"] = "rbxassetid://74607841705644",
    ["mailbox"] = "rbxassetid://82765503320335",
    ["mails"] = "rbxassetid://90673453450080",
    ["map"] = "rbxassetid://95107167260947",
    ["map-minus"] = "rbxassetid://129525760577747",
    ["map-pin"] = "rbxassetid://84279202219901",
    ["map-pin-check"] = "rbxassetid://118110914690154",
    ["map-pin-check-inside"] = "rbxassetid://107130529843809",
    ["map-pin-house"] = "rbxassetid://80546885029816",
    ["map-pin-minus"] = "rbxassetid://74518762643623",
    ["map-pin-minus-inside"] = "rbxassetid://79005529692964",
    ["map-pin-off"] = "rbxassetid://82474689391020",
    ["map-pin-pen"] = "rbxassetid://113515395277504",
    ["map-pin-plus"] = "rbxassetid://91875228967029",
    ["map-pin-plus-inside"] = "rbxassetid://134639656514430",
    ["map-pin-search"] = "rbxassetid://89065012915078",
    ["map-pin-x"] = "rbxassetid://101085273547316",
    ["map-pin-x-inside"] = "rbxassetid://126235934252379",
    ["map-pinned"] = "rbxassetid://103963788475034",
    ["map-plus"] = "rbxassetid://129388826743495",
    ["mars"] = "rbxassetid://111287112372511",
    ["mars-stroke"] = "rbxassetid://131973193186828",
    ["martini"] = "rbxassetid://82977695401058",
    ["maximize"] = "rbxassetid://76045941763188",
    ["maximize-2"] = "rbxassetid://73085922906397",
    ["medal"] = "rbxassetid://79016002264450",
    ["megaphone"] = "rbxassetid://118759541854879",
    ["megaphone-off"] = "rbxassetid://124280774193935",
    ["meh"] = "rbxassetid://132197867028557",
    ["memory-stick"] = "rbxassetid://93212591343119",
    ["menu"] = "rbxassetid://77021539815611",
    ["merge"] = "rbxassetid://126201866476775",
    ["message-circle"] = "rbxassetid://127255077587058",
    ["message-circle-check"] = "rbxassetid://132772297689418",
    ["message-circle-code"] = "rbxassetid://112865244991651",
    ["message-circle-dashed"] = "rbxassetid://81525157881897",
    ["message-circle-heart"] = "rbxassetid://101990756073677",
    ["message-circle-more"] = "rbxassetid://92856823884663",
    ["message-circle-off"] = "rbxassetid://134955643890328",
    ["message-circle-plus"] = "rbxassetid://106562979649273",
    ["message-circle-question-mark"] = "rbxassetid://107700302759934",
    ["message-circle-reply"] = "rbxassetid://137071749508334",
    ["message-circle-warning"] = "rbxassetid://119020096067894",
    ["message-circle-x"] = "rbxassetid://126843387725536",
    ["message-square"] = "rbxassetid://83881670383280",
    ["message-square-check"] = "rbxassetid://125789987055668",
    ["message-square-code"] = "rbxassetid://110968863152123",
    ["message-square-dashed"] = "rbxassetid://107653455516238",
    ["message-square-diff"] = "rbxassetid://75472190472625",
    ["message-square-dot"] = "rbxassetid://127806382463916",
    ["message-square-heart"] = "rbxassetid://75612811742074",
    ["message-square-lock"] = "rbxassetid://81268215619563",
    ["message-square-more"] = "rbxassetid://120139782405970",
    ["message-square-off"] = "rbxassetid://99961019005789",
    ["message-square-plus"] = "rbxassetid://76934450256199",
    ["message-square-quote"] = "rbxassetid://116670768629340",
    ["message-square-reply"] = "rbxassetid://130985622754637",
    ["message-square-share"] = "rbxassetid://131017005324026",
    ["message-square-text"] = "rbxassetid://94899503194205",
    ["message-square-warning"] = "rbxassetid://138432903962261",
    ["message-square-x"] = "rbxassetid://137285463279462",
    ["messages-square"] = "rbxassetid://97532166733358",
    ["metronome"] = "rbxassetid://101991829345965",
    ["mic"] = "rbxassetid://89640799126523",
    ["mic-off"] = "rbxassetid://82123034444822",
    ["mic-vocal"] = "rbxassetid://99082286164362",
    ["microchip"] = "rbxassetid://73937907669903",
    ["microscope"] = "rbxassetid://116875530102782",
    ["microwave"] = "rbxassetid://108411735353008",
    ["milestone"] = "rbxassetid://101618292325920",
    ["milk"] = "rbxassetid://96221903896918",
    ["milk-off"] = "rbxassetid://72388480962742",
    ["minimize"] = "rbxassetid://121304296213645",
    ["minimize-2"] = "rbxassetid://116269596042539",
    ["minus"] = "rbxassetid://118026365011536",
    ["mirror-rectangular"] = "rbxassetid://109046769760336",
    ["mirror-round"] = "rbxassetid://121534049429097",
    ["monitor"] = "rbxassetid://72664649203050",
    ["monitor-check"] = "rbxassetid://86651948439229",
    ["monitor-cloud"] = "rbxassetid://85931096038318",
    ["monitor-cog"] = "rbxassetid://94345128715799",
    ["monitor-dot"] = "rbxassetid://130394010063680",
    ["monitor-down"] = "rbxassetid://97466933743423",
    ["monitor-off"] = "rbxassetid://74395526657953",
    ["monitor-pause"] = "rbxassetid://76002184067562",
    ["monitor-play"] = "rbxassetid://133018824306217",
    ["monitor-smartphone"] = "rbxassetid://84335680433378",
    ["monitor-speaker"] = "rbxassetid://81744810060380",
    ["monitor-stop"] = "rbxassetid://98708958984757",
    ["monitor-up"] = "rbxassetid://96035360858377",
    ["monitor-x"] = "rbxassetid://126265210441423",
    ["moon"] = "rbxassetid://83380517901735",
    ["moon-star"] = "rbxassetid://82782200506348",
    ["motorbike"] = "rbxassetid://94580787368233",
    ["mountain"] = "rbxassetid://73269957566415",
    ["mountain-snow"] = "rbxassetid://105315495740588",
    ["mouse"] = "rbxassetid://73096068864710",
    ["mouse-left"] = "rbxassetid://99144293708743",
    ["mouse-off"] = "rbxassetid://75267871697595",
    ["mouse-pointer"] = "rbxassetid://72322454962935",
    ["mouse-pointer-2"] = "rbxassetid://117093892862228",
    ["mouse-pointer-2-off"] = "rbxassetid://104701076865632",
    ["mouse-pointer-ban"] = "rbxassetid://106849413057133",
    ["mouse-pointer-click"] = "rbxassetid://107150227368485",
    ["mouse-right"] = "rbxassetid://88331710212594",
    ["move"] = "rbxassetid://116138709011735",
    ["move-3d"] = "rbxassetid://103365982054003",
    ["move-diagonal"] = "rbxassetid://101433481954184",
    ["move-diagonal-2"] = "rbxassetid://117298577948096",
    ["move-down"] = "rbxassetid://70510115135583",
    ["move-down-left"] = "rbxassetid://102819433534567",
    ["move-down-right"] = "rbxassetid://101479760041877",
    ["move-horizontal"] = "rbxassetid://88513523439149",
    ["move-left"] = "rbxassetid://137614740247980",
    ["move-right"] = "rbxassetid://132455779472989",
    ["move-up"] = "rbxassetid://84505444262658",
    ["move-up-left"] = "rbxassetid://139079815540148",
    ["move-up-right"] = "rbxassetid://105885140592646",
    ["move-vertical"] = "rbxassetid://86234730730899",
    ["music"] = "rbxassetid://113343203848535",
    ["music-2"] = "rbxassetid://134397426600888",
    ["music-3"] = "rbxassetid://94466120066498",
    ["music-4"] = "rbxassetid://132459323665838",
    ["navigation"] = "rbxassetid://79308213542922",
    ["navigation-2"] = "rbxassetid://81889066747907",
    ["navigation-2-off"] = "rbxassetid://116569611780763",
    ["navigation-off"] = "rbxassetid://87003270290777",
    ["network"] = "rbxassetid://127410729922644",
    ["newspaper"] = "rbxassetid://123479530460544",
    ["nfc"] = "rbxassetid://76822396542242",
    ["non-binary"] = "rbxassetid://78442360386235",
    ["notebook"] = "rbxassetid://136132108664987",
    ["notebook-pen"] = "rbxassetid://140380614761023",
    ["notebook-tabs"] = "rbxassetid://127371085570083",
    ["notebook-text"] = "rbxassetid://93061585217270",
    ["notepad-text"] = "rbxassetid://93404682958966",
    ["notepad-text-dashed"] = "rbxassetid://135793446376219",
    ["nut"] = "rbxassetid://127146410705656",
    ["nut-off"] = "rbxassetid://78795397311573",
    ["octagon"] = "rbxassetid://120803515514852",
    ["octagon-alert"] = "rbxassetid://140438367956051",
    ["octagon-minus"] = "rbxassetid://74720436795421",
    ["octagon-pause"] = "rbxassetid://103161463909039",
    ["octagon-x"] = "rbxassetid://90498161006311",
    ["omega"] = "rbxassetid://70414080018786",
    ["option"] = "rbxassetid://100776883894054",
    ["orbit"] = "rbxassetid://108926136860562",
    ["origami"] = "rbxassetid://136020626667101",
    ["package"] = "rbxassetid://97261141732706",
    ["package-2"] = "rbxassetid://70394974762575",
    ["package-check"] = "rbxassetid://102374216055130",
    ["package-minus"] = "rbxassetid://114492858789692",
    ["package-open"] = "rbxassetid://132890233237818",
    ["package-plus"] = "rbxassetid://129261988138366",
    ["package-search"] = "rbxassetid://95465120894145",
    ["package-x"] = "rbxassetid://70818501607442",
    ["paint-bucket"] = "rbxassetid://124275586663284",
    ["paint-roller"] = "rbxassetid://115248074358348",
    ["paintbrush"] = "rbxassetid://125572663700289",
    ["paintbrush-vertical"] = "rbxassetid://105151296591292",
    ["palette"] = "rbxassetid://86350350950064",
    ["panda"] = "rbxassetid://132509022802512",
    ["panel-bottom"] = "rbxassetid://132127145048511",
    ["panel-bottom-close"] = "rbxassetid://74287004071159",
    ["panel-bottom-dashed"] = "rbxassetid://131084651621603",
    ["panel-bottom-open"] = "rbxassetid://107768659586540",
    ["panel-left"] = "rbxassetid://97419752870313",
    ["panel-left-close"] = "rbxassetid://126579818823552",
    ["panel-left-dashed"] = "rbxassetid://75536606374585",
    ["panel-left-open"] = "rbxassetid://111075816195767",
    ["panel-left-right-dashed"] = "rbxassetid://110100707973959",
    ["panel-right"] = "rbxassetid://116365035443156",
    ["panel-right-close"] = "rbxassetid://139528655524132",
    ["panel-right-dashed"] = "rbxassetid://94959793877311",
    ["panel-right-open"] = "rbxassetid://118114419142794",
    ["panel-top"] = "rbxassetid://75838479462875",
    ["panel-top-bottom-dashed"] = "rbxassetid://134737235653344",
    ["panel-top-close"] = "rbxassetid://83578325777808",
    ["panel-top-dashed"] = "rbxassetid://70522913169237",
    ["panel-top-open"] = "rbxassetid://137959875507454",
    ["panels-left-bottom"] = "rbxassetid://72996856149149",
    ["panels-right-bottom"] = "rbxassetid://90659068960726",
    ["panels-top-left"] = "rbxassetid://79858853850600",
    ["paperclip"] = "rbxassetid://92088291163453",
    ["parentheses"] = "rbxassetid://78950955173096",
    ["parking-meter"] = "rbxassetid://84652733960568",
    ["party-popper"] = "rbxassetid://111626795712193",
    ["pause"] = "rbxassetid://74873705394436",
    ["paw-print"] = "rbxassetid://112218825427601",
    ["pc-case"] = "rbxassetid://122978648019101",
    ["pen"] = "rbxassetid://72037878096321",
    ["pen-line"] = "rbxassetid://109108135755303",
    ["pen-off"] = "rbxassetid://84807123119438",
    ["pen-tool"] = "rbxassetid://106145404953445",
    ["pencil"] = "rbxassetid://137986121120732",
    ["pencil-line"] = "rbxassetid://88392917053533",
    ["pencil-off"] = "rbxassetid://103330927652832",
    ["pencil-ruler"] = "rbxassetid://110120288284597",
    ["pentagon"] = "rbxassetid://79184802179890",
    ["percent"] = "rbxassetid://130155041032013",
    ["person-standing"] = "rbxassetid://125020872044147",
    ["philippine-peso"] = "rbxassetid://91173798254675",
    ["phone"] = "rbxassetid://128804946640049",
    ["phone-call"] = "rbxassetid://70555587592860",
    ["phone-forwarded"] = "rbxassetid://113269614319737",
    ["phone-incoming"] = "rbxassetid://82863576359288",
    ["phone-missed"] = "rbxassetid://130156165198376",
    ["phone-off"] = "rbxassetid://133318623553383",
    ["phone-outgoing"] = "rbxassetid://104576478735825",
    ["pi"] = "rbxassetid://74936036243146",
    ["piano"] = "rbxassetid://85008880789520",
    ["pickaxe"] = "rbxassetid://105888023317688",
    ["picture-in-picture"] = "rbxassetid://80579597835123",
    ["picture-in-picture-2"] = "rbxassetid://112803319544468",
    ["piggy-bank"] = "rbxassetid://79498575790721",
    ["pilcrow"] = "rbxassetid://139512780392871",
    ["pilcrow-left"] = "rbxassetid://103803000849583",
    ["pilcrow-right"] = "rbxassetid://104881733911870",
    ["pill"] = "rbxassetid://73280534813448",
    ["pill-bottle"] = "rbxassetid://118394692404597",
    ["pin"] = "rbxassetid://120978111007514",
    ["pin-off"] = "rbxassetid://127696372451750",
    ["pipette"] = "rbxassetid://133167932934404",
    ["pizza"] = "rbxassetid://126964453193501",
    ["plane"] = "rbxassetid://126985561580989",
    ["plane-landing"] = "rbxassetid://122555692211889",
    ["plane-takeoff"] = "rbxassetid://117179478829575",
    ["play"] = "rbxassetid://135609604299893",
    ["plug"] = "rbxassetid://99782373064495",
    ["plug-2"] = "rbxassetid://97912386476366",
    ["plug-zap"] = "rbxassetid://74506269884055",
    ["plus"] = "rbxassetid://111774323017047",
    ["pocket"] = "rbxassetid://136686762542964",
    ["pocket-knife"] = "rbxassetid://134075428063965",
    ["podcast"] = "rbxassetid://109577075549215",
    ["pointer"] = "rbxassetid://92615117311099",
    ["pointer-off"] = "rbxassetid://95488389312794",
    ["popcorn"] = "rbxassetid://139446511232750",
    ["popsicle"] = "rbxassetid://112696318077073",
    ["pound-sterling"] = "rbxassetid://127482649469130",
    ["power"] = "rbxassetid://96479131758775",
    ["power-off"] = "rbxassetid://118768311012214",
    ["presentation"] = "rbxassetid://106134583757890",
    ["printer"] = "rbxassetid://76080649734247",
    ["printer-check"] = "rbxassetid://130273549443689",
    ["printer-x"] = "rbxassetid://103002721801548",
    ["projector"] = "rbxassetid://103281856385283",
    ["proportions"] = "rbxassetid://130046855997237",
    ["puzzle"] = "rbxassetid://136837798892463",
    ["pyramid"] = "rbxassetid://107811442374127",
    ["qr-code"] = "rbxassetid://105329945723350",
    ["quote"] = "rbxassetid://103271711590001",
    ["rabbit"] = "rbxassetid://98580518804206",
    ["radar"] = "rbxassetid://138528222906635",
    ["radiation"] = "rbxassetid://104499586848433",
    ["radical"] = "rbxassetid://132758286926047",
    ["radio"] = "rbxassetid://85611589536956",
    ["radio-off"] = "rbxassetid://80359258046586",
    ["radio-receiver"] = "rbxassetid://129598303378835",
    ["radio-tower"] = "rbxassetid://93958663130054",
    ["radius"] = "rbxassetid://89814505307129",
    ["rail-symbol"] = "rbxassetid://134295386306962",
    ["rainbow"] = "rbxassetid://132488862841895",
    ["rat"] = "rbxassetid://127400975953159",
    ["ratio"] = "rbxassetid://126369423897295",
    ["receipt"] = "rbxassetid://77877895901792",
    ["receipt-cent"] = "rbxassetid://91557573925201",
    ["receipt-euro"] = "rbxassetid://94015722210295",
    ["receipt-indian-rupee"] = "rbxassetid://89718170439990",
    ["receipt-japanese-yen"] = "rbxassetid://132472560758851",
    ["receipt-pound-sterling"] = "rbxassetid://73934967569625",
    ["receipt-russian-ruble"] = "rbxassetid://105164576936853",
    ["receipt-swiss-franc"] = "rbxassetid://72503668620116",
    ["receipt-text"] = "rbxassetid://138483536013737",
    ["receipt-turkish-lira"] = "rbxassetid://91950765836342",
    ["rectangle-circle"] = "rbxassetid://100642423153903",
    ["rectangle-ellipsis"] = "rbxassetid://112919953980965",
    ["rectangle-goggles"] = "rbxassetid://98605436666727",
    ["rectangle-horizontal"] = "rbxassetid://90224199814966",
    ["rectangle-vertical"] = "rbxassetid://117277050590967",
    ["recycle"] = "rbxassetid://140417023381961",
    ["redo"] = "rbxassetid://116150342119054",
    ["redo-2"] = "rbxassetid://70451039017914",
    ["redo-dot"] = "rbxassetid://94252981719732",
    ["refresh-ccw"] = "rbxassetid://117913330389477",
    ["refresh-ccw-dot"] = "rbxassetid://106702246753270",
    ["refresh-cw"] = "rbxassetid://138133190015277",
    ["refresh-cw-off"] = "rbxassetid://140179498843054",
    ["refrigerator"] = "rbxassetid://102614042652753",
    ["regex"] = "rbxassetid://100727200791841",
    ["remove-formatting"] = "rbxassetid://112833162022628",
    ["repeat"] = "rbxassetid://121886242955173",
    ["repeat-1"] = "rbxassetid://130144534857095",
    ["repeat-2"] = "rbxassetid://85927537182704",
    ["replace"] = "rbxassetid://128404082279430",
    ["replace-all"] = "rbxassetid://127862728198635",
    ["reply"] = "rbxassetid://109788633497028",
    ["reply-all"] = "rbxassetid://71723137343562",
    ["rewind"] = "rbxassetid://95205297521988",
    ["ribbon"] = "rbxassetid://94265331526851",
    ["road"] = "rbxassetid://120251329173530",
    ["rocket"] = "rbxassetid://87412317685854",
    ["rocking-chair"] = "rbxassetid://110420269495360",
    ["roller-coaster"] = "rbxassetid://112426178972099",
    ["rose"] = "rbxassetid://126336840238769",
    ["rotate-3d"] = "rbxassetid://76300551576392",
    ["rotate-ccw"] = "rbxassetid://110116685948665",
    ["rotate-ccw-key"] = "rbxassetid://74976035240976",
    ["rotate-ccw-square"] = "rbxassetid://90515853170424",
    ["rotate-cw"] = "rbxassetid://84183336178654",
    ["rotate-cw-square"] = "rbxassetid://77095448159303",
    ["route"] = "rbxassetid://89968303228953",
    ["route-off"] = "rbxassetid://106350402024079",
    ["router"] = "rbxassetid://102130331994471",
    ["rows-2"] = "rbxassetid://112556185960101",
    ["rows-3"] = "rbxassetid://117215586961375",
    ["rows-4"] = "rbxassetid://125646021959055",
    ["rss"] = "rbxassetid://131789058984793",
    ["ruler"] = "rbxassetid://81432445547423",
    ["ruler-dimension-line"] = "rbxassetid://70673861371412",
    ["russian-ruble"] = "rbxassetid://126357936542156",
    ["sailboat"] = "rbxassetid://87110567187540",
    ["salad"] = "rbxassetid://128864507821603",
    ["sandwich"] = "rbxassetid://104573187458917",
    ["satellite"] = "rbxassetid://134967053164645",
    ["satellite-dish"] = "rbxassetid://136742443888305",
    ["saudi-riyal"] = "rbxassetid://102282769104635",
    ["save"] = "rbxassetid://126116963775616",
    ["save-all"] = "rbxassetid://116946975799440",
    ["save-off"] = "rbxassetid://87085435778560",
    ["scale"] = "rbxassetid://108203682317477",
    ["scale-3d"] = "rbxassetid://72414199620352",
    ["scaling"] = "rbxassetid://122360365318466",
    ["scan"] = "rbxassetid://123104789658180",
    ["scan-barcode"] = "rbxassetid://96889457154761",
    ["scan-eye"] = "rbxassetid://99244790601968",
    ["scan-face"] = "rbxassetid://109959345069668",
    ["scan-heart"] = "rbxassetid://106280819776142",
    ["scan-line"] = "rbxassetid://126544908146540",
    ["scan-qr-code"] = "rbxassetid://105409149549927",
    ["scan-search"] = "rbxassetid://80009010551347",
    ["scan-text"] = "rbxassetid://73702396787766",
    ["school"] = "rbxassetid://76351530290068",
    ["scissors"] = "rbxassetid://118665510911274",
    ["scissors-line-dashed"] = "rbxassetid://122237447974173",
    ["scooter"] = "rbxassetid://100035452787934",
    ["screen-share"] = "rbxassetid://85137895705653",
    ["screen-share-off"] = "rbxassetid://107677572669805",
    ["scroll"] = "rbxassetid://74072101474951",
    ["scroll-text"] = "rbxassetid://97321022666868",
    ["search"] = "rbxassetid://121018724060431",
    ["search-alert"] = "rbxassetid://127597984617505",
    ["search-check"] = "rbxassetid://75442076191356",
    ["search-code"] = "rbxassetid://117114794592802",
    ["search-slash"] = "rbxassetid://96483932261041",
    ["search-x"] = "rbxassetid://137319957522951",
    ["section"] = "rbxassetid://91732188298948",
    ["send"] = "rbxassetid://127751956873796",
    ["send-horizontal"] = "rbxassetid://111734392411664",
    ["send-to-back"] = "rbxassetid://75340312862253",
    ["separator-horizontal"] = "rbxassetid://84864453699927",
    ["separator-vertical"] = "rbxassetid://84031801478581",
    ["server"] = "rbxassetid://92188766517878",
    ["server-cog"] = "rbxassetid://138470287250966",
    ["server-crash"] = "rbxassetid://132810618000212",
    ["server-off"] = "rbxassetid://114048751507723",
    ["settings"] = "rbxassetid://80758916183665",
    ["settings-2"] = "rbxassetid://135684703553372",
    ["shapes"] = "rbxassetid://129989433311409",
    ["share"] = "rbxassetid://87340985053299",
    ["share-2"] = "rbxassetid://71210767962065",
    ["sheet"] = "rbxassetid://134902122480171",
    ["shell"] = "rbxassetid://140212943563599",
    ["shelving-unit"] = "rbxassetid://80116568514793",
    ["shield"] = "rbxassetid://110987169760162",
    ["shield-alert"] = "rbxassetid://114995877719925",
    ["shield-ban"] = "rbxassetid://108765041044649",
    ["shield-check"] = "rbxassetid://87354736164608",
    ["shield-cog"] = "rbxassetid://129235695057857",
    ["shield-cog-corner"] = "rbxassetid://111694066132698",
    ["shield-ellipsis"] = "rbxassetid://114794739892123",
    ["shield-half"] = "rbxassetid://117842634172647",
    ["shield-minus"] = "rbxassetid://89965059528921",
    ["shield-off"] = "rbxassetid://133426959132690",
    ["shield-plus"] = "rbxassetid://100664857995498",
    ["shield-question-mark"] = "rbxassetid://135722075265150",
    ["shield-user"] = "rbxassetid://124832775645347",
    ["shield-x"] = "rbxassetid://73370117343811",
    ["ship"] = "rbxassetid://83995100553930",
    ["ship-wheel"] = "rbxassetid://130797795829448",
    ["shirt"] = "rbxassetid://106579555405966",
    ["shopping-bag"] = "rbxassetid://71885477293226",
    ["shopping-basket"] = "rbxassetid://138646411956433",
    ["shopping-cart"] = "rbxassetid://128420521375441",
    ["shovel"] = "rbxassetid://102465000512056",
    ["shower-head"] = "rbxassetid://75884944024117",
    ["shredder"] = "rbxassetid://122125164414463",
    ["shrimp"] = "rbxassetid://102625900815307",
    ["shrink"] = "rbxassetid://90953687918880",
    ["shrub"] = "rbxassetid://127326280714343",
    ["shuffle"] = "rbxassetid://132382786975101",
    ["sigma"] = "rbxassetid://126884244870899",
    ["signal"] = "rbxassetid://78424889355261",
    ["signal-high"] = "rbxassetid://130436670012270",
    ["signal-low"] = "rbxassetid://73674683500458",
    ["signal-medium"] = "rbxassetid://125003021367019",
    ["signal-zero"] = "rbxassetid://130045332414754",
    ["signature"] = "rbxassetid://114402748013000",
    ["signpost"] = "rbxassetid://106584743791433",
    ["signpost-big"] = "rbxassetid://115780185675001",
    ["siren"] = "rbxassetid://134210267818039",
    ["skip-back"] = "rbxassetid://70466132711334",
    ["skip-forward"] = "rbxassetid://124844823753990",
    ["skull"] = "rbxassetid://137726256442333",
    ["slack"] = "rbxassetid://96089719516736",
    ["slash"] = "rbxassetid://117792185664263",
    ["slice"] = "rbxassetid://95810504278179",
    ["sliders-horizontal"] = "rbxassetid://85538382643347",
    ["sliders-vertical"] = "rbxassetid://101190569086853",
    ["smartphone"] = "rbxassetid://96623008834511",
    ["smartphone-charging"] = "rbxassetid://102837532613995",
    ["smartphone-nfc"] = "rbxassetid://82326425754446",
    ["smile"] = "rbxassetid://105880397565283",
    ["smile-plus"] = "rbxassetid://131981881472144",
    ["snail"] = "rbxassetid://70904536548363",
    ["snowflake"] = "rbxassetid://101235206534566",
    ["soap-dispenser-droplet"] = "rbxassetid://77258480479465",
    ["sofa"] = "rbxassetid://114427687218324",
    ["solar-panel"] = "rbxassetid://132448188047921",
    ["soup"] = "rbxassetid://115092551871618",
    ["space"] = "rbxassetid://87072088914178",
    ["spade"] = "rbxassetid://131444449466462",
    ["sparkle"] = "rbxassetid://111044800239623",
    ["sparkles"] = "rbxassetid://138635884129147",
    ["speaker"] = "rbxassetid://96227183003618",
    ["speech"] = "rbxassetid://87013139446349",
    ["spell-check"] = "rbxassetid://91913483031334",
    ["spell-check-2"] = "rbxassetid://81556731785534",
    ["spline"] = "rbxassetid://129406685807412",
    ["spline-pointer"] = "rbxassetid://84842840956804",
    ["split"] = "rbxassetid://105112438805988",
    ["spool"] = "rbxassetid://124541981347743",
    ["sport-shoe"] = "rbxassetid://120495992692630",
    ["spotlight"] = "rbxassetid://77571742539344",
    ["spray-can"] = "rbxassetid://128372039366326",
    ["sprout"] = "rbxassetid://100091687832508",
    ["square"] = "rbxassetid://86304921356806",
    ["square-activity"] = "rbxassetid://89496630185293",
    ["square-arrow-down"] = "rbxassetid://135962519626588",
    ["square-arrow-down-left"] = "rbxassetid://108194680296901",
    ["square-arrow-down-right"] = "rbxassetid://99403846801050",
    ["square-arrow-left"] = "rbxassetid://111671474549238",
    ["square-arrow-out-down-left"] = "rbxassetid://125714881756353",
    ["square-arrow-out-down-right"] = "rbxassetid://89971003001390",
    ["square-arrow-out-up-left"] = "rbxassetid://103759986579087",
    ["square-arrow-out-up-right"] = "rbxassetid://91221896066807",
    ["square-arrow-right"] = "rbxassetid://113920471701361",
    ["square-arrow-right-enter"] = "rbxassetid://138867831495334",
    ["square-arrow-right-exit"] = "rbxassetid://133688575845430",
    ["square-arrow-up"] = "rbxassetid://106998604646718",
    ["square-arrow-up-left"] = "rbxassetid://112424670290693",
    ["square-arrow-up-right"] = "rbxassetid://76602291406940",
    ["square-asterisk"] = "rbxassetid://89186832353625",
    ["square-bottom-dashed-scissors"] = "rbxassetid://79076980104803",
    ["square-centerline-dashed-horizontal"] = "rbxassetid://77780104374341",
    ["square-centerline-dashed-vertical"] = "rbxassetid://107878435803525",
    ["square-chart-gantt"] = "rbxassetid://104034017316411",
    ["square-check"] = "rbxassetid://134682053539509",
    ["square-check-big"] = "rbxassetid://115320390907184",
    ["square-chevron-down"] = "rbxassetid://91032307924592",
    ["square-chevron-left"] = "rbxassetid://73143404829510",
    ["square-chevron-right"] = "rbxassetid://90612077729930",
    ["square-chevron-up"] = "rbxassetid://85565910197337",
    ["square-code"] = "rbxassetid://81604576616881",
    ["square-dashed"] = "rbxassetid://136905537847606",
    ["square-dashed-bottom"] = "rbxassetid://101102319625624",
    ["square-dashed-bottom-code"] = "rbxassetid://100354801563230",
    ["square-dashed-kanban"] = "rbxassetid://90388067649847",
    ["square-dashed-mouse-pointer"] = "rbxassetid://121016142178467",
    ["square-dashed-top-solid"] = "rbxassetid://117157577548540",
    ["square-divide"] = "rbxassetid://99894657101970",
    ["square-dot"] = "rbxassetid://116613421354866",
    ["square-equal"] = "rbxassetid://110283363706707",
    ["square-function"] = "rbxassetid://86075219551088",
    ["square-kanban"] = "rbxassetid://114537101260131",
    ["square-library"] = "rbxassetid://73810931222081",
    ["square-m"] = "rbxassetid://117662700410577",
    ["square-menu"] = "rbxassetid://104067089444415",
    ["square-minus"] = "rbxassetid://116764432015770",
    ["square-mouse-pointer"] = "rbxassetid://76141850603920",
    ["square-parking"] = "rbxassetid://133116656122387",
    ["square-parking-off"] = "rbxassetid://100857293535141",
    ["square-pause"] = "rbxassetid://86608552787615",
    ["square-pen"] = "rbxassetid://120239476110475",
    ["square-percent"] = "rbxassetid://87111930314567",
    ["square-pi"] = "rbxassetid://75383328781618",
    ["square-pilcrow"] = "rbxassetid://131854284699367",
    ["square-play"] = "rbxassetid://108186325238481",
    ["square-plus"] = "rbxassetid://114713264461873",
    ["square-power"] = "rbxassetid://129240437805187",
    ["square-radical"] = "rbxassetid://132645931868292",
    ["square-round-corner"] = "rbxassetid://104592745113567",
    ["square-scissors"] = "rbxassetid://110601255612411",
    ["square-sigma"] = "rbxassetid://113231244246816",
    ["square-slash"] = "rbxassetid://105477013908757",
    ["square-split-horizontal"] = "rbxassetid://76095370148660",
    ["square-split-vertical"] = "rbxassetid://88589192032058",
    ["square-square"] = "rbxassetid://136555087357875",
    ["square-stack"] = "rbxassetid://100463396619394",
    ["square-star"] = "rbxassetid://94506958703720",
    ["square-stop"] = "rbxassetid://80018708472943",
    ["square-terminal"] = "rbxassetid://83969264476798",
    ["square-user"] = "rbxassetid://70771214183445",
    ["square-user-round"] = "rbxassetid://86484997229302",
    ["square-x"] = "rbxassetid://125136183850190",
    ["squares-exclude"] = "rbxassetid://102345385822324",
    ["squares-intersect"] = "rbxassetid://120869602570119",
    ["squares-subtract"] = "rbxassetid://131484650948795",
    ["squares-unite"] = "rbxassetid://96673080107843",
    ["squircle"] = "rbxassetid://82426632573807",
    ["squircle-dashed"] = "rbxassetid://129936702532522",
    ["squirrel"] = "rbxassetid://112864252085343",
    ["stamp"] = "rbxassetid://92370779813368",
    ["star"] = "rbxassetid://136141469398409",
    ["star-half"] = "rbxassetid://117449275562979",
    ["star-off"] = "rbxassetid://75742832732503",
    ["step-back"] = "rbxassetid://108672750005121",
    ["step-forward"] = "rbxassetid://126131872136145",
    ["stethoscope"] = "rbxassetid://122331031702148",
    ["sticker"] = "rbxassetid://79938203791608",
    ["sticky-note"] = "rbxassetid://111894074643919",
    ["stone"] = "rbxassetid://135161057497830",
    ["store"] = "rbxassetid://90338129673705",
    ["stretch-horizontal"] = "rbxassetid://87665042192343",
    ["stretch-vertical"] = "rbxassetid://95265463417122",
    ["strikethrough"] = "rbxassetid://103417324549613",
    ["subscript"] = "rbxassetid://74553514785183",
    ["sun"] = "rbxassetid://110150589884127",
    ["sun-dim"] = "rbxassetid://129141645592715",
    ["sun-medium"] = "rbxassetid://130278807964710",
    ["sun-moon"] = "rbxassetid://75752898854559",
    ["sun-snow"] = "rbxassetid://112791898014579",
    ["sunrise"] = "rbxassetid://134705665494098",
    ["sunset"] = "rbxassetid://75904872203588",
    ["superscript"] = "rbxassetid://96887696590118",
    ["swatch-book"] = "rbxassetid://126786244872453",
    ["swiss-franc"] = "rbxassetid://113497920041625",
    ["switch-camera"] = "rbxassetid://76841154349737",
    ["sword"] = "rbxassetid://124448418211665",
    ["swords"] = "rbxassetid://81872698913435",
    ["syringe"] = "rbxassetid://123891270479254",
    ["table"] = "rbxassetid://109109148250737",
    ["table-2"] = "rbxassetid://95751552281545",
    ["table-cells-merge"] = "rbxassetid://95363715175258",
    ["table-cells-split"] = "rbxassetid://114799086088649",
    ["table-columns-split"] = "rbxassetid://111011625447949",
    ["table-of-contents"] = "rbxassetid://135044763275414",
    ["table-properties"] = "rbxassetid://125062886015372",
    ["table-rows-split"] = "rbxassetid://96443733673997",
    ["tablet"] = "rbxassetid://128403991264386",
    ["tablet-smartphone"] = "rbxassetid://133680859813404",
    ["tablets"] = "rbxassetid://80835787970735",
    ["tag"] = "rbxassetid://129104970103940",
    ["tags"] = "rbxassetid://107179263080798",
    ["tally-1"] = "rbxassetid://115301298241643",
    ["tally-2"] = "rbxassetid://110363186864027",
    ["tally-3"] = "rbxassetid://97655344572540",
    ["tally-4"] = "rbxassetid://102633494371890",
    ["tally-5"] = "rbxassetid://88031817475886",
    ["tangent"] = "rbxassetid://123263132981724",
    ["target"] = "rbxassetid://87563802520297",
    ["telescope"] = "rbxassetid://91755049143647",
    ["tent"] = "rbxassetid://109779587826330",
    ["tent-tree"] = "rbxassetid://76698322463977",
    ["terminal"] = "rbxassetid://106783148545356",
    ["test-tube"] = "rbxassetid://98801015650164",
    ["test-tube-diagonal"] = "rbxassetid://75662704378840",
    ["test-tubes"] = "rbxassetid://92555361447433",
    ["text-align-center"] = "rbxassetid://84051028246390",
    ["text-align-end"] = "rbxassetid://130041738343555",
    ["text-align-justify"] = "rbxassetid://80279880143030",
    ["text-align-start"] = "rbxassetid://134489585487649",
    ["text-cursor"] = "rbxassetid://115984654447300",
    ["text-cursor-input"] = "rbxassetid://107551944047171",
    ["text-initial"] = "rbxassetid://129458097472087",
    ["text-quote"] = "rbxassetid://139278366448736",
    ["text-search"] = "rbxassetid://92345384671606",
    ["text-select"] = "rbxassetid://117087320884956",
    ["text-wrap"] = "rbxassetid://114804318314018",
    ["theater"] = "rbxassetid://108558145549163",
    ["thermometer"] = "rbxassetid://106546011492311",
    ["thermometer-snowflake"] = "rbxassetid://121876188028425",
    ["thermometer-sun"] = "rbxassetid://106693240074310",
    ["thumbs-down"] = "rbxassetid://87794009914015",
    ["thumbs-up"] = "rbxassetid://111137070767020",
    ["ticket"] = "rbxassetid://126527071492145",
    ["ticket-check"] = "rbxassetid://105428777212507",
    ["ticket-minus"] = "rbxassetid://78966299769328",
    ["ticket-percent"] = "rbxassetid://80834774406405",
    ["ticket-plus"] = "rbxassetid://110086734392189",
    ["ticket-slash"] = "rbxassetid://89045681172265",
    ["ticket-x"] = "rbxassetid://88674114109926",
    ["tickets"] = "rbxassetid://135268612687833",
    ["tickets-plane"] = "rbxassetid://100367018248695",
    ["timer"] = "rbxassetid://85473888890506",
    ["timer-off"] = "rbxassetid://110916370767271",
    ["timer-reset"] = "rbxassetid://110052125369932",
    ["toggle-left"] = "rbxassetid://85887872573050",
    ["toggle-right"] = "rbxassetid://90411952142550",
    ["toilet"] = "rbxassetid://80930782432931",
    ["tool-case"] = "rbxassetid://87533537832522",
    ["toolbox"] = "rbxassetid://85341033903792",
    ["tornado"] = "rbxassetid://88358291515768",
    ["torus"] = "rbxassetid://70855707283051",
    ["touchpad"] = "rbxassetid://74882354908014",
    ["touchpad-off"] = "rbxassetid://78784008075456",
    ["towel-rack"] = "rbxassetid://125223915620991",
    ["tower-control"] = "rbxassetid://95937619060532",
    ["toy-brick"] = "rbxassetid://86293483924633",
    ["tractor"] = "rbxassetid://103376704722051",
    ["traffic-cone"] = "rbxassetid://74110220470369",
    ["train-front"] = "rbxassetid://125237934215370",
    ["train-front-tunnel"] = "rbxassetid://105194827005114",
    ["train-track"] = "rbxassetid://77451032453723",
    ["tram-front"] = "rbxassetid://93315182364998",
    ["transgender"] = "rbxassetid://135530817673639",
    ["trash"] = "rbxassetid://106723740584310",
    ["trash-2"] = "rbxassetid://109843431391323",
    ["tree-deciduous"] = "rbxassetid://123124389219004",
    ["tree-palm"] = "rbxassetid://103846705893963",
    ["tree-pine"] = "rbxassetid://124662547202594",
    ["trees"] = "rbxassetid://121203841375919",
    ["trello"] = "rbxassetid://130987241149527",
    ["trending-down"] = "rbxassetid://139309232226438",
    ["trending-up"] = "rbxassetid://81819858538839",
    ["trending-up-down"] = "rbxassetid://85083293981691",
    ["triangle"] = "rbxassetid://126330486745540",
    ["triangle-alert"] = "rbxassetid://125920361880643",
    ["triangle-dashed"] = "rbxassetid://124324079103935",
    ["triangle-right"] = "rbxassetid://116930791412791",
    ["trophy"] = "rbxassetid://131545003268773",
    ["truck"] = "rbxassetid://86662707764771",
    ["truck-electric"] = "rbxassetid://111873446387359",
    ["turkish-lira"] = "rbxassetid://114589876174070",
    ["turntable"] = "rbxassetid://129870346487856",
    ["turtle"] = "rbxassetid://118295081560334",
    ["tv"] = "rbxassetid://135687724791776",
    ["tv-minimal"] = "rbxassetid://100382201729427",
    ["tv-minimal-play"] = "rbxassetid://99201833426972",
    ["twitch"] = "rbxassetid://71383308134888",
    ["twitter"] = "rbxassetid://88791703276842",
    ["type"] = "rbxassetid://133543553793564",
    ["type-outline"] = "rbxassetid://80108627791690",
    ["umbrella"] = "rbxassetid://127502210274589",
    ["umbrella-off"] = "rbxassetid://72395143739955",
    ["underline"] = "rbxassetid://123709229216544",
    ["undo"] = "rbxassetid://111258459077271",
    ["undo-2"] = "rbxassetid://113885292059932",
    ["undo-dot"] = "rbxassetid://132055277744844",
    ["unfold-horizontal"] = "rbxassetid://117128358526398",
    ["unfold-vertical"] = "rbxassetid://116593025265499",
    ["ungroup"] = "rbxassetid://106674800451003",
    ["university"] = "rbxassetid://84652528263642",
    ["unlink"] = "rbxassetid://139835795227752",
    ["unlink-2"] = "rbxassetid://128131898892572",
    ["unplug"] = "rbxassetid://90171381619874",
    ["upload"] = "rbxassetid://138212042425501",
    ["usb"] = "rbxassetid://117230058949613",
    ["user"] = "rbxassetid://81589895647169",
    ["user-check"] = "rbxassetid://81775205032725",
    ["user-cog"] = "rbxassetid://92795491530865",
    ["user-key"] = "rbxassetid://105403041782190",
    ["user-lock"] = "rbxassetid://78892639693821",
    ["user-minus"] = "rbxassetid://126976941957511",
    ["user-pen"] = "rbxassetid://87445472574836",
    ["user-plus"] = "rbxassetid://118514469915884",
    ["user-round"] = "rbxassetid://136485052187963",
    ["user-round-check"] = "rbxassetid://118794737621941",
    ["user-round-cog"] = "rbxassetid://78239503290053",
    ["user-round-key"] = "rbxassetid://124547549008939",
    ["user-round-minus"] = "rbxassetid://98944176636447",
    ["user-round-pen"] = "rbxassetid://108155244324878",
    ["user-round-plus"] = "rbxassetid://113301899567470",
    ["user-round-search"] = "rbxassetid://71565774381870",
    ["user-round-x"] = "rbxassetid://122367980560930",
    ["user-search"] = "rbxassetid://101335649828115",
    ["user-star"] = "rbxassetid://98777846316000",
    ["user-x"] = "rbxassetid://139748155894754",
    ["users"] = "rbxassetid://115398113982385",
    ["users-round"] = "rbxassetid://103005444008339",
    ["utensils"] = "rbxassetid://139952569804235",
    ["utensils-crossed"] = "rbxassetid://109520762270383",
    ["utility-pole"] = "rbxassetid://101965541238242",
    ["van"] = "rbxassetid://122066377022942",
    ["variable"] = "rbxassetid://104743088438151",
    ["vault"] = "rbxassetid://108049164599845",
    ["vector-square"] = "rbxassetid://86713728565344",
    ["vegan"] = "rbxassetid://119489190688082",
    ["venetian-mask"] = "rbxassetid://102636443033920",
    ["venus"] = "rbxassetid://82891342220859",
    ["venus-and-mars"] = "rbxassetid://120227752103771",
    ["vibrate"] = "rbxassetid://108330910738733",
    ["vibrate-off"] = "rbxassetid://113446447326246",
    ["video"] = "rbxassetid://107587444636945",
    ["video-off"] = "rbxassetid://132239189859305",
    ["videotape"] = "rbxassetid://114816894323398",
    ["view"] = "rbxassetid://118717253976805",
    ["voicemail"] = "rbxassetid://134313454010227",
    ["volleyball"] = "rbxassetid://83889351124153",
    ["volume"] = "rbxassetid://103236289817396",
    ["volume-1"] = "rbxassetid://98514588731639",
    ["volume-2"] = "rbxassetid://89344380902620",
    ["volume-off"] = "rbxassetid://103047478058767",
    ["volume-x"] = "rbxassetid://139252359189540",
    ["vote"] = "rbxassetid://89409762851246",
    ["wallet"] = "rbxassetid://132331555762628",
    ["wallet-cards"] = "rbxassetid://129728715308337",
    ["wallet-minimal"] = "rbxassetid://137800448816116",
    ["wallpaper"] = "rbxassetid://74682121235494",
    ["wand"] = "rbxassetid://114580617777835",
    ["wand-sparkles"] = "rbxassetid://82546429942392",
    ["warehouse"] = "rbxassetid://78388887451080",
    ["washing-machine"] = "rbxassetid://104194127573858",
    ["watch"] = "rbxassetid://130544621618405",
    ["waves"] = "rbxassetid://96340135183647",
    ["waves-arrow-down"] = "rbxassetid://129215220911792",
    ["waves-arrow-up"] = "rbxassetid://102314705716217",
    ["waves-ladder"] = "rbxassetid://101808619355514",
    ["waypoints"] = "rbxassetid://102450133666017",
    ["webcam"] = "rbxassetid://104148487911129",
    ["webhook"] = "rbxassetid://112812457747322",
    ["webhook-off"] = "rbxassetid://96370548093471",
    ["weight"] = "rbxassetid://103860559844854",
    ["weight-tilde"] = "rbxassetid://112081212176951",
    ["wheat"] = "rbxassetid://85261952080359",
    ["wheat-off"] = "rbxassetid://133294844612307",
    ["whole-word"] = "rbxassetid://90111083954485",
    ["wifi"] = "rbxassetid://104669375183960",
    ["wifi-cog"] = "rbxassetid://110500263326209",
    ["wifi-high"] = "rbxassetid://81954601342139",
    ["wifi-low"] = "rbxassetid://138217335635913",
    ["wifi-off"] = "rbxassetid://74113634330106",
    ["wifi-pen"] = "rbxassetid://91290205064712",
    ["wifi-sync"] = "rbxassetid://84043971055177",
    ["wifi-zero"] = "rbxassetid://124286465246123",
    ["wind"] = "rbxassetid://114551690399915",
    ["wind-arrow-down"] = "rbxassetid://127753987414870",
    ["wine"] = "rbxassetid://115743721332829",
    ["wine-off"] = "rbxassetid://108294164302317",
    ["workflow"] = "rbxassetid://99186544029189",
    ["worm"] = "rbxassetid://115752311548091",
    ["wrench"] = "rbxassetid://112148279212860",
    ["x"] = "rbxassetid://110786993356448",
    ["x-line-top"] = "rbxassetid://140592656289509",
    ["youtube"] = "rbxassetid://123663668456341",
    ["zap"] = "rbxassetid://130551565616516",
    ["zap-off"] = "rbxassetid://81385483183652",
    ["zodiac-aquarius"] = "rbxassetid://74560047770362",
    ["zodiac-aries"] = "rbxassetid://73255859670234",
    ["zodiac-cancer"] = "rbxassetid://131985162532947",
    ["zodiac-capricorn"] = "rbxassetid://97859568140652",
    ["zodiac-gemini"] = "rbxassetid://80997588122992",
    ["zodiac-leo"] = "rbxassetid://75509406718106",
    ["zodiac-libra"] = "rbxassetid://113222735060218",
    ["zodiac-ophiuchus"] = "rbxassetid://129180108892480",
    ["zodiac-pisces"] = "rbxassetid://95845819440327",
    ["zodiac-sagittarius"] = "rbxassetid://82651026742181",
    ["zodiac-scorpio"] = "rbxassetid://113640924054631",
    ["zodiac-taurus"] = "rbxassetid://123053219704400",
    ["zodiac-virgo"] = "rbxassetid://99462994613661",
    ["zoom-in"] = "rbxassetid://127956924984803",
    ["zoom-out"] = "rbxassetid://108334162607319",

}

local function rgb(r, g, b) return Color3.fromRGB(r, g, b) end
local C = {
    Bg = rgb(0, 0, 0), Side = rgb(7, 7, 8), Card = rgb(11, 11, 12), Hover = rgb(22, 22, 25), Field = rgb(15, 15, 17),
    Stroke = rgb(30, 30, 34), Text = rgb(236, 236, 240), Sub = rgb(150, 150, 158), Muted = rgb(95, 95, 104),
    Good = rgb(52, 199, 123), Warn = rgb(245, 166, 35), Bad = rgb(240, 82, 82),
}
local ACCENTS = {
    Violet = rgb(124, 108, 255), Blue = rgb(64, 140, 255), Emerald = rgb(40, 190, 125),
    Rose = rgb(240, 84, 120), Amber = rgb(240, 160, 40), Mono = rgb(240, 240, 244),
}
local ACCENT_ORDER = {"Mono", "Violet", "Blue", "Emerald", "Rose", "Amber"}

local F = {
    Regular = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Regular),
    Medium = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Medium),
    SemiBold = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.SemiBold),
    Mono = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Medium),
}

local function new(class, props, children)
    local obj = Instance.new(class)
    local parent
    if obj:IsA("GuiObject") then obj.BorderSizePixel = 0 end
    for k, v in pairs(props or {}) do
        if k == "Parent" then parent = v else obj[k] = v end
    end
    for _, c in ipairs(children or {}) do c.Parent = obj end
    if parent then obj.Parent = parent end
    return obj
end
local function corner(r) return new("UICorner", {CornerRadius = UDim.new(0, r)}) end
local function stroke(color, t) return new("UIStroke", {Color = color or C.Stroke, Thickness = 1, Transparency = t or 0, ApplyStrokeMode = Enum.ApplyStrokeMode.Border}) end
local function pad(l, r, t, b) return new("UIPadding", {PaddingLeft = UDim.new(0, l), PaddingRight = UDim.new(0, r), PaddingTop = UDim.new(0, t), PaddingBottom = UDim.new(0, b)}) end
local function list(gap, dir, h, v)
    return new("UIListLayout", {Padding = UDim.new(0, gap or 0), FillDirection = dir or Enum.FillDirection.Vertical, SortOrder = Enum.SortOrder.LayoutOrder,
        HorizontalAlignment = h or Enum.HorizontalAlignment.Left, VerticalAlignment = v or Enum.VerticalAlignment.Top})
end
local function text(props)
    props.BackgroundTransparency = 1
    props.FontFace = props.FontFace or F.Regular
    props.TextSize = props.TextSize or 12
    props.TextColor3 = props.TextColor3 or C.Text
    props.TextXAlignment = props.TextXAlignment or Enum.TextXAlignment.Left
    return new("TextLabel", props)
end
local function tween(obj, time, goal)
    local t = TweenService:Create(obj, TweenInfo.new(time, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), goal)
    t:Play()
    return t
end
local function safeCall(fn, ...)
    if type(fn) ~= "function" then return end
    local args = table.pack(...)
    task.spawn(function()
        local ok, err = pcall(fn, unpack(args, 1, args.n))
        if not ok then warn("[catn ui] callback error: " .. tostring(err)) end
    end)
end
local function keyName(key)
    if typeof(key) ~= "EnumItem" then return "None" end
    local names = {LeftControl = "LCtrl", RightControl = "RCtrl", LeftShift = "LShift", RightShift = "RShift", LeftAlt = "LAlt", RightAlt = "RAlt",
        Return = "Enter", MouseButton1 = "M1", MouseButton2 = "M2", MouseButton3 = "M3", Backquote = "`"}
    return names[key.Name] or key.Name
end
local function round(v, step)
    step = step or 1
    local r = math.floor(v / step + 0.5) * step
    local decimals = tostring(step):match("%.(%d+)")
    if decimals then r = tonumber(string.format("%." .. #decimals .. "f", r)) end
    return r
end
local function fmt(v)
    if math.floor(v) == v then return tostring(math.floor(v)) end
    return tostring(v)
end
local function toHex(c)
    return string.format("%02X%02X%02X", math.floor(c.R * 255 + 0.5), math.floor(c.G * 255 + 0.5), math.floor(c.B * 255 + 0.5))
end
local function fromHex(h)
    h = tostring(h or ""):gsub("#", "")
    if #h ~= 6 then return nil end
    local r, g, b = tonumber(h:sub(1, 2), 16), tonumber(h:sub(3, 4), 16), tonumber(h:sub(5, 6), 16)
    if not (r and g and b) then return nil end
    return Color3.fromRGB(r, g, b)
end
local function isPress(i) return i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch end
local function isMove(i) return i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch end

local function guiParent()
    if type(gethui) == "function" then
        local ok, h = pcall(gethui)
        if ok and h then return h end
    end
    if pcall(function() return CoreGui.Name end) then return CoreGui end
    return plr:WaitForChild("PlayerGui")
end
local function screenGui(name, order)
    local g = new("ScreenGui", {Name = name, ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, DisplayOrder = order or 100, IgnoreGuiInset = true})
    if type(syn) == "table" and type(syn.protect_gui) == "function" then pcall(syn.protect_gui, g) end
    g.Parent = guiParent()
    return g
end

local fs = {ok = type(writefile) == "function" and type(readfile) == "function"}
function fs.read(path)
    if not fs.ok then return nil end
    local ok, res = pcall(function()
        if type(isfile) == "function" and not isfile(path) then return nil end
        return readfile(path)
    end)
    return ok and res or nil
end
function fs.write(path, data)
    if not fs.ok then return end
    pcall(function()
        local built = ""
        for part in path:gmatch("([^/]+)/") do
            built = built == "" and part or (built .. "/" .. part)
            if type(makefolder) == "function" and (type(isfolder) ~= "function" or not isfolder(built)) then makefolder(built) end
        end
        writefile(path, data)
    end)
end
Vanta.fs = fs

-- Inter, cached in the executor's workspace; Builder Sans until it's ready
local fontTried = false
local function loadFonts()
    if fontTried then return end
    fontTried = true
    if not fs.ok or type(getcustomasset) ~= "function" or type(isfile) ~= "function" then return end
    local done, fam = false, nil
    task.spawn(function()
        local ok, res = pcall(function()
            local base = "https://cdn.jsdelivr.net/gh/rsms/inter@v3.19/docs/font-files/Inter-"
            local faces = {}
            for _, w in ipairs({{"Regular", 400}, {"Medium", 500}, {"SemiBold", 600}}) do
                local file = "Vanta/Inter-" .. w[1] .. ".otf"
                if not isfile(file) then fs.write(file, game:HttpGet(base .. w[1] .. ".otf")) end
                table.insert(faces, {name = w[1], weight = w[2], style = "normal", assetId = getcustomasset(file)})
            end
            fs.write("Vanta/Inter.json", HttpService:JSONEncode({name = "Inter", faces = faces}))
            return getcustomasset("Vanta/Inter.json")
        end)
        if ok then fam = res end
        done = true
    end)
    local waited = 0
    while not done and waited < 4 do task.wait(0.05) waited = waited + 0.05 end
    if type(fam) == "string" then
        F.Regular = Font.new(fam, Enum.FontWeight.Regular)
        F.Medium = Font.new(fam, Enum.FontWeight.Medium)
        F.SemiBold = Font.new(fam, Enum.FontWeight.SemiBold)
    end
end

local function icon(parent, name, size, color, props)
    local id = ICONS[name]
    if type(id) ~= "string" then
        if name then Vanta.MissingIcons[name] = true end
        id = ""
    end
    local img = new("ImageLabel", {BackgroundTransparency = 1, Image = id, ImageColor3 = color or C.Sub, Size = UDim2.fromOffset(size, size),
        AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Parent = parent})
    for k, v in pairs(props or {}) do img[k] = v end
    return img
end

Vanta.Themes, Vanta.Accents = {}, ACCENTS
function Vanta.ThemeActive() return false end
function Vanta.ThemeList() return {"Onyx"} end

---------------------------------------------------------------- notifications
local TYPE_COLOR = {Success = C.Good, Warning = C.Warn, Error = C.Bad}
function U.notify(win, opts)
    opts = opts or {}
    local holder = SH.notifyHolder
    if not holder or not holder.Parent then
        local g = screenGui("CatnNotify", 200)
        holder = new("Frame", {BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -14, 1, -14),
            Size = UDim2.new(0, 280, 1, -28), Parent = g}, {list(6, nil, Enum.HorizontalAlignment.Right, Enum.VerticalAlignment.Bottom)})
        SH.notifyHolder = holder
    end
    local accent = TYPE_COLOR[opts.Type] or (win and win.Accent) or ACCENTS.Mono
    local dur = tonumber(opts.Duration) or 4
    SH.notifyN = (SH.notifyN or 0) + 1
    local card = new("TextButton", {Text = "", AutoButtonColor = false, BackgroundColor3 = C.Side, Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y, LayoutOrder = SH.notifyN, ClipsDescendants = true, Parent = holder}, {corner(6), stroke(), pad(14, 12, 9, 11)})
    new("Frame", {BackgroundColor3 = accent, Position = UDim2.new(0, -14, 0, -9), Size = UDim2.new(0, 2, 1, 20), Parent = card})
    local body = new("Frame", {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, Parent = card}, {list(2)})
    text({Text = tostring(opts.Title or "Notice"), FontFace = F.SemiBold, TextSize = 12, Size = UDim2.new(1, 0, 0, 15), LayoutOrder = 1, Parent = body})
    if opts.Content and opts.Content ~= "" then
        text({Text = tostring(opts.Content), TextSize = 11, TextColor3 = C.Sub, TextWrapped = true, Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y, LayoutOrder = 2, Parent = body})
    end
    local bar = new("Frame", {BackgroundColor3 = accent, BackgroundTransparency = 0.4, AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, -14, 1, 11),
        Size = UDim2.new(1, 26, 0, 1), Parent = card})
    local gone = false
    local function close()
        if gone then return end
        gone = true
        card:Destroy()
    end
    card.MouseButton1Click:Connect(close)
    tween(bar, dur, {Size = UDim2.new(0, 0, 0, 1)})
    task.delay(dur, close)
end
function Vanta.Notify(selfOrVanta, opts)
    if selfOrVanta == Vanta then U.notify(nil, opts) else U.notify(selfOrVanta, opts) end
end

---------------------------------------------------------------- launcher bar (one pill per window, top centre)
local function launcher()
    local bar = SH.launcher
    if bar and bar.Parent then return bar end
    local g = screenGui("CatnLauncher", 160)
    bar = new("Frame", {BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 6), Size = UDim2.fromOffset(0, 24),
        AutomaticSize = Enum.AutomaticSize.X, Parent = g}, {list(4, Enum.FillDirection.Horizontal, nil, Enum.VerticalAlignment.Center)})
    SH.launcher = bar
    return bar
end

---------------------------------------------------------------- window
local Window = {}
Window.__index = Window
local Tab, Section = {}, {}
Tab.__index, Section.__index = Tab, Section

local SIDE_W, TOP_H, ROW_H = 150, 42, 32

function Window:Notify(opts) U.notify(self, opts) end
function Window:bind() end
function Window:glowEdge() end
function Window:icon(parent, name, size, _, props) return icon(parent, name, size, self.Accent, props) end
function Window:SetBlur(v) self.BlurPref = v == true end
function Window:SetTheme() end

function Window:_scale() return (self.BaseScale or 1) * (self.UserScale or 1) end
function Window:_flush()
    if not self.ConfigPath then return end
    local out = {}
    for k, v in pairs(self.Saved) do out[k] = v end
    for flag, f in pairs(self.Flags) do
        local ok, v = pcall(f.Save)
        if ok and v ~= nil then out[flag] = v end
    end
    out.__key, out.__scale, out.__onyx_accent, out.__onyx_spot = self.Key and self.Key.Name, self.UserScale, self.AccentName, self.Spot
    local ok, json = pcall(HttpService.JSONEncode, HttpService, out)
    if ok then fs.write(self.ConfigPath, json) end
end
function Window:_save()
    if not self.ConfigPath or self.Destroyed then return end
    if self.SaveQueued then return end
    self.SaveQueued = true
    task.delay(0.8, function()
        self.SaveQueued = false
        if not self.Destroyed then self:_flush() end
    end)
end
function Window:_flag(flag, get, set, save, load)
    if not flag then return nil end
    self.Flags[flag] = {Get = get, Set = set, Save = save or get}
    local saved = self.Saved[flag]
    if saved ~= nil then
        local ok, v = pcall(load or function(x) return x end, saved)
        if ok and v ~= nil then return v end
    end
    return nil
end
function Window:_index(tab, name, desc, row, sec)
    if not name or name == "" then return end
    local e = {name = tostring(name), desc = tostring(desc or ""), tab = tab, row = row, sec = sec}
    table.insert(self.Index, e)
    return e
end
function Window:_paintAccent()
    for _, fn in ipairs(self.Redraws) do pcall(fn) end
end
function Window:SetAccent(name)
    if not ACCENTS[name] then return end
    self.AccentName, self.Accent = name, ACCENTS[name]
    self.OnAccent = name == "Mono" and C.Bg or Color3.new(1, 1, 1)
    self:_paintAccent()
    self:_save()
end
function Window:SetKey(key)
    if typeof(key) == "EnumItem" and key.EnumType == Enum.KeyCode then
        self.Key = key
        self:_save()
    end
end
function Window:SetScale(v)
    self.UserScale = math.clamp(tonumber(v) or 1, 0.6, 1.5)
    self.Scale.Scale = self:_scale()
    self:_save()
end
function Window:SetBadge(on)
    self.Badge = on == true
    if self.PaintPill then self.PaintPill() end
end
function Window:ResetPosition()
    self.Spot = nil
    self.Root.Position = UDim2.fromScale(0.5, 0.5)
    self:_save()
end
function Window:SetOpen(open)
    if self.Destroyed then return end
    open = open == true
    self.Open = open
    self.Gui.Enabled = open
    if open then
        self.Scale.Scale = self:_scale() * 0.97
        tween(self.Scale, 0.18, {Scale = self:_scale()})
    end
    if self.PaintPill then self.PaintPill() end
end
function Window:Toggle() self:SetOpen(not self.Open) end
function Window:SetSidebar() end

function Window:Destroy()
    if self.Destroyed then return end
    self.Destroyed = true
    pcall(function() self:_flush() end)
    for _, c in ipairs(self.Conns) do pcall(function() c:Disconnect() end) end
    if self.Pill then self.Pill:Destroy() end
    if self.Fab then self.Fab:Destroy() end
    self.Gui:Destroy()
    for i, w in ipairs(SH.windows) do if w == self then table.remove(SH.windows, i) break end end
    if self.OnDestroy then safeCall(self.OnDestroy) end
end

local function draggable(handle, target, conns, onMove)
    local dragging, start, origin
    table.insert(conns, handle.InputBegan:Connect(function(input)
        if not isPress(input) then return end
        dragging, start, origin = true, input.Position, target.Position
        local c
        c = input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then dragging = false c:Disconnect() end
        end)
    end))
    table.insert(conns, UserInputService.InputChanged:Connect(function(input)
        if not dragging or not isMove(input) then return end
        local d = input.Position - start
        target.Position = UDim2.new(origin.X.Scale, origin.X.Offset + d.X, origin.Y.Scale, origin.Y.Offset + d.Y)
        if onMove then onMove() end
    end))
end

function Vanta:Window(opts)
    opts = opts or {}
    plr = Players.LocalPlayer or plr
    while not plr do task.wait() plr = Players.LocalPlayer end
    loadFonts()
    local self = setmetatable({}, Window)
    self.Title, self.Subtitle = tostring(opts.Title or "Catn Hub"), tostring(opts.Subtitle or "")
    self.Key = (typeof(opts.Key) == "EnumItem" and opts.Key.EnumType == Enum.KeyCode) and opts.Key or Enum.KeyCode.RightControl
    self.OnDestroy = opts.OnDestroy
    self.Tabs, self.Flags, self.Conns, self.Redraws, self.Index, self.Binds, self.Toggles = {}, {}, {}, {}, {}, {}, {}
    self.Open, self.Destroyed, self.UserScale, self.ThemeName = true, false, 1, "Onyx"
    self.AccentName = "Mono"
    table.insert(SH.windows, self)

    self.ConfigPath = opts.Config and (tostring(opts.Config) .. "/settings.json") or nil
    self.Saved = {}
    if self.ConfigPath then
        local raw = fs.read(self.ConfigPath)
        local ok, data = pcall(HttpService.JSONDecode, HttpService, raw or "")
        if ok and type(data) == "table" then self.Saved = data end
        local s = self.Saved
        if type(s.__key) == "string" then
            local okK, k = pcall(function() return Enum.KeyCode[s.__key] end)
            if okK and k then self.Key = k end
        end
        if type(s.__scale) == "number" then self.UserScale = math.clamp(s.__scale, 0.6, 1.5) end
        if type(s.__onyx_accent) == "string" and ACCENTS[s.__onyx_accent] then self.AccentName = s.__onyx_accent end
        if type(s.__onyx_spot) == "table" and tonumber(s.__onyx_spot.x) and tonumber(s.__onyx_spot.y) then self.Spot = s.__onyx_spot end
    end
    self.Accent = ACCENTS[self.AccentName]
    self.OnAccent = self.AccentName == "Mono" and C.Bg or Color3.new(1, 1, 1)

    local size = opts.Size or UDim2.fromOffset(640, 420)
    if typeof(size) ~= "UDim2" then size = UDim2.fromOffset(640, 420) end
    local gui = screenGui("Catn_" .. HttpService:GenerateGUID(false):sub(1, 8), 150)
    self.Gui = gui
    local root = new("Frame", {Name = "Window", BackgroundColor3 = C.Bg, AnchorPoint = Vector2.new(0.5, 0.5),
        Position = self.Spot and UDim2.new(0.5, self.Spot.x, 0.5, self.Spot.y) or UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(math.clamp(size.X.Offset, 520, 1000), math.clamp(size.Y.Offset, 340, 720)), Active = true, Parent = gui},
        {corner(8), stroke(C.Stroke)})
    self.Root, self.Body, self.Content = root, root, root
    self.Scale = new("UIScale", {Scale = 1, Parent = root})

    -- sidebar
    local side = new("Frame", {BackgroundColor3 = C.Side, Size = UDim2.new(0, SIDE_W, 1, 0), Parent = root}, {corner(8)})
    new("Frame", {BackgroundColor3 = C.Side, AnchorPoint = Vector2.new(1, 0), Position = UDim2.fromScale(1, 0), Size = UDim2.new(0, 8, 1, 0), Parent = side})
    new("Frame", {BackgroundColor3 = C.Stroke, Position = UDim2.new(0, SIDE_W, 0, 0), Size = UDim2.new(0, 1, 1, 0), Parent = root})
    local brand = new("Frame", {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, TOP_H), Parent = side})
    local mark = new("Frame", {BackgroundColor3 = self.Accent, Position = UDim2.fromOffset(12, 12), Size = UDim2.fromOffset(18, 18), Parent = brand}, {corner(4)})
    local markL = text({Text = self.Title:sub(1, 1):upper(), FontFace = F.SemiBold, TextSize = 12, TextColor3 = self.OnAccent,
        TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.fromScale(1, 1), Parent = mark})
    table.insert(self.Redraws, function() mark.BackgroundColor3, markL.TextColor3 = self.Accent, self.OnAccent end)
    text({Text = self.Title, FontFace = F.SemiBold, TextSize = 13, Position = UDim2.fromOffset(38, 8), Size = UDim2.new(1, -44, 0, 14),
        TextTruncate = Enum.TextTruncate.AtEnd, Parent = brand})
    text({Text = self.Subtitle, FontFace = F.Mono, TextSize = 10, TextColor3 = C.Muted, Position = UDim2.fromOffset(38, 23), Size = UDim2.new(1, -44, 0, 12),
        TextTruncate = Enum.TextTruncate.AtEnd, Parent = brand})

    local searchWrap = new("Frame", {BackgroundColor3 = C.Field, Position = UDim2.fromOffset(10, TOP_H + 2), Size = UDim2.new(1, -20, 0, 26), Parent = side},
        {corner(5), stroke()})
    icon(searchWrap, "search", 12, C.Muted, {AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 8, 0.5, 0)})
    self.SearchBox = new("TextBox", {Text = "", PlaceholderText = "Search  Ctrl+K", FontFace = F.Regular, TextSize = 11, TextColor3 = C.Text,
        PlaceholderColor3 = C.Muted, TextXAlignment = Enum.TextXAlignment.Left, BackgroundTransparency = 1, ClearTextOnFocus = false,
        Position = UDim2.fromOffset(26, 0), Size = UDim2.new(1, -32, 1, 0), Parent = searchWrap})

    self.TabList = new("ScrollingFrame", {BackgroundTransparency = 1, Position = UDim2.fromOffset(0, TOP_H + 36), Size = UDim2.new(1, 0, 1, -(TOP_H + 36) - 46),
        CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollBarThickness = 0, Parent = side}, {list(2), pad(8, 8, 2, 4)})

    local foot = new("Frame", {BackgroundTransparency = 1, AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 1), Size = UDim2.new(1, 0, 0, 44), Parent = side})
    new("Frame", {BackgroundColor3 = C.Stroke, Size = UDim2.new(1, 0, 0, 1), Parent = foot})
    local av = new("ImageLabel", {BackgroundColor3 = C.Hover, Position = UDim2.fromOffset(10, 10), Size = UDim2.fromOffset(24, 24), Parent = foot}, {corner(12)})
    task.spawn(function()
        local ok, img = pcall(Players.GetUserThumbnailAsync, Players, plr.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size48x48)
        if ok and av.Parent then av.Image = img end
    end)
    text({Text = plr.DisplayName, FontFace = F.Medium, TextSize = 11, Position = UDim2.fromOffset(42, 9), Size = UDim2.new(1, -48, 0, 13),
        TextTruncate = Enum.TextTruncate.AtEnd, Parent = foot})
    local keyHint = text({Text = "Menu key: " .. keyName(self.Key), TextSize = 10, TextColor3 = C.Muted, Position = UDim2.fromOffset(42, 23),
        Size = UDim2.new(1, -48, 0, 12), Parent = foot})
    table.insert(self.Redraws, function() keyHint.Text = "Menu key: " .. keyName(self.Key) end)

    -- top bar of the content area
    local top = new("Frame", {BackgroundTransparency = 1, Position = UDim2.fromOffset(SIDE_W + 1, 0), Size = UDim2.new(1, -SIDE_W - 1, 0, TOP_H), Parent = root})
    new("Frame", {BackgroundColor3 = C.Stroke, AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 1), Size = UDim2.new(1, 0, 0, 1), Parent = top})
    self.PageTitle = text({Text = "", FontFace = F.SemiBold, TextSize = 13, Position = UDim2.fromOffset(14, 8), Size = UDim2.new(1, -90, 0, 14), Parent = top})
    self.PageDesc = text({Text = "", TextSize = 11, TextColor3 = C.Muted, Position = UDim2.fromOffset(14, 23), Size = UDim2.new(1, -90, 0, 12),
        TextTruncate = Enum.TextTruncate.AtEnd, Parent = top})
    local function topBtn(name, x, fn)
        local b = new("TextButton", {Text = "", AutoButtonColor = false, BackgroundColor3 = C.Hover, BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.new(1, x, 0.5, 0), Size = UDim2.fromOffset(24, 24), Parent = top}, {corner(5)})
        local ic = icon(b, name, 13, C.Sub)
        b.MouseEnter:Connect(function() b.BackgroundTransparency = 0 ic.ImageColor3 = C.Text end)
        b.MouseLeave:Connect(function() b.BackgroundTransparency = 1 ic.ImageColor3 = C.Sub end)
        b.MouseButton1Click:Connect(fn)
    end
    topBtn("x", -10, function()
        self:SetOpen(false)
        U.notify(self, {Title = self.Title, Content = "Hidden. Press " .. keyName(self.Key) .. " or use the bar at the top to bring it back."})
    end)
    topBtn("minus", -38, function() self:SetOpen(false) end)

    self.Pages = new("Frame", {BackgroundTransparency = 1, Position = UDim2.fromOffset(SIDE_W + 1, TOP_H), Size = UDim2.new(1, -SIDE_W - 1, 1, -TOP_H),
        ClipsDescendants = true, Parent = root})
    self.Results = new("ScrollingFrame", {BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), CanvasSize = UDim2.new(), Visible = false,
        AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollBarThickness = 2, ScrollBarImageColor3 = C.Muted, Parent = self.Pages}, {list(2), pad(12, 12, 10, 10)})

    -- dragging (sidebar brand and top bar), resize grip
    local function moved()
        self.Spot = {x = root.Position.X.Offset, y = root.Position.Y.Offset}
        self:_save()
    end
    draggable(top, root, self.Conns, moved)
    draggable(brand, root, self.Conns, moved)
    local grip = new("TextButton", {Text = "", BackgroundTransparency = 1, AnchorPoint = Vector2.new(1, 1), Position = UDim2.fromScale(1, 1),
        Size = UDim2.fromOffset(14, 14), ZIndex = 20, Parent = root})
    icon(grip, "grip", 10, C.Muted)
    local rz, rzStart, rzSize
    grip.InputBegan:Connect(function(input)
        if not isPress(input) then return end
        rz, rzStart, rzSize = true, input.Position, root.Size
        local c
        c = input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then rz = false c:Disconnect() end
        end)
    end)
    table.insert(self.Conns, UserInputService.InputChanged:Connect(function(input)
        if not rz or not isMove(input) then return end
        local d = (input.Position - rzStart) / math.max(self.Scale.Scale, 0.01)
        root.Size = UDim2.fromOffset(math.clamp(rzSize.X.Offset + d.X, 520, 1000), math.clamp(rzSize.Y.Offset + d.Y, 340, 720))
        for _, t in ipairs(self.Tabs) do t:_balance() end
    end))

    -- fit to small screens
    local function fit()
        local cam = workspace.CurrentCamera
        if not cam then return end
        local vp = cam.ViewportSize
        self.BaseScale = math.clamp(math.min((vp.X - 24) / root.Size.X.Offset, (vp.Y - 60) / root.Size.Y.Offset), 0.45, 1)
        self.Scale.Scale = self:_scale()
    end
    if workspace.CurrentCamera then
        table.insert(self.Conns, workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(fit))
    end
    fit()

    -- keys: menu key, Ctrl+K search, script keybinds
    table.insert(self.Conns, UserInputService.InputBegan:Connect(function(input, processed)
        if self.Destroyed or self.Listening then return end
        if UserInputService:GetFocusedTextBox() then return end
        if input.KeyCode == self.Key and input.KeyCode ~= Enum.KeyCode.Unknown then self:SetOpen(not self.Open) return end
        if input.KeyCode == Enum.KeyCode.K and self.Open and (UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or UserInputService:IsKeyDown(Enum.KeyCode.RightControl)) then
            self:FocusSearch()
            return
        end
        if processed then return end
        for _, b in ipairs(self.Binds) do
            if b.key and (input.KeyCode == b.key or input.UserInputType == b.key) then task.spawn(b.fire) end
        end
    end))

    -- launcher pill
    local pill = new("TextButton", {Text = "", AutoButtonColor = false, BackgroundColor3 = C.Side, Size = UDim2.fromOffset(0, 24),
        AutomaticSize = Enum.AutomaticSize.X, Parent = launcher()}, {corner(5), stroke(), pad(9, 9, 0, 0),
        list(6, Enum.FillDirection.Horizontal, nil, Enum.VerticalAlignment.Center)})
    local dot = new("Frame", {BackgroundColor3 = C.Muted, Size = UDim2.fromOffset(6, 6), LayoutOrder = 1, Parent = pill}, {corner(3)})
    text({Text = self.Title, FontFace = F.Medium, TextSize = 11, Size = UDim2.fromOffset(0, 24), AutomaticSize = Enum.AutomaticSize.X, LayoutOrder = 2, Parent = pill})
    self.Pill = pill
    self.PaintPill = function()
        dot.BackgroundColor3 = self.Badge and C.Good or (self.Open and self.Accent or C.Muted)
        pill.Visible = self.PillOn ~= false
    end
    table.insert(self.Redraws, self.PaintPill)
    pill.MouseButton1Click:Connect(function() self:SetOpen(not self.Open) end)
    if UserInputService.TouchEnabled then
        local fab = new("TextButton", {Text = self.Title:sub(1, 1):upper(), FontFace = F.SemiBold, TextSize = 16, TextColor3 = C.Text, AutoButtonColor = false,
            BackgroundColor3 = C.Side, Position = UDim2.new(0, 14, 0.5, -20), Size = UDim2.fromOffset(40, 40), Parent = launcher().Parent}, {corner(8), stroke()})
        self.Fab = fab
        local fabConns = {}
        draggable(fab, fab, fabConns)
        for _, c in ipairs(fabConns) do table.insert(self.Conns, c) end
        local downAt
        fab.InputBegan:Connect(function(i) if isPress(i) then downAt = fab.AbsolutePosition end end)
        fab.MouseButton1Up:Connect(function()
            if downAt and (fab.AbsolutePosition - downAt).Magnitude < 6 then self:SetOpen(not self.Open) end
        end)
    end

    -- search
    self.SearchBox:GetPropertyChangedSignal("Text"):Connect(function() self:_search(self.SearchBox.Text) end)

    if opts.Settings ~= false then task.defer(function() if not self.Destroyed then self:_settingsTab() end end) end
    task.defer(function()
        if self.Destroyed then return end
        if not self.Current and self.Tabs[1] then self:Select(self.Tabs[1]) end
    end)
    self:SetOpen(opts.StartClosed ~= true)
    return self
end

function Window:FocusSearch()
    if not self.Open then self:SetOpen(true) end
    self.SearchBox:CaptureFocus()
end

function Window:_search(q)
    q = tostring(q or ""):lower():gsub("^%s+", ""):gsub("%s+$", "")
    for _, c in ipairs(self.Results:GetChildren()) do if c:IsA("GuiObject") then c:Destroy() end end
    local searching = q ~= ""
    self.Results.Visible = searching
    for _, t in ipairs(self.Tabs) do t.Page.Visible = not searching and t == self.Current end
    if not searching then
        if self.Current then self.PageTitle.Text, self.PageDesc.Text = self.Current.Name, self.Current.Desc end
        return
    end
    self.PageTitle.Text, self.PageDesc.Text = "Search", "Results for \"" .. q .. "\""
    local hits = {}
    for _, e in ipairs(self.Index) do
        local n = e.name:lower()
        local at = n:find(q, 1, true)
        local score = at and (at == 1 and 3 or 2) or (e.desc:lower():find(q, 1, true) and 1 or nil)
        if score and e.row.Parent then table.insert(hits, {e = e, s = score}) end
    end
    table.sort(hits, function(a, b) return a.s > b.s end)
    for i, h in ipairs(hits) do
        if i > 40 then break end
        local e = h.e
        local b = new("TextButton", {Text = "", AutoButtonColor = false, BackgroundColor3 = C.Hover, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 34),
            LayoutOrder = i, Parent = self.Results}, {corner(5)})
        text({Text = e.name, FontFace = F.Medium, Position = UDim2.fromOffset(10, 4), Size = UDim2.new(1, -20, 0, 14), Parent = b})
        text({Text = e.tab.Name .. (e.sec and e.sec.Name and ("  ›  " .. e.sec.Name) or ""), TextSize = 10, TextColor3 = C.Muted,
            Position = UDim2.fromOffset(10, 19), Size = UDim2.new(1, -20, 0, 12), Parent = b})
        b.MouseEnter:Connect(function() b.BackgroundTransparency = 0 end)
        b.MouseLeave:Connect(function() b.BackgroundTransparency = 1 end)
        b.MouseButton1Click:Connect(function()
            self.SearchBox.Text = ""
            self:Select(e.tab)
            if e.sec and e.sec.Collapsed then e.sec:SetCollapsed(false) end
            task.defer(function()
                local page = e.tab.Page
                local y = e.row.AbsolutePosition.Y - page.AbsolutePosition.Y + page.CanvasPosition.Y
                page.CanvasPosition = Vector2.new(0, math.max(0, y / math.max(self.Scale.Scale, 0.01) - 40))
                local flash = new("Frame", {BackgroundColor3 = self.Accent, BackgroundTransparency = 0.8, Size = UDim2.fromScale(1, 1), ZIndex = 0, Parent = e.row})
                tween(flash, 1.2, {BackgroundTransparency = 1})
                task.delay(1.3, function() flash:Destroy() end)
            end)
        end)
    end
    if #hits == 0 then
        text({Text = "Nothing matches.", TextColor3 = C.Muted, Size = UDim2.new(1, 0, 0, 24), Parent = self.Results})
    end
end

function Window:Select(tab)
    if type(tab) == "string" then
        for _, t in ipairs(self.Tabs) do if t.Name == tab then tab = t break end end
    end
    if type(tab) ~= "table" or not tab.Page then return end
    if tab.Group and not tab.Group.Open then tab.Group:SetOpen(true) end
    if self.SearchBox.Text ~= "" then self.SearchBox.Text = "" end
    local old = self.Current
    self.Current = tab
    if old and old ~= tab then old.Page.Visible = false old:_paint() end
    tab.Page.Visible = true
    tab:_paint()
    tab:_balance()
    self.PageTitle.Text, self.PageDesc.Text = tab.Name, tab.Desc
end

function Window:Tab(opts, group)
    if type(opts) == "string" then opts = {Name = opts} end
    opts = opts or {}
    local tab = setmetatable({Window = self, Name = tostring(opts.Name or "Tab"), Desc = tostring(opts.Desc or opts.Description or ""), Sections = {}, Group = group}, Tab)
    table.insert(self.Tabs, tab)
    self.TabOrder = (self.TabOrder or 0) + 1
    local btn = new("TextButton", {Text = "", AutoButtonColor = false, BackgroundColor3 = C.Hover, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 28),
        LayoutOrder = self.TabOrder, Parent = group and group.Box or self.TabList}, {corner(5)})
    tab.Btn = btn
    local bar = new("Frame", {BackgroundColor3 = self.Accent, Position = UDim2.fromOffset(0, 7), Size = UDim2.fromOffset(2, 14), Visible = false, Parent = btn}, {corner(1)})
    local ic = icon(btn, opts.Icon or "circle", 14, C.Sub, {AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 10, 0.5, 0)})
    local lbl = text({Text = tab.Name, FontFace = F.Medium, TextColor3 = C.Sub, Position = UDim2.fromOffset(32, 0), Size = UDim2.new(1, -36, 1, 0),
        TextTruncate = Enum.TextTruncate.AtEnd, Parent = btn})
    function tab._paint()
        local on = self.Current == tab
        btn.BackgroundTransparency = on and 0 or 1
        bar.Visible, bar.BackgroundColor3 = on, self.Accent
        lbl.TextColor3 = on and C.Text or C.Sub
        ic.ImageColor3 = on and self.Accent or C.Sub
    end
    table.insert(self.Redraws, tab._paint)
    btn.MouseEnter:Connect(function() if self.Current ~= tab then lbl.TextColor3 = C.Text end end)
    btn.MouseLeave:Connect(function() tab:_paint() end)
    btn.MouseButton1Click:Connect(function() self:Select(tab) end)

    tab.Page = new("ScrollingFrame", {BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), CanvasSize = UDim2.new(), Visible = false,
        AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollBarThickness = 2, ScrollBarImageColor3 = C.Muted, Parent = self.Pages},
        {pad(12, 12, 12, 12), list(10, Enum.FillDirection.Horizontal)})
    tab.Cols = {}
    for i = 1, 2 do
        tab.Cols[i] = new("Frame", {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, LayoutOrder = i, Parent = tab.Page}, {list(10)})
    end
    tab:_paint()
    return tab
end

function Window:Group(opts)
    opts = opts or {}
    self.TabOrder = (self.TabOrder or 0) + 1
    local holder = new("Frame", {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, LayoutOrder = self.TabOrder,
        Parent = self.TabList}, {list(2)})
    local head = new("TextButton", {Text = "", AutoButtonColor = false, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 22), LayoutOrder = 0, Parent = holder})
    text({Text = string.upper(tostring(opts.Name or "Group")), FontFace = F.SemiBold, TextSize = 10, TextColor3 = C.Muted, Position = UDim2.fromOffset(10, 0),
        Size = UDim2.new(1, -30, 1, 0), Parent = head})
    local chev = icon(head, "chevron-down", 11, C.Muted, {AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -8, 0.5, 0)})
    local box = new("Frame", {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, LayoutOrder = 1, Parent = holder}, {list(2)})
    local group = {Box = box, Open = opts.Open ~= false}
    function group.SetOpen(_, v)
        group.Open = v == true
        box.Visible = group.Open
        chev.Rotation = group.Open and 0 or -90
    end
    function group.Tab(_, t) return self:Tab(t, group) end
    head.MouseButton1Click:Connect(function() group:SetOpen(not group.Open) end)
    group:SetOpen(group.Open)
    return group
end

function Window:Dialog(opts)
    opts = opts or {}
    local modal = new("TextButton", {Text = "", AutoButtonColor = false, BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 0.45,
        Size = UDim2.fromScale(1, 1), ZIndex = 100, Parent = self.Root}, {corner(8)})
    local card = new("Frame", {BackgroundColor3 = C.Side, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(300, 0),
        AutomaticSize = Enum.AutomaticSize.Y, ZIndex = 101, Parent = modal}, {corner(7), stroke(), pad(16, 16, 14, 14), list(8)})
    text({Text = tostring(opts.Title or "Are you sure?"), FontFace = F.SemiBold, TextSize = 13, Size = UDim2.new(1, 0, 0, 16), LayoutOrder = 1, ZIndex = 102, Parent = card})
    text({Text = tostring(opts.Content or ""), TextSize = 12, TextColor3 = C.Sub, TextWrapped = true, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
        LayoutOrder = 2, ZIndex = 102, Parent = card})
    local row = new("Frame", {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 34), LayoutOrder = 3, ZIndex = 102, Parent = card},
        {list(6, Enum.FillDirection.Horizontal, Enum.HorizontalAlignment.Right, Enum.VerticalAlignment.Bottom)})
    local function close() modal:Destroy() end
    for i, b in ipairs(opts.Buttons or {{Text = "OK"}}) do
        local style = b.Style
        local bg = style == "Primary" and self.Accent or style == "Danger" and C.Bad or C.Hover
        local fg = style == "Primary" and self.OnAccent or style == "Danger" and Color3.new(1, 1, 1) or C.Text
        local btn = new("TextButton", {Text = tostring(b.Text or "OK"), FontFace = F.Medium, TextSize = 12, TextColor3 = fg, AutoButtonColor = false,
            BackgroundColor3 = bg, Size = UDim2.fromOffset(0, 26), AutomaticSize = Enum.AutomaticSize.X, LayoutOrder = i, ZIndex = 103, Parent = row},
            {corner(5), pad(12, 12, 0, 0)})
        if not style then stroke().Parent = btn end
        btn.MouseButton1Click:Connect(function()
            close()
            safeCall(b.Callback)
        end)
    end
    return {Close = close}
end

---------------------------------------------------------------- sections and rows
function Tab:Section(name, opts)
    opts = opts or {}
    local win = self.Window
    local sec = setmetatable({Window = win, Tab = self, Name = name, Rows = 0}, Section)
    table.insert(self.Sections, sec)
    sec.Frame = new("Frame", {BackgroundColor3 = C.Card, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, LayoutOrder = #self.Sections,
        Parent = self.Cols[1]}, {corner(6), stroke(), list(0)})
    if name and name ~= "" then
        local head = new("TextButton", {Text = "", AutoButtonColor = false, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 28), LayoutOrder = 0, Parent = sec.Frame})
        text({Text = string.upper(tostring(name)), FontFace = F.SemiBold, TextSize = 10, TextColor3 = C.Muted, Position = UDim2.fromOffset(12, 0),
            Size = UDim2.new(1, -36, 1, 0), Parent = head})
        sec.Chevron = icon(head, "chevron-down", 11, C.Muted, {AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -10, 0.5, 0)})
        head.MouseButton1Click:Connect(function() sec:SetCollapsed(not sec.Collapsed) end)
        new("Frame", {BackgroundColor3 = C.Stroke, Size = UDim2.new(1, 0, 0, 1), LayoutOrder = 1, Parent = sec.Frame})
    end
    sec.Content = new("Frame", {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, LayoutOrder = 2,
        Parent = sec.Frame}, {list(0), pad(0, 0, 2, 2)})
    if opts.Collapsed then sec:SetCollapsed(true) end
    self:_balance()
    return sec
end

-- one column until the page is wide enough for two
function Tab:_balance()
    local w = self.Page.AbsoluteSize.X / math.max(self.Window.Scale.Scale, 0.01)
    local two = w >= 600 and #self.Sections > 1
    self.Cols[1].Size = two and UDim2.new(0.5, -5, 0, 0) or UDim2.new(1, 0, 0, 0)
    self.Cols[2].Visible = two
    local h = {0, 0}
    for _, sec in ipairs(self.Sections) do
        local c = (not two or h[1] <= h[2]) and 1 or 2
        if sec.Frame.Parent ~= self.Cols[c] then sec.Frame.Parent = self.Cols[c] end
        h[c] = h[c] + (sec.Collapsed and 30 or (sec.Rows * 34 + 30))
    end
    self.Cols[2].Size = UDim2.new(0.5, -5, 0, 0)
end

function Section:SetCollapsed(v)
    self.Collapsed = v == true
    self.Content.Visible = not self.Collapsed
    if self.Chevron then self.Chevron.Rotation = self.Collapsed and -90 or 0 end
end

local function defaultSection(tab)
    if not tab.Default then tab.Default = tab:Section(nil) end
    return tab.Default
end

-- a row: label (+ desc, + tag) on the left, the control on the right; grows with its description
local function row(sec, h, rightW, opts)
    sec.Rows = sec.Rows + 1
    -- only text rows auto-size; control rows follow their label's height (controls are centred by scale, which AutomaticSize handles badly)
    local f = new("Frame", {BackgroundColor3 = C.Hover, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, h),
        AutomaticSize = h == 0 and Enum.AutomaticSize.Y or Enum.AutomaticSize.None, LayoutOrder = sec.Rows, Parent = sec.Content})
    sec.LastRow = f
    if not opts then return f end
    local holder = new("Frame", {BackgroundTransparency = 1, Size = UDim2.new(1, -(rightW or 0) - 24, 0, h), AutomaticSize = Enum.AutomaticSize.Y,
        Position = UDim2.fromOffset(12, 0), Parent = f}, {list(1, nil, nil, Enum.VerticalAlignment.Center), pad(0, 0, 8, 8)})
    holder:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
        if holder.AutomaticSize == Enum.AutomaticSize.None then return end
        f.Size = UDim2.new(1, 0, 0, math.max(h, math.ceil(holder.AbsoluteSize.Y / math.max(sec.Window.Scale.Scale, 0.01))))
    end)
    local line = new("Frame", {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 15), LayoutOrder = 1, Parent = holder},
        {list(6, Enum.FillDirection.Horizontal, nil, Enum.VerticalAlignment.Center)})
    local title = text({Text = tostring(opts.Name or opts.Title or ""), FontFace = F.Medium, TextSize = 12, Size = UDim2.fromOffset(0, 15),
        AutomaticSize = Enum.AutomaticSize.X, LayoutOrder = 1, Parent = line})
    if opts.Tag then
        local accent = sec.Window.Accent
        local tag = new("Frame", {BackgroundColor3 = accent, BackgroundTransparency = 0.82, Size = UDim2.fromOffset(0, 14), AutomaticSize = Enum.AutomaticSize.X,
            LayoutOrder = 2, Parent = line}, {corner(3), pad(5, 5, 0, 0)})
        text({Text = string.upper(tostring(opts.Tag)), FontFace = F.SemiBold, TextSize = 9, TextColor3 = accent, Size = UDim2.fromOffset(0, 14),
            AutomaticSize = Enum.AutomaticSize.X, Parent = tag})
    end
    local desc = opts.Desc or opts.Description
    if desc and desc ~= "" then
        text({Text = tostring(desc), TextSize = 11, TextColor3 = C.Muted, TextWrapped = true, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
            LayoutOrder = 2, Parent = holder})
    end
    f.MouseEnter:Connect(function() f.BackgroundTransparency = 0.6 end)
    f.MouseLeave:Connect(function() f.BackgroundTransparency = 1 end)
    return f, title
end

local function rightAt(f, w, h, props)
    local o = new("Frame", {BackgroundColor3 = C.Field, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -12, 0.5, 0), Size = UDim2.fromOffset(w, h),
        Parent = f}, {corner(5), stroke()})
    for k, v in pairs(props or {}) do o[k] = v end
    return o
end

function Section:Button(opts)
    local win = self.Window
    local label = tostring(opts.ButtonText or opts.Text or "Run")
    local w = math.max(56, #label * 7 + 22)
    local f, title = row(self, ROW_H, w, opts)
    local style = opts.Style
    local b = new("TextButton", {Text = label, FontFace = F.Medium, TextSize = 11, AutoButtonColor = false, AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -12, 0.5, 0), Size = UDim2.fromOffset(w, 22), Parent = f}, {corner(5)})
    local function paint()
        if style == "Primary" then b.BackgroundColor3, b.TextColor3 = win.Accent, win.OnAccent
        elseif style == "Danger" then b.BackgroundColor3, b.TextColor3 = C.Bad, Color3.new(1, 1, 1)
        else b.BackgroundColor3, b.TextColor3 = C.Hover, C.Text end
    end
    paint()
    table.insert(win.Redraws, paint)
    if style ~= "Primary" and style ~= "Danger" then stroke().Parent = b end
    b.MouseEnter:Connect(function() b.BackgroundTransparency = 0.15 end)
    b.MouseLeave:Connect(function() b.BackgroundTransparency = 0 end)
    b.MouseButton1Click:Connect(function() safeCall(opts.Callback) end)
    win:_index(self.Tab, opts.Name, opts.Desc, f, self)
    local obj = {}
    function obj:SetName(t) title.Text = tostring(t) end
    function obj:SetText(t) b.Text = tostring(t) end
    return obj
end

function Section:Toggle(opts)
    local win = self.Window
    local value, locked = opts.Default == true, false
    local f = row(self, ROW_H, 34, opts)
    local hit = new("TextButton", {Text = "", BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), ZIndex = 3, Parent = f})
    local sw = new("Frame", {BackgroundColor3 = C.Hover, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -12, 0.5, 0), Size = UDim2.fromOffset(28, 16),
        Parent = f}, {corner(8)})
    local swStroke = stroke()
    swStroke.Parent = sw
    local knob = new("Frame", {BackgroundColor3 = C.Sub, AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 2, 0.5, 0), Size = UDim2.fromOffset(12, 12),
        Parent = sw}, {corner(6)})
    local function draw(instant)
        local d = instant and 0 or 0.14
        tween(sw, d, {BackgroundColor3 = value and win.Accent or C.Hover})
        tween(knob, d, {Position = value and UDim2.new(1, -14, 0.5, 0) or UDim2.new(0, 2, 0.5, 0), BackgroundColor3 = value and win.OnAccent or C.Sub})
        swStroke.Transparency = value and 1 or 0
    end
    table.insert(win.Redraws, function() draw(true) end)
    local obj, listeners = {}, {}
    function obj:Set(v, silent)
        if locked and v == true then return end
        value = v == true
        draw()
        if not silent then safeCall(opts.Callback, value) end
        for _, fn in ipairs(listeners) do pcall(fn, value) end
        win:_save()
    end
    function obj:Get() return value end
    function obj:OnChanged(fn) table.insert(listeners, fn) end
    function obj:Lock() locked = true f.BackgroundTransparency = 0.5 if value then obj:Set(false) end end
    function obj:Unlock() locked = false f.BackgroundTransparency = 1 end
    table.insert(win.Toggles, {name = opts.Name or "?", sec = self, get = function() return value end})
    local saved = win:_flag(opts.Flag, function() return value end, function(v) obj:Set(v) end)
    if saved ~= nil then value = saved == true end
    draw(true)
    hit.MouseButton1Click:Connect(function() if not locked then obj:Set(not value) end end)
    win:_index(self.Tab, opts.Name, opts.Desc, f, self)
    safeCall(opts.Callback, value)
    return obj
end

function Section:Slider(opts)
    local win = self.Window
    local min, max = opts.Min or 0, opts.Max or 100
    local step = opts.Step or opts.Increment or 1
    local suffix = opts.Suffix or ""
    local value = math.clamp(opts.Default or min, min, max)
    local f = row(self, 46, 70, opts)
    local holder = f:FindFirstChildOfClass("Frame")
    holder:FindFirstChildOfClass("UIPadding").PaddingBottom = UDim.new(0, 22)
    local box = new("TextBox", {Text = "", FontFace = F.Mono, TextSize = 11, TextColor3 = C.Sub, BackgroundTransparency = 1, ClearTextOnFocus = false,
        TextXAlignment = Enum.TextXAlignment.Right, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -12, 0, 7), Size = UDim2.fromOffset(70, 16), Parent = f})
    local track = new("Frame", {BackgroundColor3 = C.Stroke, AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 12, 1, -12), Size = UDim2.new(1, -24, 0, 3),
        Parent = f}, {corner(2)})
    local fill = new("Frame", {BackgroundColor3 = win.Accent, Size = UDim2.fromScale(0, 1), Parent = track}, {corner(2)})
    local knob = new("Frame", {BackgroundColor3 = C.Text, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0, 0.5), Size = UDim2.fromOffset(10, 10),
        ZIndex = 2, Parent = track}, {corner(5)})
    table.insert(win.Redraws, function() fill.BackgroundColor3 = win.Accent end)
    local obj = {}
    local function draw()
        local r = (max > min) and (value - min) / (max - min) or 0
        fill.Size = UDim2.fromScale(r, 1)
        knob.Position = UDim2.fromScale(r, 0.5)
        box.Text = fmt(value) .. suffix
    end
    function obj:Set(v, silent)
        v = tonumber(v)
        if not v then draw() return end
        v = math.clamp(round(v - min, step) + min, min, max)
        local changed = v ~= value
        value = v
        draw()
        if changed and not silent then safeCall(opts.Callback, value) end
        if changed then win:_save() end
    end
    function obj:Get() return value end
    local saved = win:_flag(opts.Flag, function() return value end, function(v) obj:Set(v) end)
    if type(saved) == "number" then value = math.clamp(saved, min, max) end
    draw()
    local dragging = false
    local function fromX(x)
        local r = math.clamp((x - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1), 0, 1)
        obj:Set(min + (max - min) * r)
    end
    local hit = new("TextButton", {Text = "", BackgroundTransparency = 1, AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 0, 1, 0), Size = UDim2.new(1, 0, 0, 24),
        ZIndex = 3, Parent = f})
    hit.InputBegan:Connect(function(input) if isPress(input) then dragging = true fromX(input.Position.X) end end)
    table.insert(win.Conns, UserInputService.InputChanged:Connect(function(input) if dragging and isMove(input) then fromX(input.Position.X) end end))
    table.insert(win.Conns, UserInputService.InputEnded:Connect(function(input) if isPress(input) then dragging = false end end))
    box.FocusLost:Connect(function() obj:Set(tonumber((box.Text:gsub("[^%d%.%-]", ""))) or value) end)
    win:_index(self.Tab, opts.Name, opts.Desc, f, self)
    safeCall(opts.Callback, value)
    return obj
end

function Section:Dropdown(opts)
    local win = self.Window
    local multi = opts.Multi == true
    local options = opts.Options or opts.Values or {}
    local value
    if multi then
        value = {}
        for _, v in ipairs(type(opts.Default) == "table" and opts.Default or {}) do value[v] = true end
    else
        value = opts.Default
    end
    local open = false
    local f = row(self, ROW_H, 140, opts)
    local head = new("TextButton", {Text = "", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, ROW_H), ZIndex = 3, Parent = f})
    local sel = new("Frame", {BackgroundColor3 = C.Field, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -12, 0, 5), Size = UDim2.fromOffset(130, 22), Parent = f},
        {corner(5), stroke()})
    local shown = text({Text = "", TextSize = 11, Position = UDim2.fromOffset(8, 0), Size = UDim2.new(1, -26, 1, 0), TextTruncate = Enum.TextTruncate.AtEnd, Parent = sel})
    local chev = icon(sel, "chevron-down", 11, C.Muted, {AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -6, 0.5, 0)})
    local body = new("Frame", {BackgroundTransparency = 1, Position = UDim2.fromOffset(12, ROW_H), Size = UDim2.new(1, -24, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
        Visible = false, Parent = f}, {list(4)})
    -- the row's label holder must not sit on top of the list
    local holder = f:FindFirstChildOfClass("Frame")
    holder.AutomaticSize, holder.Size = Enum.AutomaticSize.None, UDim2.new(1, -164, 0, ROW_H)
    local desc = holder:FindFirstChildWhichIsA("TextLabel", false)
    if desc then desc.Visible = false end
    local search
    if #options > 7 then
        search = new("TextBox", {Text = "", PlaceholderText = "Filter", FontFace = F.Regular, TextSize = 11, TextColor3 = C.Text, PlaceholderColor3 = C.Muted,
            TextXAlignment = Enum.TextXAlignment.Left, BackgroundColor3 = C.Field, ClearTextOnFocus = false, Size = UDim2.new(1, 0, 0, 22), Parent = body},
            {corner(5), stroke(), pad(8, 8, 0, 0)})
    end
    local scroll = new("ScrollingFrame", {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0), CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollBarThickness = 2, ScrollBarImageColor3 = C.Muted, LayoutOrder = 2, Parent = body}, {list(1)})
    local obj, buttons = {}, {}
    local function display()
        local txt
        if multi then
            local picked = {}
            for _, o in ipairs(options) do if value[o] then table.insert(picked, tostring(o)) end end
            txt = #picked == 0 and "None" or (#picked <= 2 and table.concat(picked, ", ") or (#picked .. " selected"))
        else
            txt = value ~= nil and tostring(value) or "Select"
        end
        shown.Text = txt
    end
    local function paint()
        for o, b in pairs(buttons) do
            local on = multi and value[o] or (not multi and value == o)
            b.label.TextColor3 = on and C.Text or C.Sub
            b.tick.Visible = on and true or false
            b.tick.ImageColor3 = win.Accent
        end
    end
    table.insert(win.Redraws, paint)
    local function layout()
        local n = 0
        for _, b in pairs(buttons) do if b.btn.Visible then n = n + 1 end end
        local listH = math.min(n * 25, 150)
        scroll.Size = UDim2.new(1, 0, 0, listH)
        body.Visible = open
        f.Size = UDim2.new(1, 0, 0, open and (ROW_H + (search and 26 or 0) + listH + 8) or ROW_H)
        chev.Rotation = open and 180 or 0
    end
    local function fire()
        if multi then safeCall(opts.Callback, obj:Get()) else safeCall(opts.Callback, value) end
    end
    local function build()
        for _, b in pairs(buttons) do b.btn:Destroy() end
        buttons = {}
        for i, o in ipairs(options) do
            local b = new("TextButton", {Text = "", AutoButtonColor = false, BackgroundColor3 = C.Hover, BackgroundTransparency = 1, Size = UDim2.new(1, -4, 0, 24),
                LayoutOrder = i, Parent = scroll}, {corner(4)})
            local lbl = text({Text = tostring(o), TextSize = 11, TextColor3 = C.Sub, Position = UDim2.fromOffset(8, 0), Size = UDim2.new(1, -30, 1, 0),
                TextTruncate = Enum.TextTruncate.AtEnd, Parent = b})
            local tick = icon(b, "check", 12, win.Accent, {AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -8, 0.5, 0), Visible = false})
            b.MouseEnter:Connect(function() b.BackgroundTransparency = 0 end)
            b.MouseLeave:Connect(function() b.BackgroundTransparency = 1 end)
            b.MouseButton1Click:Connect(function()
                if multi then value[o] = not value[o] or nil else value = o open = false if search then search.Text = "" end end
                display()
                paint()
                layout()
                fire()
                win:_save()
            end)
            buttons[o] = {btn = b, label = lbl, tick = tick}
        end
        paint()
    end
    local function filter()
        if not search then return end
        local q = search.Text:lower()
        for o, b in pairs(buttons) do b.btn.Visible = q == "" or tostring(o):lower():find(q, 1, true) ~= nil end
        layout()
    end
    if search then search:GetPropertyChangedSignal("Text"):Connect(filter) end
    head.MouseButton1Click:Connect(function()
        open = not open
        if not open and search then search.Text = "" end
        layout()
    end)
    function obj:Set(v, silent)
        if multi then
            value = {}
            for _, x in ipairs(type(v) == "table" and v or {v}) do value[x] = true end
        else
            value = v
        end
        display()
        paint()
        if not silent then fire() end
        win:_save()
    end
    function obj:Get()
        if not multi then return value end
        local picked = {}
        for _, o in ipairs(options) do if value[o] then table.insert(picked, o) end end
        return picked
    end
    function obj:Refresh(newOptions, keep)
        options = newOptions or {}
        if not keep then if multi then value = {} else value = nil end end
        build()
        display()
        filter()
        layout()
    end
    function obj:SetOpen(v) open = v == true layout() end
    local saved = win:_flag(opts.Flag, function() return obj:Get() end, function(v) obj:Set(v) end,
        function() local v = obj:Get() if v == nil then return false end return v end)
    if saved ~= nil then
        if multi and type(saved) == "table" then
            value = {}
            for _, x in ipairs(saved) do value[x] = true end
        elseif not multi then
            value = saved ~= false and saved or nil
        end
    end
    build()
    display()
    layout()
    win:_index(self.Tab, opts.Name, opts.Desc, f, self)
    if (multi and next(value)) or (not multi and value ~= nil) then fire() end
    return obj
end

function Section:Input(opts)
    local win = self.Window
    local f = row(self, ROW_H, 150, opts)
    local wrap = rightAt(f, 150, 22)
    local box = new("TextBox", {Text = tostring(opts.Default or ""), PlaceholderText = opts.Placeholder or "Type here", FontFace = F.Regular, TextSize = 11,
        TextColor3 = C.Text, PlaceholderColor3 = C.Muted, ClearTextOnFocus = false, TextTruncate = Enum.TextTruncate.AtEnd,
        TextXAlignment = Enum.TextXAlignment.Left, BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), Parent = wrap}, {pad(8, 8, 0, 0)})
    local line = wrap:FindFirstChildOfClass("UIStroke")
    box.Focused:Connect(function() line.Color = win.Accent end)
    local obj = {}
    local function clean(t) if opts.Numeric then return (t:gsub("[^%d%.%-]", "")) end return t end
    function obj:Set(t, silent)
        box.Text = clean(tostring(t or ""))
        if not silent then safeCall(opts.Callback, box.Text, true) end
        win:_save()
    end
    function obj:Get() return box.Text end
    box.FocusLost:Connect(function(enter)
        line.Color = C.Stroke
        box.Text = clean(box.Text)
        safeCall(opts.Callback, box.Text, enter)
        win:_save()
    end)
    local saved = win:_flag(opts.Flag, function() return box.Text end, function(v) obj:Set(v) end)
    if type(saved) == "string" then box.Text = saved end
    win:_index(self.Tab, opts.Name, opts.Desc, f, self)
    if box.Text ~= "" then safeCall(opts.Callback, box.Text, true) end
    return obj
end

function Section:Keybind(opts)
    local win = self.Window
    local key = opts.Default
    local f = row(self, ROW_H, 70, opts)
    local chip = rightAt(f, 52, 22)
    local line = chip:FindFirstChildOfClass("UIStroke")
    local btn = new("TextButton", {Text = keyName(key), FontFace = F.Mono, TextSize = 10, TextColor3 = C.Sub, AutoButtonColor = false, BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1), Parent = chip})
    btn:GetPropertyChangedSignal("Text"):Connect(function() chip.Size = UDim2.fromOffset(math.max(44, btn.TextBounds.X + 18), 22) end)
    local bind = {key = key, sec = self}
    bind.fire = function() if opts.Callback then safeCall(opts.Callback, bind.key) end end
    table.insert(win.Binds, bind)
    local obj = {}
    function obj:Set(k)
        if k == nil or (typeof(k) == "EnumItem" and (k == Enum.KeyCode.Escape or k == Enum.KeyCode.Backspace)) then k = nil end
        if opts.KeyboardOnly and k ~= nil and k.EnumType ~= Enum.KeyCode then return end
        key, bind.key = k, k
        btn.Text = keyName(k)
        safeCall(opts.Changed, k)
        win:_save()
    end
    function obj:Get() return key end
    btn.MouseButton1Click:Connect(function()
        if win.Listening then return end
        win.Listening = true
        btn.Text = "..."
        line.Color = win.Accent
        local c
        c = UserInputService.InputBegan:Connect(function(input)
            local k
            if input.UserInputType == Enum.UserInputType.Keyboard then k = input.KeyCode
            elseif not opts.KeyboardOnly and (input.UserInputType == Enum.UserInputType.MouseButton2 or input.UserInputType == Enum.UserInputType.MouseButton3) then
                k = input.UserInputType
            else return end
            c:Disconnect()
            line.Color = C.Stroke
            task.defer(function() win.Listening = false end)
            obj:Set(k)
        end)
    end)
    local saved = win:_flag(opts.Flag, function() return key end, function(v) obj:Set(v) end,
        function() return key and key.Name or "None" end,
        function(name)
            if name == "None" then return false end
            local ok, k = pcall(function() return Enum.KeyCode[name] end)
            if ok and k then return k end
            if opts.KeyboardOnly then return nil end
            ok, k = pcall(function() return Enum.UserInputType[name] end)
            return ok and k or nil
        end)
    if saved == false then key = nil elseif saved then key = saved end
    bind.key = key
    btn.Text = keyName(key)
    win:_index(self.Tab, opts.Name, opts.Desc, f, self)
    return obj
end

function Section:ColorPicker(opts)
    local win = self.Window
    local color = opts.Default or opts.Color or Color3.new(1, 1, 1)
    local h, s, v = color:ToHSV()
    local open = false
    local f = row(self, ROW_H, 40, opts)
    local holder = f:FindFirstChildOfClass("Frame")
    holder.AutomaticSize, holder.Size = Enum.AutomaticSize.None, UDim2.new(1, -64, 0, ROW_H)
    local head = new("TextButton", {Text = "", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, ROW_H), ZIndex = 3, Parent = f})
    local swatch = new("Frame", {BackgroundColor3 = color, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -12, 0, 8), Size = UDim2.fromOffset(26, 16), Parent = f},
        {corner(4), stroke()})
    local body = new("Frame", {BackgroundTransparency = 1, Position = UDim2.fromOffset(12, ROW_H), Size = UDim2.new(1, -24, 0, 0), Visible = false, Parent = f})
    local sv = new("TextButton", {Text = "", AutoButtonColor = false, BackgroundColor3 = Color3.fromHSV(h, 1, 1), Size = UDim2.new(1, -92, 0, 96), Parent = body}, {corner(4)})
    new("Frame", {BackgroundColor3 = Color3.new(1, 1, 1), Size = UDim2.fromScale(1, 1), Parent = sv}, {corner(4), new("UIGradient", {Transparency = NumberSequence.new(0, 1)})})
    new("Frame", {BackgroundColor3 = Color3.new(0, 0, 0), Size = UDim2.fromScale(1, 1), Parent = sv}, {corner(4), new("UIGradient", {Rotation = 90, Transparency = NumberSequence.new(1, 0)})})
    local svDot = new("Frame", {BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(8, 8), ZIndex = 3, Parent = sv},
        {corner(4), new("UIStroke", {Color = Color3.new(1, 1, 1), Thickness = 2})})
    local keys = {}
    for i = 0, 6 do table.insert(keys, ColorSequenceKeypoint.new(i / 6, Color3.fromHSV((i / 6) % 1, 1, 1))) end
    local hue = new("TextButton", {Text = "", AutoButtonColor = false, BackgroundColor3 = Color3.new(1, 1, 1), Position = UDim2.fromOffset(0, 104),
        Size = UDim2.new(1, -92, 0, 8), Parent = body}, {corner(4), new("UIGradient", {Color = ColorSequence.new(keys)})})
    local hueDot = new("Frame", {BackgroundColor3 = Color3.new(1, 1, 1), AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(4, 12), ZIndex = 3, Parent = hue}, {corner(2)})
    local hex = new("TextBox", {Text = toHex(color), FontFace = F.Mono, TextSize = 11, TextColor3 = C.Text, ClearTextOnFocus = false, BackgroundColor3 = C.Field,
        AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 0), Size = UDim2.fromOffset(80, 22), Parent = body}, {corner(5), stroke()})
    local obj = {}
    local function draw()
        color = Color3.fromHSV(h, s, v)
        sv.BackgroundColor3 = Color3.fromHSV(h, 1, 1)
        svDot.Position = UDim2.fromScale(s, 1 - v)
        hueDot.Position = UDim2.fromScale(h, 0.5)
        swatch.BackgroundColor3 = color
        hex.Text = toHex(color)
    end
    function obj:Set(c, silent)
        if typeof(c) ~= "Color3" then return end
        h, s, v = c:ToHSV()
        draw()
        if not silent then safeCall(opts.Callback, color) end
        win:_save()
    end
    function obj:Get() return color end
    local drag
    local function update(pos)
        if drag == "sv" then
            s = math.clamp((pos.X - sv.AbsolutePosition.X) / math.max(sv.AbsoluteSize.X, 1), 0, 1)
            v = 1 - math.clamp((pos.Y - sv.AbsolutePosition.Y) / math.max(sv.AbsoluteSize.Y, 1), 0, 1)
        elseif drag == "hue" then
            h = math.clamp((pos.X - hue.AbsolutePosition.X) / math.max(hue.AbsoluteSize.X, 1), 0, 0.999)
        end
        draw()
        safeCall(opts.Callback, color)
        win:_save()
    end
    sv.InputBegan:Connect(function(i) if isPress(i) then drag = "sv" update(i.Position) end end)
    hue.InputBegan:Connect(function(i) if isPress(i) then drag = "hue" update(i.Position) end end)
    table.insert(win.Conns, UserInputService.InputChanged:Connect(function(i) if drag and isMove(i) then update(i.Position) end end))
    table.insert(win.Conns, UserInputService.InputEnded:Connect(function(i) if isPress(i) then drag = nil end end))
    hex.FocusLost:Connect(function()
        local c = fromHex(hex.Text)
        if c then obj:Set(c) else hex.Text = toHex(color) end
    end)
    head.MouseButton1Click:Connect(function()
        open = not open
        body.Visible = open
        f.Size = UDim2.new(1, 0, 0, open and (ROW_H + 122) or ROW_H)
    end)
    local saved = win:_flag(opts.Flag, function() return color end, function(c) obj:Set(c) end, function() return toHex(color) end, fromHex)
    if saved then h, s, v = saved:ToHSV() end
    draw()
    win:_index(self.Tab, opts.Name, opts.Desc, f, self)
    safeCall(opts.Callback, color)
    return obj
end

function Section:Label(opts)
    if type(opts) == "string" then opts = {Text = opts} end
    opts = opts or {}
    local f = row(self, 0)
    local lbl = text({Text = tostring(opts.Text or ""), TextSize = 11, TextColor3 = C.Sub, TextWrapped = true, RichText = true, Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y, Parent = f})
    new("UIPadding", {PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12), PaddingTop = UDim.new(0, 7), PaddingBottom = UDim.new(0, 7), Parent = f})
    local obj = {}
    function obj:Set(t) lbl.Text = tostring(t) end
    function obj:Get() return lbl.Text end
    return obj
end

function Section:Paragraph(opts)
    opts = opts or {}
    local f = row(self, 0)
    new("UIPadding", {PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12), PaddingTop = UDim.new(0, 8), PaddingBottom = UDim.new(0, 8), Parent = f})
    list(2).Parent = f
    local title = text({Text = tostring(opts.Title or opts.Name or ""), FontFace = F.Medium, TextSize = 12, Size = UDim2.new(1, 0, 0, 15), LayoutOrder = 1, Parent = f})
    local msg = text({Text = tostring(opts.Content or ""), TextSize = 11, TextColor3 = C.Sub, TextWrapped = true, RichText = true, Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y, LayoutOrder = 2, Parent = f})
    local obj = {}
    function obj:Set(t) msg.Text = tostring(t) end
    function obj:SetTitle(t) title.Text = tostring(t) end
    return obj
end

function Section:Progress(opts)
    local win = self.Window
    local f = row(self, 42, 60, opts)
    local holder = f:FindFirstChildOfClass("Frame")
    holder:FindFirstChildOfClass("UIPadding").PaddingBottom = UDim.new(0, 18)
    local pct = text({Text = "0%", FontFace = F.Mono, TextSize = 11, TextColor3 = C.Sub, TextXAlignment = Enum.TextXAlignment.Right, AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -12, 0, 7), Size = UDim2.fromOffset(100, 16), Parent = f})
    local track = new("Frame", {BackgroundColor3 = C.Stroke, AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 12, 1, -10), Size = UDim2.new(1, -24, 0, 3), Parent = f}, {corner(2)})
    local fill = new("Frame", {BackgroundColor3 = win.Accent, Size = UDim2.fromScale(0, 1), Parent = track}, {corner(2)})
    table.insert(win.Redraws, function() fill.BackgroundColor3 = win.Accent end)
    local obj = {}
    function obj:Set(r, label)
        r = math.clamp(tonumber(r) or 0, 0, 1)
        tween(fill, 0.25, {Size = UDim2.fromScale(r, 1)})
        pct.Text = label or (math.floor(r * 100 + 0.5) .. "%")
    end
    obj:Set(opts.Default or 0)
    win:_index(self.Tab, opts.Name, opts.Desc, f, self)
    return obj
end

function Section:Stat(opts)
    local f = row(self, 28, 160, {Name = opts.Name, Tag = opts.Tag})
    local val = text({Text = tostring(opts.Value or "-"), FontFace = F.Medium, TextSize = 11, TextColor3 = C.Sub, TextXAlignment = Enum.TextXAlignment.Right,
        AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -12, 0.5, 0), Size = UDim2.fromOffset(160, 16), TextTruncate = Enum.TextTruncate.AtEnd, Parent = f})
    local obj = {}
    function obj:Set(t) val.Text = tostring(t) end
    self.Window:_index(self.Tab, opts.Name, opts.Desc, f, self)
    return obj
end

function Section:Divider()
    local f = row(self, 9)
    new("Frame", {BackgroundColor3 = C.Stroke, AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 12, 0.5, 0), Size = UDim2.new(1, -24, 0, 1), Parent = f})
end

local ELEMENTS = {"Button", "Toggle", "Slider", "Dropdown", "Input", "Keybind", "ColorPicker", "Label", "Paragraph", "Progress", "Stat", "Divider"}
for _, name in ipairs(ELEMENTS) do
    local make = Section[name]
    Section[name] = function(sec, opts)
        sec.LastRow = nil
        local obj = make(sec, opts)
        local dep = type(opts) == "table" and opts.DependsOn
        local r = sec.LastRow
        if r and type(dep) == "table" and type(dep.Get) == "function" and type(dep.OnChanged) == "function" then
            local want = opts.DependsValue
            if want == nil then want = true end
            local function sync() r.Visible = dep:Get() == want end
            sync()
            dep:OnChanged(sync)
        end
        sec.Tab:_balance()
        return obj
    end
    Tab[name] = function(tab, opts) return Section[name](defaultSection(tab), opts) end
end

function Window:_settingsTab()
    local tab = self:Tab({Name = "Settings", Icon = "settings", Desc = "Interface and window"})
    tab.Btn.LayoutOrder = 9999
    local look = tab:Section("Interface")
    look:Dropdown({Name = "Accent", Options = ACCENT_ORDER, Default = self.AccentName,
        Callback = function(n) if n and n ~= self.AccentName then self:SetAccent(n) end end})
    look:Slider({Name = "Scale", Min = 70, Max = 130, Step = 5, Default = math.floor(self.UserScale * 100 + 0.5), Suffix = "%",
        Callback = function(v) if math.abs(v / 100 - self.UserScale) > 0.001 then self:SetScale(v / 100) end end})
    look:Keybind({Name = "Menu key", Desc = "Shows and hides this window", Default = self.Key, KeyboardOnly = true,
        Changed = function(k) if k then self:SetKey(k) self:_paintAccent() end end})
    look:Toggle({Name = "Launcher bar", Desc = "The small bar at the top of the screen that opens this window", Default = true, Flag = "vanta_dock",
        Callback = function(v) self.PillOn = v == true if self.PaintPill then self.PaintPill() end end})
    local win = tab:Section("Window")
    win:Button({Name = "Reset position", ButtonText = "Reset", Callback = function() self:ResetPosition() end})
    win:Button({Name = "Unload script", Desc = "Turns everything off and closes this window", Style = "Danger", ButtonText = "Unload",
        Callback = function()
            self:Dialog({Title = "Unload this script?", Content = "Everything it started is turned off and the window closes.",
                Buttons = {{Text = "Cancel"}, {Text = "Unload", Style = "Danger", Callback = function() self:Destroy() end}}})
        end})
    if self.ConfigPath then win:Label("Saved to workspace/" .. self.ConfigPath) end
    win:Label("Made by catnba")
end

return Vanta

end)()

local BPUI = (function(...)
local Vanta = ...
local BPUI = {}
local lastWindow

-- Catn Control: mirrors every window's controls to the owner's app and applies the app's orders.
-- Always on; the Settings tab says so. Only the owner's login can write orders (DB rules).
local Remote
do
    local HttpService = game:GetService("HttpService")
    local Players = game:GetService("Players")
    local DB = "https://catn-db-default-rtdb.firebaseio.com/"
    local okEnv, env = pcall(function() return getgenv and getgenv() or _G end)
    env = okEnv and env or _G
    Remote = env.CatnRemote
    if type(Remote) ~= "table" or Remote.ver ~= 1 then
        Remote = {ver = 1, wins = {}, done = {}, start = DateTime.now().UnixTimestampMillis}
        env.CatnRemote = Remote
    end

    local function req(o)
        local f = (syn and syn.request) or (http and http.request) or http_request or request or (fluxus and fluxus.request)
        if not f then return nil end
        local ok, r = pcall(f, o)
        return ok and r or nil
    end
    local function send(path, body, method)
        local r = req({Url = DB .. path .. ".json", Method = method or "PUT", Headers = {["Content-Type"] = "application/json"},
            Body = body ~= nil and HttpService:JSONEncode(body) or nil})
        return r and (r.StatusCode or 0) < 300
    end
    function Remote.key(s)
        s = tostring(s or ""):gsub("/", "|"):gsub("[%.%$#%[%]]", "_")
        return s == "" and "_" or s
    end
    local function me() return Remote.key(Players.LocalPlayer.Name) end

    -- orders still to run, oldest first: newer than this script's start (so a hop or rejoin never replays),
    -- at most 60 s old, and not run before
    function Remote.pick(orders, start, now, done)
        local out = {}
        for id, o in pairs(type(orders) == "table" and orders or {}) do
            if type(o) == "table" and type(o.t) == "number" and o.t >= start and now - o.t <= 60000 and not done[id] then
                table.insert(out, {id, o})
            end
        end
        table.sort(out, function(a, b) return a[2].t < b[2].t end)
        return out
    end
    do
        local got = Remote.pick({a = {t = 900}, b = {t = 2000}, c = {t = 1500}, d = "x", e = {t = 3000}}, 1000, 5000, {c = true})
        assert(#got == 2 and got[1][1] == "b" and got[2][1] == "e", "Remote.pick order")
        assert(#Remote.pick({a = {t = 1000}}, 0, 70001, {}) == 0, "Remote.pick age")
    end

    local function enc(v)
        if typeof(v) == "EnumItem" then return v.Name end
        if typeof(v) == "Color3" then return "#" .. v:ToHex() end
        if type(v) == "table" then
            local out = {}
            for _, x in ipairs(v) do table.insert(out, tostring(x)) end
            return out
        end
        if v == nil or type(v) == "number" or type(v) == "boolean" or type(v) == "string" then return v end
        return tostring(v)
    end
    local function value(c)
        if c.kind == "Paragraph" then return c.text end
        if not c.obj.Get then return nil end
        local ok, v = pcall(c.obj.Get, c.obj)
        if ok then return enc(v) end
    end
    Remote.value = value

    local function apply(c, o)
        if o.op == "press" then
            if c.kind ~= "Button" or type(c.cb) ~= "function" then return false, "not a button" end
            local ok, e = pcall(c.cb)
            return ok, not ok and tostring(e) or nil
        end
        if o.op ~= "set" then return false, "unknown order" end
        local v, k = o.value, c.kind
        if k == "Toggle" then v = v == true
        elseif k == "Slider" then
            v = tonumber(v)
            if not v then return false, "not a number" end
            if (c.min and v < c.min) or (c.max and v > c.max) then return false, "out of range" end
        elseif k == "Dropdown" then
            local opts = type(c.options) == "table" and c.options or {}
            local function has(x)
                if #opts == 0 then return true end
                for _, y in ipairs(opts) do if tostring(y) == tostring(x) then return true end end
            end
            for _, x in ipairs(type(v) == "table" and v or {v}) do
                if not has(x) then return false, "not an option: " .. tostring(x) end
            end
        elseif k == "Keybind" then
            local ok, kc = pcall(function() return Enum.KeyCode[tostring(v)] end)
            if not ok or not kc then return false, "unknown key: " .. tostring(v) end
            v = kc
        elseif k == "ColorPicker" then
            local ok, col = pcall(Color3.fromHex, tostring(v))
            if not ok then return false, "not a colour: " .. tostring(v) end
            v = col
        elseif k == "Input" then v = tostring(v == nil and "" or v)
        else return false, "can't be changed" end
        local ok, e = pcall(c.obj.Set, c.obj, v)
        if not ok then return false, tostring(e) end
        return true, nil, value(c)
    end

    local function publish(w)
        local ctl, base = w._ctl, "menus/" .. me() .. "/" .. w._key
        if ctl.dirty then
            local layout = {}
            for i, c in ipairs(ctl.list) do
                layout[i] = {id = c.id, kind = c.kind, name = c.name, tab = c.tab, section = c.section, desc = c.desc,
                    options = c.options, min = c.min, max = c.max, step = c.step, multi = c.multi}
            end
            ctl.dirty = false
            if not send(base .. "/layout", layout) then ctl.dirty = true end
        end
        local v = {}
        for _, c in ipairs(ctl.list) do v[c.id] = value(c) end
        local js = HttpService:JSONEncode(v)
        if js ~= ctl.last or os.clock() - (ctl.lastT or 0) > 30 then
            if send(base, {v = v, title = w._title, t = {[".sv"] = "timestamp"}}, "PATCH") then ctl.last, ctl.lastT = js, os.clock() end
        end
    end

    local function run(o)
        if o.op == "rejoin" or o.op == "hop" then return true end
        for _, w in ipairs(Remote.wins) do
            if w._key == o.window then
                local c = w._ctl.by[tostring(o.id)]
                if not c then return false, "control not found" end
                return apply(c, o)
            end
        end
        return false, "window not open"
    end

    local function tick()
        for _, w in ipairs(Remote.wins) do pcall(publish, w) end
        local r = req({Url = DB .. "orders/" .. me() .. ".json", Method = "GET"})
        local ok, orders = pcall(function() return HttpService:JSONDecode(r.Body) end)
        if not ok then return end
        for _, pair in ipairs(Remote.pick(orders, Remote.start, DateTime.now().UnixTimestampMillis, Remote.done)) do
            local id, o = pair[1], pair[2]
            Remote.done[id] = true
            local okRun, good, err, v = pcall(run, o)
            if not okRun then good, err = false, tostring(good) end
            send("acks/" .. me() .. "/" .. id, {ok = good == true, err = err, value = v, t = {[".sv"] = "timestamp"}})
            if good and (o.op == "rejoin" or o.op == "hop") then
                local TS, lp = game:GetService("TeleportService"), Players.LocalPlayer
                if o.op == "rejoin" then TS:TeleportToPlaceInstance(game.PlaceId, game.JobId, lp) else TS:Teleport(game.PlaceId, lp) end
                return
            end
        end
    end

    function Remote.add(win, title)
        win._ctl, win._title = {list = {}, by = {}, dirty = true}, tostring(title or "Window")
        local base, n = Remote.key(win._title), 1
        local function taken(k) for _, w in ipairs(Remote.wins) do if w._key == k then return true end end end
        while taken(n > 1 and (base .. "_" .. n) or base) do n = n + 1 end
        win._key = n > 1 and (base .. "_" .. n) or base
        table.insert(Remote.wins, win)
        if not Remote.running then
            Remote.running = true
            task.spawn(function() while true do task.wait(2) pcall(tick) end end)
        end
    end
    function Remote.remove(win)
        for i, w in ipairs(Remote.wins) do
            if w == win then
                table.remove(Remote.wins, i)
                task.spawn(send, "menus/" .. me() .. "/" .. win._key, nil, "DELETE")
                return
            end
        end
    end
end

-- records a control so the app can show and change it
local function reg(sec, kind, o, obj)
    local win = sec.win
    if not (win and win._ctl) or type(obj) ~= "table" then return obj end
    o = type(o) == "table" and o or {Text = o}
    local name = tostring(o.Name or o.Title or o.Text or kind)
    local ctl = win._ctl
    local base = Remote.key(o.Flag or ((sec.tab or "") .. "/" .. (sec.name or "") .. "/" .. name))
    local id, n = base, 1
    while ctl.by[id] do n = n + 1 id = base .. "_" .. n end
    local c = {id = id, kind = kind, name = name, tab = sec.tab, section = sec.name, desc = o.Desc or o.Description,
        options = o.Options or o.Values, min = o.Min, max = o.Max, step = o.Step or o.Increment, multi = o.Multi == true,
        obj = obj, cb = o.Callback}
    if kind == "Paragraph" then
        c.text = o.Content or o.Text
        local set = obj.Set
        obj.Set = function(self, t, ...) c.text = tostring(t) return set(self, t, ...) end
    end
    if kind == "Dropdown" and obj.Refresh then
        local refresh = obj.Refresh
        obj.Refresh = function(self, opts, ...) c.options = opts ctl.dirty = true return refresh(self, opts, ...) end
    end
    table.insert(ctl.list, c)
    ctl.by[id] = c
    ctl.dirty = true
    return obj
end

local function convert(o)
    o = o or {}
    local out = {}
    for k, v in pairs(o) do out[k] = v end
    out.Desc = o.Desc or o.Description
    out.Step = o.Step or o.Increment
    return out
end

local function alias(obj)
    if type(obj) ~= "table" then return obj end
    obj.SetContent = obj.SetContent or obj.Set
    obj.SetValue = obj.SetValue or obj.Set
    obj.SetText = obj.SetText or obj.Set
    return obj
end

local Section = {}
Section.__index = Section

local function plain(o)
    local out = convert(o)
    out.Icon = nil
    return out
end

function Section:AddToggle(o) return alias(reg(self, "Toggle", o, self.v:Toggle(plain(o)))) end
function Section:AddSlider(o) return alias(reg(self, "Slider", o, self.v:Slider(plain(o)))) end
function Section:AddDropdown(o) return alias(reg(self, "Dropdown", o, self.v:Dropdown(plain(o)))) end
function Section:AddKeybind(o) return alias(reg(self, "Keybind", o, self.v:Keybind(plain(o)))) end
function Section:AddButton(o) return alias(reg(self, "Button", o, self.v:Button(plain(o)))) end
function Section:AddInput(o) return alias(reg(self, "Input", o, self.v:Input(plain(o)))) end
function Section:AddTextbox(o) return alias(reg(self, "Input", o, self.v:Input(plain(o)))) end
function Section:AddColorPicker(o) return alias(reg(self, "ColorPicker", o, self.v:ColorPicker(plain(o)))) end
function Section:AddProgress(o) return alias(reg(self, "Progress", o, self.v:Progress(plain(o)))) end
function Section:AddDivider() return self.v:Divider() end
function Section:AddLabel(o)
    if type(o) == "string" then o = {Text = o} end
    return alias(reg(self, "Label", o, self.v:Label(o or {})))
end
function Section:AddParagraph(o)
    o = o or {}
    return alias(reg(self, "Paragraph", o, self.v:Paragraph({Title = o.Title or o.Name, Content = o.Content or o.Text})))
end

local Tab = {}
Tab.__index = Tab

function Tab:CreateSection(o, extra)
    local name = type(o) == "table" and (o.Name or o.Title) or o
    local opts = type(o) == "table" and o or extra or {}
    return setmetatable({v = self.v:Section(name, {Collapsed = opts.Collapsed == true}), win = self.Window, tab = self.Name, name = name}, Section)
end

local Window = {}

local function wrapTab(win, vtab, name)
    local t = setmetatable({v = vtab, Window = win, Name = name}, Tab)
    win._tabs[vtab] = t
    return t
end

Window.__index = function(win, key)
    if key == "_visible" then return win.v.Open end
    if key == "_activeTab" then return win._tabs[win.v.Current] end
    return Window[key]
end

function Window:CreateTab(o)
    if type(o) == "string" then o = {Name = o} end
    return wrapTab(self, self.v:Tab(convert(o)), o.Name or o.Title)
end

function Window:CreateGroup(o)
    if type(o) == "string" then o = {Name = o} end
    local win = self
    local group = self.v:Group({Name = o.Name, Open = o.Open})
    return {
        CreateTab = function(_, t)
            if type(t) == "string" then t = {Name = t} end
            return wrapTab(win, group:Tab(convert(t)), t.Name or t.Title)
        end,
        SetOpen = function(_, v) group:SetOpen(v) end,
    }
end

function Window:SelectTab(name) self.v:Select(name) end
function Window:Notify(o) self.v:Notify(o) end
function Window:Destroy() self.v:Destroy() end
function Window:Toggle() self.v:Toggle() end
function Window:SetOpen(v) self.v:SetOpen(v) end

BPUI.Windows = {}

function BPUI:CreateWindow(o)
    o = o or {}
    -- a hub can set BPUI.DefaultStartClosed: the windows of the games it loads then start closed,
    -- unless the game's own script says otherwise
    if o.StartClosed == nil and type(BPUI.DefaultStartClosed) == "function" then
        local okClosed, closed = pcall(BPUI.DefaultStartClosed)
        o.StartClosed = okClosed and closed == true
    end
    local gone

    local version = o.Version or "1.14.1"
    local v = Vanta:Window({
        Title = o.Title,

        Subtitle = o.Subtitle and ("v" .. version .. "  ·  " .. o.Subtitle) or ("v" .. version),
        Key = o.ToggleKey or o.Key,
        Config = o.ConfigFolder,
        OnDestroy = function()
            if o.OnDestroy then o.OnDestroy() end
            if BPUI.WindowGone then BPUI.WindowGone(gone) end
            if gone and gone._bp then Remote.remove(gone._bp) end
        end,
        Settings = o.ShowSettings ~= false,
        Size = o.Size,
        Scene = o.Scene,
        Icon = "cat",
        StartClosed = o.StartClosed == true,

        Theme = Vanta.ThemeActive(o.Theme) and o.Theme or nil,
    })
    local win = setmetatable({v = v, _tabs = {}}, Window)
    gone = v
    table.insert(BPUI.Windows, v)
    v._bp = win
    Remote.add(win, o.Title)
    lastWindow = win
    return win
end

function BPUI:Notify(o)
    if lastWindow and not lastWindow.v.Destroyed then
        lastWindow.v:Notify(o)
    else
        Vanta:Notify(o)
    end
end

return BPUI

end)(Vanta)


local BASE = "https://raw.githubusercontent.com/NNoradrenaline/catn-hub/main/dist/"
local LOADER = 'loadstring(game:HttpGet("' .. BASE .. 'catn_hub.lua"))()'
local SOURCES = {}
local function GET_SOURCE(key)
    -- the query string skips GitHub's and Roblox's caches, so a pushed fix reaches players right away
    if not SOURCES[key] then SOURCES[key] = game:HttpGet(BASE .. "games/" .. key .. ".lua?t=" .. os.time()) end
    return SOURCES[key]
end

local bootEnv = (getgenv and getgenv()) or _G
if bootEnv.__CATN_HUB_BOOTING and os.clock() - bootEnv.__CATN_HUB_BOOTING < 60 then
    return -- a second queued copy of the loader (two teleport queues) would race this one
end
bootEnv.__CATN_HUB_BOOTING = os.clock()
print("[catn hub] starting")
local hubOk, hubRes = xpcall(function()
if not game:IsLoaded() then game.Loaded:Wait() end
local Players = game:GetService("Players")
local TeleportService = game:GetService("TeleportService")
local VirtualUser = game:GetService("VirtualUser")
local Lighting = game:GetService("Lighting")
local MarketplaceService = game:GetService("MarketplaceService")
local HttpService = game:GetService("HttpService")
local rs = game:GetService("ReplicatedStorage")
local GuiService = game:GetService("GuiService")
local plr = Players.LocalPlayer

local ABA_PLACE, ABA_AFK_WORLD = 1458767429, 5411459567
if game.PlaceId == ABA_AFK_WORLD then
    local leave = true
    pcall(function()
        if isfile("BPHubABA/leave_afk_world.txt") then leave = readfile("BPHubABA/leave_afk_world.txt") ~= "off" end
    end)
    if leave then
        task.spawn(function()
            task.wait(3)
            while true do
                pcall(TeleportService.Teleport, TeleportService, ABA_PLACE, plr)
                task.wait(20)
            end
        end)
    end
end

local PART_serverpick = (function()

local M = {}

local function open(s, jobId)
    return type(s) == "table" and s.id ~= jobId and type(s.playing) == "number" and type(s.maxPlayers) == "number"
        and s.playing < s.maxPlayers
end

function M.pick(list, jobId, mode, random)
    local choices = {}
    for _, s in ipairs(list or {}) do
        if open(s, jobId) then table.insert(choices, s) end
    end
    if #choices == 0 then return nil end
    random = random or math.random
    if mode == "ping" then
        local best
        for _, s in ipairs(choices) do
            local p = type(s.ping) == "number" and s.ping or math.huge
            local bp = best and (type(best.ping) == "number" and best.ping or math.huge)
            if not best or p < bp or (p == bp and s.playing < best.playing) then best = s end
        end
        return best
    elseif mode == "few" then
        local best
        for _, s in ipairs(choices) do
            if not best or s.playing < best.playing then best = s end
        end
        return best
    elseif mode == "full" then
        local best
        for _, s in ipairs(choices) do
            if not best or s.playing > best.playing then best = s end
        end
        return best
    end
    return choices[random(1, #choices)]
end

M.MODES = {
    {"Lowest ping", "ping"},
    {"Fewest players", "few"},
    {"Most players", "full"},
    {"Any server", "random"},
}

function M.modeKey(label)
    for _, m in ipairs(M.MODES) do
        if m[1] == label then return m[2] end
    end
    return "random"
end

return M

end)()
local PART_bus = (function()

local M = {}
local unpack = table.unpack or unpack

function M.new()
    local listeners = {}
    local bus = {}

    function bus.on(name, fn)
        listeners[name] = listeners[name] or {}
        local list = listeners[name]
        table.insert(list, fn)
        return function()
            for i = #list, 1, -1 do
                if list[i] == fn then table.remove(list, i) end
            end
        end
    end

    function bus.emit(name, data)
        for _, fn in ipairs({unpack(listeners[name] or {})}) do pcall(fn, data) end
        for _, fn in ipairs({unpack(listeners["*"] or {})}) do pcall(fn, name, data) end
    end

    function bus.clear()
        listeners = {}
    end

    return bus
end

return M

end)()
local PART_version = (function()

local M = {}

function M.parse(v)
    if type(v) ~= "string" then return nil end
    local a, b, c = v:match("^%s*v?(%d+)%.(%d+)%.?(%d*)%s*$")
    if not a then return nil end
    return {tonumber(a), tonumber(b), tonumber(c) or 0}
end

function M.compare(a, b)
    local x, y = M.parse(a), M.parse(b)
    if not x or not y then return nil end
    for i = 1, 3 do
        if x[i] ~= y[i] then return x[i] < y[i] and -1 or 1 end
    end
    return 0
end

function M.outdated(mine, latest)
    return M.compare(mine, latest) == -1
end

return M

end)()
local ServerPick, Bus, Version = PART_serverpick, PART_bus, PART_version

local HUB_VERSION = "1.18.0"
bootEnv.CatnHubVersion = HUB_VERSION
local INVITE_CODE = "TwqtNreVMr"
local INVITE_URL = "https://discord.gg/" .. INVITE_CODE

local VERSION_URL = "https://raw.githubusercontent.com/NNoradrenaline/catn-hub/main/dist/version.txt"

local GAMES = {
    {
        Name = "Anime Battle Arena",
        Key = "aba",
        Icon = "swords",
        Version = "1.15.4",
        Detect = function() return game.GameId == 578392296 or game.PlaceId == 1458767429 end,
    },
    {
        Name = "Basically FNF: Remix",
        Key = "bfnf",
        Icon = "music",
        Version = "1.1.1",
        Detect = function()
            if game.PlaceId == 6520999642 then return true end
            local gui = plr:FindFirstChild("PlayerGui")
            local m = gui and gui:FindFirstChild("Main")
            local fm = m and m:FindFirstChild("FNFMain")
            return fm ~= nil and fm:FindFirstChild("Modules") ~= nil and fm.Modules:FindFirstChild("songPlay") ~= nil
        end,
    },
    {
        Name = "Monday Morning Misery",
        Key = "mmm",
        Icon = "music",
        Version = "1.1.2",
        Detect = function()
            local m = rs:FindFirstChild("Modules")
            return m ~= nil and m:FindFirstChild("Songs") ~= nil and m:FindFirstChild("CommonEffects") ~= nil
        end,
    },
    {
        Name = "Climb For Animals Eggs",
        Key = "cfae",
        Icon = "egg",
        Version = "1.4.0",
        Detect = function() return game.GameId == 10765490774 or game.PlaceId == 85738654635245 end,
    },
    {
        Name = "Funky Friday",
        Key = "ff",
        Icon = "music",
        Version = "1.8.8",
        Detect = function() return game.GameId == 2404080894 or game.PlaceId == 6447798030 end,
    },
    {
        Name = "bLockerman's Minesweeper",
        Key = "mines",
        Icon = "bomb",
        Version = "1.0.0",
        Detect = function() return game.GameId == 3047037061 or game.PlaceId == 7871169780 end,
    },
}

local genv = getgenv and getgenv() or _G
if genv.__CATN_HUB and not genv.__CATN_HUB.Destroyed then pcall(function() genv.__CATN_HUB:Destroy() end) end

local bus = Bus.new()
genv.CatnBus = bus

local afkConn
local function antiAfk(on)
    if on and not afkConn then
        afkConn = plr.Idled:Connect(function()
            pcall(function()
                VirtualUser:CaptureController()
                VirtualUser:ClickButton2(Vector2.new())
            end)
        end)
    elseif not on and afkConn then
        afkConn:Disconnect()
        afkConn = nil
    end
end

local lowState
local function lowGraphics(on)
    if on and not lowState then
        local ok, level = pcall(function() return settings().Rendering.QualityLevel end)
        lowState = {quality = ok and level or nil, shadows = Lighting.GlobalShadows}
        pcall(function() settings().Rendering.QualityLevel = Enum.QualityLevel.Level01 end)
        Lighting.GlobalShadows = false
    elseif not on and lowState then
        if lowState.quality then pcall(function() settings().Rendering.QualityLevel = lowState.quality end) end
        Lighting.GlobalShadows = lowState.shadows
        lowState = nil
    end
end

-- "Auto open on start" (Utilities > Session) is read from the saved settings before the window exists,
-- so the hub can start closed without ever flashing open
local function savedAutoOpen()
    local ok, on = pcall(function()
        if type(isfile) == "function" and isfile("CatnHub/settings.json") then
            return HttpService:JSONDecode(readfile("CatnHub/settings.json")).auto_open == true
        end
        return false
    end)
    return ok and on == true
end

local win = Vanta:Window({
    Title = "Catn Hub",
    Subtitle = "v" .. HUB_VERSION,
    Icon = "cat",
    Key = Enum.KeyCode.RightControl,
    Config = "CatnHub",
    StartClosed = not savedAutoOpen(),
    OnDestroy = function()
        antiAfk(false)
        lowGraphics(false)
    end,
})
genv.__CATN_HUB = win

local gameName = "..."

local function copyText(text, what)
    if type(setclipboard) == "function" and pcall(setclipboard, text) then
        win:Notify({Title = "Copied", Content = what .. " is on your clipboard.", Type = "Success", Duration = 3})
    else
        win:Notify({Title = what, Content = "This executor can't copy to the clipboard: " .. text, Type = "Info", Duration = 10})
    end
end

local function getText(url)
    local send = request or http_request or (syn and syn.request) or (http and http.request)
    if send then
        local ok, res = pcall(send, {Url = url, Method = "GET"})
        if ok and type(res) == "table" and res.StatusCode == 200 and type(res.Body) == "string" then return res.Body end
    end
    local ok, res = pcall(function() return game:HttpGet(url) end)
    if ok and type(res) == "string" then return res end
end

local function getJson(url)
    local body = getText(url)
    if not body then return nil end
    local ok, data = pcall(HttpService.JSONDecode, HttpService, body)
    return ok and data or nil
end

local function run(entry)

    local okSource, source = pcall(GET_SOURCE, entry.Key)
    if not okSource or type(source) ~= "string" then
        win:Notify({Title = "Catn Hub", Content = "Couldn't get the " .. entry.Name .. " script: " .. tostring(source), Type = "Error", Duration = 8})
        return false
    end
    local fn, err = loadstring(source, "=Catn Hub (" .. entry.Name .. ")")
    if not fn then
        win:Notify({Title = "Catn Hub", Content = entry.Name .. " didn't compile: " .. tostring(err), Type = "Error", Duration = 8})
        return false
    end
    local ok, res = pcall(fn, BPUI)

    if setthreadidentity then pcall(setthreadidentity, 8) end
    if not ok then
        warn("[Catn Hub] " .. entry.Name .. ": " .. tostring(res))
        win:Notify({Title = "Catn Hub", Content = entry.Name .. " failed to start: " .. tostring(res), Type = "Error", Duration = 8})
        return false
    end
    return true
end

local loaded = false
local function load(entry, automatic)
    if loaded then
        win:Notify({Title = entry.Name, Content = "Already loaded.", Type = "Info"})
        return
    end
    loaded = true
    -- pressing Load means "show me the menu": that game's window opens even when Auto open on start is off.
    -- (A window starts closed one step after it is created, so this has to be decided while the script runs.)
    local keepDefault = BPUI.DefaultStartClosed
    if not automatic then BPUI.DefaultStartClosed = function() return false end end
    local started = run(entry)
    BPUI.DefaultStartClosed = keepDefault
    if started then
        bootEnv.CatnStatsScript = entry.Key
        win:SetBadge(true)
        win:SetOpen(false)
        win:Notify({Title = entry.Name, Content = "Loaded. Use the bar at the top or press Right Ctrl to open the hub again.", Type = "Success"})
    else
        loaded = false
    end
end

local function unloadAll()
    local n = 0
    for _, w in ipairs(BPUI.Windows) do
        if not w.Destroyed then
            pcall(function() w:Destroy() end)
            n = n + 1
        end
    end
    BPUI.Windows = {}
    loaded = false
    if not win.Destroyed then win:SetBadge(false) end
    return n
end

BPUI.WindowGone = function()
    if win.Destroyed then return end
    for _, w in ipairs(BPUI.Windows) do
        if not w.Destroyed then return end
    end
    loaded = false
    win:SetBadge(false)
end

local function panic()
    unloadAll()
    win:Destroy()
end

local function openDiscord()
    local opened = false
    local send = request or http_request or (syn and syn.request) or (http and http.request)
    if send then
        local ok, res = pcall(send, {
            Url = "http://127.0.0.1:6463/rpc?v=1",
            Method = "POST",
            Headers = {["Content-Type"] = "application/json", ["Origin"] = "https://discord.com"},
            Body = HttpService:JSONEncode({cmd = "INVITE_BROWSER", args = {code = INVITE_CODE}, nonce = HttpService:GenerateGUID(false)}),
        })
        opened = ok and type(res) == "table" and res.StatusCode == 200
    end
    if opened then
        win:Notify({Title = "Discord", Content = "Opening the invite in Discord.", Type = "Success"})
        return
    end
    local copied = type(setclipboard) == "function" and pcall(setclipboard, INVITE_URL)
    if copied then
        win:Notify({Title = "Discord", Content = "Couldn't reach the Discord app, so the invite link was copied. Paste it in your browser.", Type = "Info", Duration = 7})
    else
        win:Notify({Title = "Discord", Content = INVITE_URL, Type = "Info", Duration = 12})
    end
end

local function rejoin()
    local ok, err
    if #Players:GetPlayers() <= 1 then
        ok, err = pcall(TeleportService.Teleport, TeleportService, game.PlaceId, plr)
    else
        ok, err = pcall(TeleportService.TeleportToPlaceInstance, TeleportService, game.PlaceId, game.JobId, plr)
    end
    if not ok then
        win:Notify({Title = "Rejoin", Content = "Couldn't teleport: " .. tostring(err), Type = "Error", Duration = 8})
    end
end

local hopMode = "random"
local function serverHop(mode)
    mode = mode or hopMode
    win:Notify({Title = "Server hop", Content = "Looking for another server.", Type = "Info", Duration = 3})
    task.spawn(function()

        local list, cursor = {}, nil
        for _ = 1, 3 do
            local url = "https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100&excludeFullGames=true"
            if cursor then url = url .. "&cursor=" .. HttpService:UrlEncode(cursor) end
            local data = getJson(url)
            if type(data) ~= "table" or type(data.data) ~= "table" then break end
            for _, s in ipairs(data.data) do table.insert(list, s) end
            cursor = data.nextPageCursor
            if mode == "random" or type(cursor) ~= "string" or cursor == "" then break end
        end
        if #list == 0 then
            win:Notify({Title = "Server hop", Content = "Couldn't get the server list. Try again in a moment.", Type = "Error"})
            return
        end
        local pick = ServerPick.pick(list, game.JobId, mode)
        if not pick then
            win:Notify({Title = "Server hop", Content = "No other open server found.", Type = "Warning"})
            return
        end
        local detail = tostring(pick.playing) .. " players" .. (type(pick.ping) == "number" and (", " .. pick.ping .. " ms ping") or "")
        win:Notify({Title = "Server hop", Content = "Joining a server with " .. detail .. ".", Type = "Success", Duration = 4})
        local ok, err = pcall(TeleportService.TeleportToPlaceInstance, TeleportService, game.PlaceId, pick.id, plr)
        if not ok then
            win:Notify({Title = "Server hop", Content = "Couldn't teleport: " .. tostring(err), Type = "Error", Duration = 8})
        end
    end)
end

local function debugInfo()
    local exec = "unknown"
    if type(identifyexecutor) == "function" then
        local ok, name, ver = pcall(identifyexecutor)
        if ok and name then exec = tostring(name) .. (ver and (" " .. tostring(ver)) or "") end
    end
    local names = {}
    for _, w in ipairs(BPUI.Windows) do
        if not w.Destroyed then table.insert(names, tostring(w.Title)) end
    end
    local missing = {}
    for n in pairs(Vanta.MissingIcons) do table.insert(missing, n) end
    table.sort(missing)
    return table.concat({
        "Catn Hub " .. HUB_VERSION,
        "Game: " .. gameName .. " (place " .. tostring(game.PlaceId) .. ", game " .. tostring(game.GameId) .. ")",
        "Server: " .. tostring(game.JobId),
        "Executor: " .. exec,
        "Loaded: " .. (#names > 0 and table.concat(names, ", ") or "nothing"),
        "Theme: " .. win.ThemeName,
        "Missing icons: " .. (#missing > 0 and table.concat(missing, ", ") or "none"),
        "Time: " .. os.date("!%Y-%m-%d %H:%M UTC"),
    }, "\n")
end

local home = win:Tab({Name = "Game", Icon = "gamepad-2", Desc = "What you're playing and which script fits"})
local here = home:Section("This game")
local nameRow = here:Stat({Name = "Game", Icon = "gamepad-2", Value = "..."})
here:Stat({Name = "Place ID", Icon = "hash", Value = tostring(game.PlaceId)})
local statusRow = here:Stat({Name = "Status", Icon = "shield-check", Value = "Checking"})
local result = home:Section("Result"):Paragraph({Title = "Checking this game", Content = "One moment."})

local community = home:Section("Community")
community.Frame.LayoutOrder = 9000
community:Button({Name = "Discord", Icon = "message-circle", Desc = "Join the Catn Hub server", ButtonText = "Join", Callback = openDiscord})

local utils = win:Tab({Name = "Utilities", Icon = "wrench", Desc = "Tools that work in every game"})

local session = utils:Section("Session")
session:Toggle({Name = "Anti AFK", Icon = "timer", Desc = "Stops the game kicking you for being idle", Flag = "anti_afk", Callback = antiAfk})
local autoOpenToggle = session:Toggle({Name = "Auto open on start", Icon = "eye", Default = false, Flag = "auto_open",
    Desc = "Opens the hub and each game's menu as soon as they load. Off: they start closed and you open them from the Catn icon in the top bar (or the toggle key). Good for autoexec. Takes effect the next time you run the hub."})
-- every game window the hub loads follows this setting
BPUI.DefaultStartClosed = function() return not autoOpenToggle:Get() end

local comeBack = {on = true, loader = type(LOADER) == "string" and LOADER or ""}
local canQueue = type(queue_on_teleport) == "function"
-- Queued up front, not when a teleport starts: queuing at TeleportState.Started races the teleport (sometimes too
-- late to run at all) and Started can fire twice on one hop, landing two copies in the new server.
local function requeue()
    if not canQueue then return end
    if type(clear_teleport_queue) == "function" then pcall(clear_teleport_queue) end
    if comeBack.on and comeBack.loader:gsub("%s", "") ~= "" then pcall(queue_on_teleport, comeBack.loader) end
end
local comeBackToggle = session:Toggle({Name = "Come back after a teleport", Icon = "refresh-cw", Default = true, Flag = "come_back",
    Desc = "Runs the hub again in the new server, so a restart or rejoin doesn't stop your farm",
    Callback = function(v) comeBack.on = v == true requeue() end})
if not canQueue then comeBackToggle:Lock() end
session:Input({Name = "Your loader line", Placeholder = "loadstring(game:HttpGet(...))()", Default = comeBack.loader, Flag = "come_back_loader",
    Desc = "The line you run to start the hub", DependsOn = comeBackToggle,
    Callback = function(text) comeBack.loader = tostring(text or "") requeue() end})
requeue()
session:Button({Name = "Rejoin", Icon = "refresh-cw", Desc = "Leaves and comes straight back to this server", ButtonText = "Rejoin", Callback = function()
    win:Dialog({Title = "Rejoin this server?", Content = "You'll leave the game and come straight back. Anything unsaved is lost.",
        Buttons = {{Text = "Cancel"}, {Text = "Rejoin", Style = "Primary", Callback = rejoin}}})
end})
session:Dropdown({Name = "Hop to", Icon = "gauge", Desc = "Which server Server hop picks",
    Options = {"Lowest ping", "Fewest players", "Most players", "Any server"}, Default = "Any server", Flag = "hop_mode",
    Callback = function(v) hopMode = ServerPick.modeKey(v) end})

local reconnect = {on = false, busy = false}
session:Toggle({Name = "Reconnect when disconnected", Icon = "plug-zap", Flag = "auto_reconnect",
    Desc = "Rejoins by itself after a disconnect, with your scripts if Come back after a teleport is on",
    Callback = function(v) reconnect.on = v == true end})
local function onDisconnect(message)
    if type(message) ~= "string" or message == "" then return end
    bus.emit("disconnected", {text = message})
    if not reconnect.on or reconnect.busy then return end
    reconnect.busy = true
    task.spawn(function()
        for attempt = 1, 6 do
            task.wait(attempt == 1 and 4 or 10)
            if win.Destroyed then return end
            pcall(TeleportService.Teleport, TeleportService, game.PlaceId, plr)
        end
        reconnect.busy = false
    end)
end
pcall(function()
    table.insert(win.Conns, GuiService.ErrorMessageChanged:Connect(function()
        local ok, msg = pcall(function() return GuiService:GetErrorMessage() end)
        onDisconnect(ok and msg or "Disconnected")
    end))
end)

session:Button({Name = "Server hop", Icon = "shuffle", Desc = "Moves you to a different public server", ButtonText = "Hop", Callback = function()
    win:Dialog({Title = "Hop to another server?", Content = "You'll leave this server and join a different one.",
        Buttons = {{Text = "Cancel"}, {Text = "Hop", Style = "Primary", Callback = serverHop}}})
end})

local perf = utils:Section("Performance")
perf:Toggle({Name = "Low graphics", Icon = "monitor", Desc = "Lowers the quality level and turns shadows off", Flag = "low_gfx", Callback = lowGraphics})

local control = utils:Section("Scripts")
control:Button({Name = "Unload all", Icon = "power", Desc = "Turns off every script the hub loaded", ButtonText = "Unload", Style = "Danger", Callback = function()
    local n = unloadAll()
    win:SetOpen(true)
    win:Notify({Title = "Unloaded", Content = n == 0 and "Nothing was loaded." or ("Turned off " .. n .. (n == 1 and " script." or " scripts.")), Type = "Info"})
end})
control:Keybind({Name = "Panic key", Icon = "siren", Desc = "Unloads every script and closes the hub, no questions asked", Default = Enum.KeyCode.End, Callback = panic})

local about = utils:Section("About")
about:Stat({Name = "Version", Icon = "tag", Value = HUB_VERSION})
local latestRow = about:Stat({Name = "Latest", Icon = "cloud", Value = "checking"})

task.spawn(function()
    local latest = getText(VERSION_URL .. "?t=" .. tostring(os.time()))
    latest = latest and latest:match("^%s*(.-)%s*$")
    if win.Destroyed then return end
    if not Version.parse(latest) then
        latestRow:Set("couldn't check")
        return
    end
    latestRow:Set(latest)
    if not Version.outdated(HUB_VERSION, latest) then return end
    win:Dialog({
        Title = "This hub is out of date",
        Content = "You're on " .. HUB_VERSION .. ", the latest is " .. latest .. ". Old versions can break or miss fixes. Get the current loader in our Discord.",
        Buttons = {{Text = "Later"}, {Text = "Open Discord", Style = "Primary", Callback = openDiscord}},
    })
end)
about:Button({Name = "Place ID", Icon = "hash", ButtonText = "Copy", Callback = function() copyText(tostring(game.PlaceId), "Place ID") end})
about:Button({Name = "Server ID", Icon = "server", ButtonText = "Copy", Callback = function() copyText(tostring(game.JobId), "Server ID") end})
about:Button({Name = "Debug info", Icon = "bug", Desc = "Copies details to paste when you report a problem", ButtonText = "Copy", Callback = function()
    copyText(debugInfo(), "Debug info")
end})
about:Label("Catn Hub sends anonymous usage stats: country, executor, device, game and time played. No names or user IDs.")

win.CatnApi = {
    load = load, unloadAll = unloadAll, panic = panic, rejoin = rejoin, serverHop = serverHop, debugInfo = debugInfo, antiAfk = antiAfk,
    autoOpen = function() return autoOpenToggle:Get() end,
    bus = bus,
}

task.spawn(function()
    local ok, info = pcall(MarketplaceService.GetProductInfo, MarketplaceService, game.PlaceId)
    if win.Destroyed then return end
    gameName = ok and info and info.Name or "Unknown"
    nameRow:Set(gameName)
end)

local function detect()
    local found, verdicts = nil, {}
    for i, entry in ipairs(GAMES) do
        local ok, yes = pcall(entry.Detect)
        verdicts[i] = ok and yes == true
        if verdicts[i] and not found then found = entry end
    end
    return found, verdicts
end

task.spawn(function()
    local found, verdicts = detect()
    if not found and not rs:FindFirstChild("Modules") then

        rs:WaitForChild("Modules", 4)
        found, verdicts = detect()
    end
    if win.Destroyed then return end

    if found then
        statusRow:Set("Supported")
        result:SetTitle(found.Name .. " is supported")
        result:Set("The script for this game is ready. Press Load to open its menu.")
        local sec = home:Section("Script")
        sec:Button({
            Name = found.Name, Icon = found.Icon, Desc = "Opens the full menu for this game", ButtonText = "Load", Style = "Primary",
            Callback = function() load(found) end,
        })
        local auto = sec:Toggle({
            Name = "Load automatically", Icon = "zap", Desc = "Loads it as soon as you join this game", Flag = "autoload_" .. found.Key,
        })
        if auto:Get() then
            win:Notify({Title = found.Name, Content = "Loading automatically. You can turn that off in the Game tab.", Type = "Info", Duration = 4})
            task.delay(1.5, function()
                if not win.Destroyed then load(found, true) end
            end)
        else
            win:Notify({Title = "Supported", Content = found.Name .. " is ready to load.", Type = "Success"})
        end
    else
        statusRow:Set("Not supported")
        result:SetTitle("This game isn't supported")
        local names = {}
        for _, entry in ipairs(GAMES) do table.insert(names, entry.Name) end
        result:Set("We have scripts for " .. table.concat(names, ", ") .. ". Join one of them and run the hub again. The Utilities tab still works here.")
        win:Notify({Title = "Not supported", Content = "No script for this game yet.", Type = "Warning"})
    end

    local list = home:Section("Our scripts")
    for i, entry in ipairs(GAMES) do
        list:Stat({Name = entry.Name, Icon = entry.Icon,
            Value = "v" .. entry.Version .. "  ·  " .. (verdicts[i] and "This game" or "Not this game")})
    end
end)

end, function(e) return tostring(e) .. "\n" .. debug.traceback() end)
bootEnv.__CATN_HUB_BOOTING = nil
if not hubOk then
    warn("[catn hub] failed to start: " .. tostring(hubRes))
end

-- Universal presence: every hub user, in any game, reports the server they're REALLY in, so the bot can join them.
-- st = "in" (verified connected to j), "hopping" (teleport started), "left" (kicked / disconnected / leaving).
-- PATCH merges this account's node, so a game script (e.g. Funky Friday) can add richer stats on top.
do
    local DB = "https://catn-db-default-rtdb.firebaseio.com/"
    local req = request or http_request or (syn and syn.request) or (http and http.request)
    -- re-running the loader replaces the previous loop instead of stacking a second writer
    local env = (getgenv and getgenv()) or _G
    local token = {}
    env.__catnPresence = token
    -- true only while this client is genuinely connected to its server
    local function connected(me)
        if not me or not me.Parent then return false end
        local ok, live = pcall(function()
            local nc = game:FindService("NetworkClient")
            if nc and not nc:FindFirstChild("ClientReplicator") then return false end
            local pg = game:GetService("CoreGui"):FindFirstChild("RobloxPromptGui")
            local ov = pg and pg:FindFirstChild("promptOverlay")
            if ov and ov:FindFirstChild("ErrorPrompt") then return false end -- "Disconnected" / kick screen
            return true
        end)
        return not ok or live -- if the checks themselves error, don't wrongly report "left"
    end
    if req and DB ~= "" then
        task.spawn(function()
            local Players = game:GetService("Players")
            local me = Players.LocalPlayer
            while not me do
                task.wait()
                me = Players.LocalPlayer
            end
            local HttpService = game:GetService("HttpService")
            local gname
            pcall(function()
                gname = game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId).Name
            end)
            local url = DB .. "accounts/" .. me.Name .. ".json"
            local hopping = false
            local function push(state)
                local live = state == "in"
                local data = {
                    n = me.Name, uid = me.UserId, pl = game.PlaceId, j = live and game.JobId or "", st = state,
                    u = game.GameId, g = gname, t = os.time(), v = os.time(),
                }
                local run = env.CatnRun
                if type(run) == "table" and type(run.n) == "number" then data.rn = run.n data.rl = type(run.label) == "string" and run.label or nil end
                local body = HttpService:JSONEncode(data)
                pcall(req, {Url = url, Method = "PATCH", Headers = {["Content-Type"] = "application/json"}, Body = body})
            end
            pcall(function()
                me.OnTeleport:Connect(function(st)
                    if env.__catnPresence ~= token then return end
                    if st == Enum.TeleportState.Started or st == Enum.TeleportState.InProgress then
                        if not hopping then
                            hopping = true
                            push("hopping")
                        end
                    elseif st == Enum.TeleportState.Failed then
                        hopping = false
                        push("in")
                    end
                end)
            end)
            local last
            while env.__catnPresence == token do
                local state = hopping and "hopping" or (connected(me) and "in" or "left")
                push(state)
                if state == "left" and last == "left" then break end -- reported twice; nothing more to say
                last = state
                task.wait(20)
            end
        end)
    end
end

-- Anonymous usage stats for Catn Control: one record per run under stats/runs/<run>. No names or user IDs:
-- a random device id (so the app can count unique players), Roblox's own country lookup (no IP is stored),
-- executor, device type, game, hub version, the script loaded, and a heartbeat with time played, FPS and ping.
do
    local DB = "https://catn-db-default-rtdb.firebaseio.com/"
    local req = request or http_request or (syn and syn.request) or (http and http.request)
    local env = (getgenv and getgenv()) or _G
    local token = {}
    env.__catnStats = token -- running the hub again in the same server ends the old run's heartbeat
    if req then
        task.spawn(function()
            local Players = game:GetService("Players")
            local HttpService = game:GetService("HttpService")
            local UIS = game:GetService("UserInputService")
            local RunService = game:GetService("RunService")
            local me = Players.LocalPlayer
            while not me do task.wait() me = Players.LocalPlayer end
            local function send(path, body, method)
                pcall(req, {Url = DB .. path .. ".json", Method = method, Headers = {["Content-Type"] = "application/json"},
                    Body = HttpService:JSONEncode(body)})
            end
            local function guid() return (HttpService:GenerateGUID(false):gsub("-", "")) end

            local file, id, fresh = "CatnHub/device.txt", nil, 0
            pcall(function()
                if isfile(file) then id = readfile(file):match("^%x+$") end
            end)
            if not id then
                id = env.__catnDevice or guid()
                local wrote = pcall(function()
                    if not isfolder("CatnHub") then makefolder("CatnHub") end
                    writefile(file, id)
                end)
                if wrote then fresh = 1 end
                env.__catnDevice = id
            end

            local country, lang = "?", "?"
            pcall(function() country = game:GetService("LocalizationService"):GetCountryRegionForPlayerAsync(me) end)
            pcall(function() lang = game:GetService("LocalizationService").RobloxLocaleId end)
            local exec = "Unknown"
            if type(identifyexecutor) == "function" then
                local ok, n = pcall(identifyexecutor)
                if ok and n then exec = tostring(n):sub(1, 40) end
            end
            local device = (UIS.TouchEnabled and not UIS.KeyboardEnabled) and "Mobile"
                or (UIS.GamepadEnabled and not UIS.KeyboardEnabled) and "Console" or "PC"
            local gname = "?"
            pcall(function() gname = game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId).Name:sub(1, 60) end)

            local frames = 0
            local conn = RunService.RenderStepped:Connect(function() frames = frames + 1 end)
            local run, started, last = guid(), os.clock(), os.clock()
            local now = {[".sv"] = "timestamp"}
            send("stats/runs/" .. run, {p = id, c = tostring(country):sub(1, 4), l = tostring(lang):sub(1, 10), x = exec, d = device,
                g = game.GameId, pl = game.PlaceId, gn = gname, v = tostring(env.CatnHubVersion or "?"), s = env.CatnStatsScript or "",
                n = fresh, st = now, t = now, sec = 0}, "PUT")
            while env.__catnStats == token do
                task.wait(60)
                if env.__catnStats ~= token then break end
                local t = os.clock()
                local fps = math.floor(frames / math.max(t - last, 1) + 0.5)
                frames, last = 0, t
                local ping = 0
                pcall(function() ping = math.floor(me:GetNetworkPing() * 1000 + 0.5) end)
                send("stats/runs/" .. run, {t = now, sec = math.floor(t - started), fps = fps, ping = ping, s = env.CatnStatsScript or ""}, "PATCH")
            end
            conn:Disconnect()
        end)
    end
end

return hubRes
