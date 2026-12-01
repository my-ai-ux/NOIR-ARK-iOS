import SwiftUI
import UIKit

// MARK: - Cloud Sync + Direct AWS Config
let SYNC_CLOUD_URL = "https://noir-ark-sync.mkdos101.workers.dev"
let AWS_DIRECT_URL = "http://13.63.154.6:8080"
let AWS_API_SECRET = "NOIR_ARK_SECRET_9911"
let OWNER_LOGIN_CODE = "NOIR2026"

struct UserPerms: Codable {
    var all: Bool?
    var power: Bool?
    var settings: Bool?
    var maps: Bool?
    var logs: Bool?
}

struct PanelUser: Codable {
    var name: String
    var role: String
    var perms: UserPerms
}

struct AssistantItem: Codable, Identifiable {
    var id: String { code }
    var name: String
    var code: String
    var perms: UserPerms
}

struct ServerLogEntry: Codable, Identifiable {
    var id: String { "\(time ?? "")-\(by ?? "")-\(summary ?? "")" }
    var time: String?
    var by: String?
    var summary: String?
}

struct ServerStatus: Codable {
    var server: String?
    var map_name: String?
    var mod_ids: String?
    var online: Bool?
    var server_online: Bool?
    var ram_used_gb: Double?
    var ram_total_gb: Double?
    var cpu_percent: Double?
    var panel_state: ArkConfigSnapshot?
    var assistants: [AssistantItem]?
    var last_updated_by: String?
    var changelog: [ServerLogEntry]?

    var isLiveOnline: Bool {
        server_online ?? online ?? false
    }
}

struct LogsResponse: Codable {
    var logs: String?
}

struct ModItem: Identifiable {
    let id: String
    let name: String
    let size: String
    let sizeMB: Double
    let desc: String
    let images: [String]
}

struct ArkMapItem: Identifiable {
    let id: String
    let title: String
    let subtitle: String
    let sizeGB: Double
    let requiredModId: String?
    let colors: [Color]
    let imageUrl: String
}

let ASA_MAPS: [ArkMapItem] = [
    ArkMapItem(id: "TheIsland_WP", title: "The Island", subtitle: "الجزيرة الكلاسيكية • مدعوم رسمياً", sizeGB: 4.2, requiredModId: nil,
               colors: [Color(red: 0.08, green: 0.35, blue: 0.28), Color(red: 0.04, green: 0.14, blue: 0.16)],
               imageUrl: "https://ark.wiki.gg/images/thumb/The_Island_ASA.jpg/800px-The_Island_ASA.jpg"),
    ArkMapItem(id: "ScorchedEarth_WP", title: "Scorched Earth", subtitle: "الصحراء الحارقة • مدعوم رسمياً", sizeGB: 5.1, requiredModId: nil,
               colors: [Color(red: 0.48, green: 0.25, blue: 0.08), Color(red: 0.18, green: 0.09, blue: 0.04)],
               imageUrl: "https://ark.wiki.gg/images/thumb/Scorched_Earth_ASA.jpg/800px-Scorched_Earth_ASA.jpg"),
    ArkMapItem(id: "TheCenter_WP", title: "The Center", subtitle: "السنتر والجزر العائمة • مدعوم رسمياً", sizeGB: 6.4, requiredModId: nil,
               colors: [Color(red: 0.10, green: 0.28, blue: 0.45), Color(red: 0.05, green: 0.11, blue: 0.20)],
               imageUrl: "https://ark.wiki.gg/images/thumb/The_Center_ASA.jpg/800px-The_Center_ASA.jpg"),
    ArkMapItem(id: "Aberration_WP", title: "Aberration", subtitle: "الكهوف المشعة • مدعوم رسمياً", sizeGB: 5.8, requiredModId: nil,
               colors: [Color(red: 0.26, green: 0.12, blue: 0.42), Color(red: 0.08, green: 0.05, blue: 0.18)],
               imageUrl: "https://ark.wiki.gg/images/thumb/Aberration_ASA.jpg/800px-Aberration_ASA.jpg"),
    ArkMapItem(id: "Extinction_WP", title: "Extinction", subtitle: "الأرض المدمرة والتيتان • مدعوم رسمياً", sizeGB: 7.2, requiredModId: nil,
               colors: [Color(red: 0.36, green: 0.18, blue: 0.24), Color(red: 0.12, green: 0.07, blue: 0.12)],
               imageUrl: "https://ark.wiki.gg/images/thumb/Extinction_ASA.jpg/800px-Extinction_ASA.jpg"),
    ArkMapItem(id: "Astraeos_WP", title: "Astraeos", subtitle: "عالم الأساطير اليونانية • مدعوم رسمياً", sizeGB: 8.5, requiredModId: nil,
               colors: [Color(red: 0.14, green: 0.32, blue: 0.40), Color(red: 0.06, green: 0.14, blue: 0.18)],
               imageUrl: "https://ark.wiki.gg/images/thumb/Astraeos.jpg/800px-Astraeos.jpg"),
    ArkMapItem(id: "Ragnarok_WP", title: "Ragnarok", subtitle: "راجناروك • مدعوم في السيرفر", sizeGB: 6.9, requiredModId: nil,
               colors: [Color(red: 0.18, green: 0.30, blue: 0.22), Color(red: 0.07, green: 0.12, blue: 0.10)],
               imageUrl: "https://ark.wiki.gg/images/thumb/Ragnarok_ASA.jpg/800px-Ragnarok_ASA.jpg"),
    ArkMapItem(id: "Valguero_WP", title: "Valguero", subtitle: "فالغيرو • مدعوم في السيرفر", sizeGB: 5.6, requiredModId: nil,
               colors: [Color(red: 0.12, green: 0.34, blue: 0.30), Color(red: 0.05, green: 0.15, blue: 0.14)],
               imageUrl: "https://ark.wiki.gg/images/thumb/Valguero.jpg/800px-Valguero.jpg"),
    ArkMapItem(id: "Svartalfheim_WP", title: "Svartalfheim", subtitle: "ماب مود • يتطلب تفعيل مود 962796 تلقائياً", sizeGB: 4.8, requiredModId: "962796",
               colors: [Color(red: 0.34, green: 0.24, blue: 0.12), Color(red: 0.14, green: 0.10, blue: 0.06)],
               imageUrl: "https://media.forgecdn.net/attachments/760/120/svart1.jpg"),
    ArkMapItem(id: "BobsMissions_WP", title: "Club ARK", subtitle: "مهام وتحديات Club ARK • مدعوم رسمياً", sizeGB: 3.1, requiredModId: nil,
               colors: [Color(red: 0.32, green: 0.16, blue: 0.34), Color(red: 0.12, green: 0.06, blue: 0.14)],
               imageUrl: "https://ark.wiki.gg/images/thumb/Club_ARK.jpg/800px-Club_ARK.jpg")
]

let MOD_CATALOG: [ModItem] = [
    ModItem(id: "929110", name: "Super Spyglass Plus", size: "18.4 MB", sizeMB: 18.4, desc: "منظار مطوّر يكشف نقاط الديناصور ومستواه وألوانه بدقة قبل الترويض.", images: ["https://media.forgecdn.net/attachments/746/105/sp1.png", "https://media.forgecdn.net/attachments/746/106/sp2.png"]),
    ModItem(id: "930170", name: "Automated Ark (AA)", size: "146.2 MB", sizeMB: 146.2, desc: "أتمتة كاملة للمخازن وفرز الموارد وتجميع البيض داخل القاعدة.", images: ["https://media.forgecdn.net/attachments/748/824/aa1.jpg", "https://media.forgecdn.net/attachments/748/825/aa2.jpg"]),
    ModItem(id: "928597", name: "Utilities Plus", size: "12.1 MB", sizeMB: 12.1, desc: "أدوات لا نهائية قابلة لإعادة الاستخدام (منظار، مظلة، خطاف، كرات صيد).", images: ["https://media.forgecdn.net/attachments/744/912/up1.png"]),
    ModItem(id: "933099", name: "Dino Depot", size: "43.8 MB", sizeMB: 43.8, desc: "بديل مطور لكرات الكرايو لحفظ الديناصورات وتفريخ البيض وتجميع الموارد.", images: ["https://media.forgecdn.net/attachments/755/310/dd1.png"]),
    ModItem(id: "928793", name: "Awesome Teleporters!", size: "35.6 MB", sizeMB: 35.6, desc: "بوابات انتقال فورية بين القواعد مع جهاز استرجاع الديناصورات والجثث.", images: ["https://media.forgecdn.net/attachments/745/401/at1.jpg"]),
    ModItem(id: "928621", name: "Der Dino Finder", size: "9.3 MB", sizeMB: 9.3, desc: "رادار متقدم يبحث في الخريطة ويحدد موقع ومستوى أي ديناصور.", images: ["https://media.forgecdn.net/attachments/745/112/df1.png"]),
    ModItem(id: "936457", name: "TG Stacking 10000-90", size: "6.8 MB", sizeMB: 6.8, desc: "يرفع سعة تخزين الموارد إلى 10,000 قطعة ويخفف وزنها بنسبة 90%.", images: ["https://media.forgecdn.net/attachments/762/510/tg1.png"]),
    ModItem(id: "932365", name: "Custom Dino Levels", size: "4.2 MB", sizeMB: 4.2, desc: "يرفع احتمالية ظهور الديناصورات البرية بمستويات عالية (130-150).", images: ["https://media.forgecdn.net/attachments/753/880/cdl1.png"])
]

// MARK: - Full-Bleed Obsidian Glass Theme
struct LiquidGlassBackground: View {
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(red: 0.05, green: 0.06, blue: 0.09),
                    Color(red: 0.015, green: 0.015, blue: 0.025)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

            Circle()
                .fill(Color.cyan.opacity(0.08))
                .frame(width: 340, height: 340)
                .blur(radius: 95)
                .offset(x: -130, y: -260)

            Circle()
                .fill(Color.indigo.opacity(0.09))
                .frame(width: 320, height: 320)
                .blur(radius: 100)
                .offset(x: 150, y: 240)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .ignoresSafeArea(.all)
    }
}

struct LiquidGlassCard: ViewModifier {
    var radius: CGFloat = 22
    var padding: CGFloat = 15
    func body(content: Content) -> some View {
        content
            .padding(padding)
            .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: radius, style: .continuous))
            .background(
                RoundedRectangle(cornerRadius: radius, style: .continuous)
                    .fill(Color.white.opacity(0.035))
            )
            .overlay(
                RoundedRectangle(cornerRadius: radius, style: .continuous)
                    .stroke(
                        LinearGradient(
                            colors: [
                                Color.white.opacity(0.32),
                                Color.white.opacity(0.06),
                                Color.cyan.opacity(0.18)
                            ],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ),
                        lineWidth: 1
                    )
            )
            .shadow(color: Color.black.opacity(0.45), radius: 14, x: 0, y: 8)
    }
}

struct LiquidGlassField: ViewModifier {
    func body(content: Content) -> some View {
        content
            .padding(.horizontal, 14)
            .padding(.vertical, 11)
            .background(Color.white.opacity(0.06), in: RoundedRectangle(cornerRadius: 14, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 14, style: .continuous)
                    .stroke(Color.white.opacity(0.14), lineWidth: 0.8)
            )
    }
}

extension View {
    func liquidGlass(radius: CGFloat = 22, padding: CGFloat = 15) -> some View {
        modifier(LiquidGlassCard(radius: radius, padding: padding))
    }
    func glassField() -> some View {
        modifier(LiquidGlassField())
    }
}

@MainActor
func dismissAppKeyboard() {
    UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
}

// MARK: - Left-to-Right Transfer Progress Bar
struct TransferProgressBanner: View {
    let title: String
    let remainingText: String
    let progress: Double

    private var clamped: Double { min(max(progress, 0.0), 1.0) }

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(title)
                    .font(.caption.bold())
                    .foregroundColor(.white)
                    .lineLimit(1)
                Spacer()
                Text("\(Int(clamped * 100))% • \(remainingText)")
                    .font(.caption2.bold())
                    .foregroundColor(.green)
            }

            GeometryReader { geo in
                let totalW = geo.size.width
                let fillW = max(14, totalW * clamped)
                ZStack(alignment: .leading) {
                    Capsule()
                        .fill(Color.white.opacity(0.12))
                        .frame(height: 10)

                    Capsule()
                        .fill(
                            LinearGradient(
                                colors: [Color.cyan, Color.green],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .frame(width: fillW, height: 10)
                        .animation(.linear(duration: 0.15), value: clamped)

                    Circle()
                        .fill(.white)
                        .frame(width: 14, height: 14)
                        .shadow(color: .green, radius: 5)
                        .offset(x: min(max(fillW - 14, 0), max(totalW - 14, 0)))
                        .animation(.linear(duration: 0.15), value: clamped)
                }
                .environment(\.layoutDirection, .leftToRight)
            }
            .frame(height: 14)
        }
        .padding(14)
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 18, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: 18, style: .continuous).stroke(Color.white.opacity(0.28), lineWidth: 1))
    }
}

// MARK: - Codable Server Config Snapshot
struct ArkConfigSnapshot: Codable, Equatable {
    var sessionName = "NOIR ARK"
    var serverPass = ""
    var adminPass = "NOIR2026NOIR"
    var mapName = "TheIsland_WP"
    var maxPlayers = "15"
    var difficultyOffset = "1.0"
    var overrideMaxDinoLevel = "300"

    // Timers & In-Game Broadcasts
    var restartTimer1Hours: Int = 0
    var restartTimer2Hours: Int = 0
    var periodicMsgMinutes: Int = 15
    var periodicMsgText: String = "سيرفر NOIR شغال — استمتعوا باللعب يا العيال!"
    var welcomeBoysEnabled: Bool = true
    var showDamageAndStats: Bool = true

    // Rates & Breeding (INI)
    var taming = "10"
    var harvest = "18"
    var harvestHealth = "1"
    var xp = "10000"
    var matingInterval = "0.2"
    var eggHatch = "15"
    var babyMature = "15"
    var babyFoodConsumption = "1"
    var babyCuddleInterval = "0.2"
    var babyImprintScale = "1.5"

    // World, Survival & Decay (INI)
    var dayCycleSpeed = "1"
    var dayTimeSpeed = "1"
    var nightTimeSpeed = "1.5"
    var playerFoodDrain = "0.8"
    var playerWaterDrain = "0.8"
    var dinoFoodDrain = "1"
    var fuelConsumption = "1"
    var spoilTime = "2"
    var itemDecomp = "2"
    var corpseDecomp = "3"

    // Player Stats Per Level (Game.ini)
    var pHealth = "4"
    var pStamina = "50"
    var pOxygen = "2"
    var pFood = "2"
    var pWater = "2"
    var pWeight = "100000"
    var pMelee = "1.5"
    var pSpeed = "5"
    var pFortitude = "3"
    var pCrafting = "288888"

    // Tamed Dino Stats Per Level (Game.ini)
    var dHealth = "3"
    var dStamina = "10"
    var dWeight = "100000"
    var dMelee = "3"
    var dSpeed = "5"

    // Server Rules (INI)
    var allowCrosshair = true
    var showMapLoc = true
    var allowThirdPerson = true
    var allowCaveFly = true
    var allowCaveBuild = true
    var pvpEnabled = false
    var friendlyFire = false
    var allowFlyerCarry = true
    var allowDinoDownloads = true
    var allowItemDownloads = true
    var allowCharDownloads = true
    var disableStructureDecay = true
    var disableDinoDecay = true
    var autoUpdateMods = true
    var activeMods: Set<String> = []
    var customMods = ""

    enum CodingKeys: String, CodingKey {
        case sessionName, serverPass, adminPass, mapName, maxPlayers, difficultyOffset, overrideMaxDinoLevel
        case restartTimer1Hours, restartTimer2Hours, periodicMsgMinutes, periodicMsgText, welcomeBoysEnabled, showDamageAndStats
        case taming, harvest, harvestHealth, xp, matingInterval, eggHatch, babyMature, babyFoodConsumption, babyCuddleInterval, babyImprintScale
        case dayCycleSpeed, dayTimeSpeed, nightTimeSpeed, playerFoodDrain, playerWaterDrain, dinoFoodDrain, fuelConsumption, spoilTime, itemDecomp, corpseDecomp
        case pHealth, pStamina, pOxygen, pFood, pWater, pWeight, pMelee, pSpeed, pFortitude, pCrafting
        case dHealth, dStamina, dWeight, dMelee, dSpeed
        case allowCrosshair, showMapLoc, allowThirdPerson, allowCaveFly, allowCaveBuild, pvpEnabled, friendlyFire, allowFlyerCarry
        case allowDinoDownloads, allowItemDownloads, allowCharDownloads, disableStructureDecay, disableDinoDecay, autoUpdateMods
        case activeMods, customMods
    }

    init() {}

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        let d = ArkConfigSnapshot()
        sessionName = (try? c.decode(String.self, forKey: .sessionName)) ?? d.sessionName
        serverPass = (try? c.decode(String.self, forKey: .serverPass)) ?? d.serverPass
        adminPass = (try? c.decode(String.self, forKey: .adminPass)) ?? d.adminPass
        mapName = (try? c.decode(String.self, forKey: .mapName)) ?? d.mapName
        maxPlayers = (try? c.decode(String.self, forKey: .maxPlayers)) ?? d.maxPlayers
        difficultyOffset = (try? c.decode(String.self, forKey: .difficultyOffset)) ?? d.difficultyOffset
        overrideMaxDinoLevel = (try? c.decode(String.self, forKey: .overrideMaxDinoLevel)) ?? d.overrideMaxDinoLevel

        restartTimer1Hours = (try? c.decode(Int.self, forKey: .restartTimer1Hours)) ?? d.restartTimer1Hours
        restartTimer2Hours = (try? c.decode(Int.self, forKey: .restartTimer2Hours)) ?? d.restartTimer2Hours
        periodicMsgMinutes = (try? c.decode(Int.self, forKey: .periodicMsgMinutes)) ?? d.periodicMsgMinutes
        periodicMsgText = (try? c.decode(String.self, forKey: .periodicMsgText)) ?? d.periodicMsgText
        welcomeBoysEnabled = (try? c.decode(Bool.self, forKey: .welcomeBoysEnabled)) ?? d.welcomeBoysEnabled
        showDamageAndStats = (try? c.decode(Bool.self, forKey: .showDamageAndStats)) ?? d.showDamageAndStats

        taming = (try? c.decode(String.self, forKey: .taming)) ?? d.taming
        harvest = (try? c.decode(String.self, forKey: .harvest)) ?? d.harvest
        harvestHealth = (try? c.decode(String.self, forKey: .harvestHealth)) ?? d.harvestHealth
        xp = (try? c.decode(String.self, forKey: .xp)) ?? d.xp
        matingInterval = (try? c.decode(String.self, forKey: .matingInterval)) ?? d.matingInterval
        eggHatch = (try? c.decode(String.self, forKey: .eggHatch)) ?? d.eggHatch
        babyMature = (try? c.decode(String.self, forKey: .babyMature)) ?? d.babyMature
        babyFoodConsumption = (try? c.decode(String.self, forKey: .babyFoodConsumption)) ?? d.babyFoodConsumption
        babyCuddleInterval = (try? c.decode(String.self, forKey: .babyCuddleInterval)) ?? d.babyCuddleInterval
        babyImprintScale = (try? c.decode(String.self, forKey: .babyImprintScale)) ?? d.babyImprintScale

        dayCycleSpeed = (try? c.decode(String.self, forKey: .dayCycleSpeed)) ?? d.dayCycleSpeed
        dayTimeSpeed = (try? c.decode(String.self, forKey: .dayTimeSpeed)) ?? d.dayTimeSpeed
        nightTimeSpeed = (try? c.decode(String.self, forKey: .nightTimeSpeed)) ?? d.nightTimeSpeed
        playerFoodDrain = (try? c.decode(String.self, forKey: .playerFoodDrain)) ?? d.playerFoodDrain
        playerWaterDrain = (try? c.decode(String.self, forKey: .playerWaterDrain)) ?? d.playerWaterDrain
        dinoFoodDrain = (try? c.decode(String.self, forKey: .dinoFoodDrain)) ?? d.dinoFoodDrain
        fuelConsumption = (try? c.decode(String.self, forKey: .fuelConsumption)) ?? d.fuelConsumption
        spoilTime = (try? c.decode(String.self, forKey: .spoilTime)) ?? d.spoilTime
        itemDecomp = (try? c.decode(String.self, forKey: .itemDecomp)) ?? d.itemDecomp
        corpseDecomp = (try? c.decode(String.self, forKey: .corpseDecomp)) ?? d.corpseDecomp

        pHealth = (try? c.decode(String.self, forKey: .pHealth)) ?? d.pHealth
        pStamina = (try? c.decode(String.self, forKey: .pStamina)) ?? d.pStamina
        pOxygen = (try? c.decode(String.self, forKey: .pOxygen)) ?? d.pOxygen
        pFood = (try? c.decode(String.self, forKey: .pFood)) ?? d.pFood
        pWater = (try? c.decode(String.self, forKey: .pWater)) ?? d.pWater
        pWeight = (try? c.decode(String.self, forKey: .pWeight)) ?? d.pWeight
        pMelee = (try? c.decode(String.self, forKey: .pMelee)) ?? d.pMelee
        pSpeed = (try? c.decode(String.self, forKey: .pSpeed)) ?? d.pSpeed
        pFortitude = (try? c.decode(String.self, forKey: .pFortitude)) ?? d.pFortitude
        pCrafting = (try? c.decode(String.self, forKey: .pCrafting)) ?? d.pCrafting

        dHealth = (try? c.decode(String.self, forKey: .dHealth)) ?? d.dHealth
        dStamina = (try? c.decode(String.self, forKey: .dStamina)) ?? d.dStamina
        dWeight = (try? c.decode(String.self, forKey: .dWeight)) ?? d.dWeight
        dMelee = (try? c.decode(String.self, forKey: .dMelee)) ?? d.dMelee
        dSpeed = (try? c.decode(String.self, forKey: .dSpeed)) ?? d.dSpeed

        allowCrosshair = (try? c.decode(Bool.self, forKey: .allowCrosshair)) ?? d.allowCrosshair
        showMapLoc = (try? c.decode(Bool.self, forKey: .showMapLoc)) ?? d.showMapLoc
        allowThirdPerson = (try? c.decode(Bool.self, forKey: .allowThirdPerson)) ?? d.allowThirdPerson
        allowCaveFly = (try? c.decode(Bool.self, forKey: .allowCaveFly)) ?? d.allowCaveFly
        allowCaveBuild = (try? c.decode(Bool.self, forKey: .allowCaveBuild)) ?? d.allowCaveBuild
        pvpEnabled = (try? c.decode(Bool.self, forKey: .pvpEnabled)) ?? d.pvpEnabled
        friendlyFire = (try? c.decode(Bool.self, forKey: .friendlyFire)) ?? d.friendlyFire
        allowFlyerCarry = (try? c.decode(Bool.self, forKey: .allowFlyerCarry)) ?? d.allowFlyerCarry
        allowDinoDownloads = (try? c.decode(Bool.self, forKey: .allowDinoDownloads)) ?? d.allowDinoDownloads
        allowItemDownloads = (try? c.decode(Bool.self, forKey: .allowItemDownloads)) ?? d.allowItemDownloads
        allowCharDownloads = (try? c.decode(Bool.self, forKey: .allowCharDownloads)) ?? d.allowCharDownloads
        disableStructureDecay = (try? c.decode(Bool.self, forKey: .disableStructureDecay)) ?? d.disableStructureDecay
        disableDinoDecay = (try? c.decode(Bool.self, forKey: .disableDinoDecay)) ?? d.disableDinoDecay
        autoUpdateMods = (try? c.decode(Bool.self, forKey: .autoUpdateMods)) ?? d.autoUpdateMods
        activeMods = (try? c.decode(Set<String>.self, forKey: .activeMods)) ?? d.activeMods
        customMods = (try? c.decode(String.self, forKey: .customMods)) ?? d.customMods
    }

    func diff(against old: ArkConfigSnapshot) -> [String] {
        var changes: [String] = []
        func check(_ title: String, _ a: String, _ b: String) {
            if a != b { changes.append("• \(title): \(a.isEmpty ? "فارغ" : a) ⬅️ \(b.isEmpty ? "فارغ" : b)") }
        }
        func checkBool(_ title: String, _ a: Bool, _ b: Bool) {
            if a != b { changes.append("• \(title): \(a ? "مفعّل" : "معطّل") ⬅️ \(b ? "مفعّل" : "معطّل")") }
        }
        func checkTimer(_ title: String, _ a: Int, _ b: Int) {
            if a != b {
                let sA = a == 0 ? "معطّل" : "كل \(a) ساعة"
                let sB = b == 0 ? "معطّل" : "كل \(b) ساعة"
                changes.append("• \(title): \(sA) ⬅️ \(sB)")
            }
        }
        checkTimer("مؤقت الريستارت الأول", old.restartTimer1Hours, restartTimer1Hours)
        checkTimer("مؤقت الريستارت الثاني", old.restartTimer2Hours, restartTimer2Hours)
        if old.periodicMsgMinutes != periodicMsgMinutes {
            let sA = old.periodicMsgMinutes == 0 ? "معطّل" : "كل \(old.periodicMsgMinutes) دقيقة"
            let sB = periodicMsgMinutes == 0 ? "معطّل" : "كل \(periodicMsgMinutes) دقيقة"
            changes.append("• الرسالة الدورية: \(sA) ⬅️ \(sB)")
        }
        check("نص الرسالة الدورية", old.periodicMsgText, periodicMsgText)
        checkBool("رسالة ترحيب للعيال", old.welcomeBoysEnabled, welcomeBoysEnabled)

        check("اسم السيرفر", old.sessionName, sessionName)
        check("كلمة سر السيرفر", old.serverPass, serverPass)
        check("كلمة سر الأدمن", old.adminPass, adminPass)
        check("الماب (الخريطة)", old.mapName, mapName)
        check("عدد اللاعبين", old.maxPlayers, maxPlayers)
        check("صعوبة السيرفر", old.difficultyOffset, difficultyOffset)
        check("أعلى لفل ديناصور", old.overrideMaxDinoLevel, overrideMaxDinoLevel)
        check("سرعة الترويض", old.taming, taming)
        check("سرعة الموارد", old.harvest, harvest)
        check("صحة الموارد", old.harvestHealth, harvestHealth)
        check("الخبرة (XP)", old.xp, xp)
        check("فاصل التزاوج", old.matingInterval, matingInterval)
        check("تفقيس البيض", old.eggHatch, eggHatch)
        check("نمو الصغار", old.babyMature, babyMature)
        check("أكل الصغار", old.babyFoodConsumption, babyFoodConsumption)
        check("وقت البصمة (Cuddle)", old.babyCuddleInterval, babyCuddleInterval)
        check("قوة البصمة (Imprint)", old.babyImprintScale, babyImprintScale)
        check("سرعة اليوم", old.dayCycleSpeed, dayCycleSpeed)
        check("طول النهار", old.dayTimeSpeed, dayTimeSpeed)
        check("طول الليل", old.nightTimeSpeed, nightTimeSpeed)
        check("جوع اللاعب", old.playerFoodDrain, playerFoodDrain)
        check("عطش اللاعب", old.playerWaterDrain, playerWaterDrain)
        check("جوع الديناصور", old.dinoFoodDrain, dinoFoodDrain)
        check("استهلاك الوقود", old.fuelConsumption, fuelConsumption)
        check("وقت تعفن الأكل", old.spoilTime, spoilTime)
        check("اختفاء الأغراض المرمية", old.itemDecomp, itemDecomp)
        check("اختفاء الجثث", old.corpseDecomp, corpseDecomp)
        check("دم اللاعب", old.pHealth, pHealth)
        check("ستامينا اللاعب", old.pStamina, pStamina)
        check("أكسجين اللاعب", old.pOxygen, pOxygen)
        check("أكل اللاعب", old.pFood, pFood)
        check("ماء اللاعب", old.pWater, pWater)
        check("وزن اللاعب", old.pWeight, pWeight)
        check("دمج اللاعب", old.pMelee, pMelee)
        check("سرعة اللاعب", old.pSpeed, pSpeed)
        check("مناعة اللاعب", old.pFortitude, pFortitude)
        check("تصنيع اللاعب", old.pCrafting, pCrafting)
        check("دم الديناصور", old.dHealth, dHealth)
        check("ستامينا الديناصور", old.dStamina, dStamina)
        check("وزن الديناصور", old.dWeight, dWeight)
        check("دمج الديناصور", old.dMelee, dMelee)
        check("سرعة الديناصور", old.dSpeed, dSpeed)
        checkBool("التصويب (Crosshair)", old.allowCrosshair, allowCrosshair)
        checkBool("موقع اللاعب بالخريطة", old.showMapLoc, showMapLoc)
        checkBool("منظور الشخص الثالث", old.allowThirdPerson, allowThirdPerson)
        checkBool("الطيران بالكهوف", old.allowCaveFly, allowCaveFly)
        checkBool("البناء بالكهوف", old.allowCaveBuild, allowCaveBuild)
        checkBool("نظام القتال PvP", old.pvpEnabled, pvpEnabled)
        checkBool("إصابة الأصدقاء", old.friendlyFire, friendlyFire)
        checkBool("حمل الديناصورات بالطيران", old.allowFlyerCarry, allowFlyerCarry)
        checkBool("نقل الديناصورات", old.allowDinoDownloads, allowDinoDownloads)
        checkBool("نقل الأدوات", old.allowItemDownloads, allowItemDownloads)
        checkBool("نقل الشخصيات", old.allowCharDownloads, allowCharDownloads)
        checkBool("منع تحلل المباني", old.disableStructureDecay, disableStructureDecay)
        checkBool("منع اختفاء الديناصورات", old.disableDinoDecay, disableDinoDecay)
        checkBool("تحديث المودات تلقائياً", old.autoUpdateMods, autoUpdateMods)
        if old.activeMods != activeMods || old.customMods != customMods {
            changes.append("• تم تعديل قائمة المودات المثبتة")
        }
        return changes
    }
}

// MARK: - Store
@MainActor
class ArkStore: ObservableObject {
    @AppStorage("noir_ark_token") var token: String = ""
    @AppStorage("noir_ark_assistants_json") var assistantsJSON: String = "[]"
    @AppStorage("noir_ark_draft_cfg_json") var draftCfgJSON: String = ""
    @AppStorage("noir_ark_saved_cfg_json") var savedCfgJSON: String = ""

    @Published var isLoggedIn = false
    @Published var user: PanelUser?
    @Published var assistants: [AssistantItem] = []
    @Published var status = ServerStatus()
    @Published var logsText = "اضغط تحديث لعرض سجل التعديلات والمزامنة..."
    @Published var toastMessage: String?
    @Published var lastSyncInfo: String = "بانتظار المزامنة..."
    @Published var cloudSynced = false

    @Published var isTransferring = false
    @Published var transferTitle = ""
    @Published var transferRemaining = ""
    @Published var transferProgress: Double = 0.0

    @Published var cfg = ArkConfigSnapshot() {
        didSet { persistDraftLocally() }
    }
    @Published var savedCfg = ArkConfigSnapshot()
    @Published var pendingChanges: [String] = []
    @Published var showConfirmSheet = false

    private var isHydrating = false

    private let session: URLSession = {
        let conf = URLSessionConfiguration.default
        conf.timeoutIntervalForRequest = 6
        conf.requestCachePolicy = .reloadIgnoringLocalCacheData
        return URLSession(configuration: conf)
    }()

    init() {
        isHydrating = true
        if let data = assistantsJSON.data(using: .utf8),
           let decoded = try? JSONDecoder().decode([AssistantItem].self, from: data) {
            assistants = decoded
        }
        if let data = savedCfgJSON.data(using: .utf8),
           let decodedSaved = try? JSONDecoder().decode(ArkConfigSnapshot.self, from: data) {
            savedCfg = decodedSaved
        }
        if let data = draftCfgJSON.data(using: .utf8),
           let decodedDraft = try? JSONDecoder().decode(ArkConfigSnapshot.self, from: data) {
            cfg = decodedDraft
        } else {
            cfg = savedCfg
        }
        isHydrating = false
    }

    private func persistDraftLocally() {
        guard !isHydrating else { return }
        if let data = try? JSONEncoder().encode(cfg),
           let str = String(data: data, encoding: .utf8) {
            draftCfgJSON = str
        }
    }

    private func persistSavedLocally() {
        if let data = try? JSONEncoder().encode(savedCfg),
           let str = String(data: data, encoding: .utf8) {
            savedCfgJSON = str
            draftCfgJSON = str
        }
    }

    var isOwner: Bool { user?.role == "owner" }
    var hasUnsavedChanges: Bool { !cfg.diff(against: savedCfg).isEmpty }

    var canPower: Bool { isOwner || user?.perms.all == true || user?.perms.power == true }
    var canSettings: Bool { isOwner || user?.perms.all == true || user?.perms.settings == true }
    var canMaps: Bool { isOwner || user?.perms.all == true || user?.perms.maps == true }
    var canLogs: Bool { isOwner || user?.perms.all == true || user?.perms.logs == true }

    func haptic() { UIImpactFeedbackGenerator(style: .light).impactOccurred() }

    func showToast(_ msg: String) {
        withAnimation(.easeOut(duration: 0.2)) { toastMessage = msg }
        Task {
            try? await Task.sleep(nanoseconds: 2_600_000_000)
            if toastMessage == msg {
                withAnimation(.easeIn(duration: 0.2)) { toastMessage = nil }
            }
        }
    }

    private func sendToBase(_ baseURL: String, path: String, method: String, body: [String: Any]?) async throws -> Data {
        guard let url = URL(string: baseURL + path) else { throw URLError(.badURL) }
        var req = URLRequest(url: url)
        req.httpMethod = method
        req.setValue("application/json", forHTTPHeaderField: "Content-Type")
        req.setValue(AWS_API_SECRET, forHTTPHeaderField: "x-api-secret")
        if let body { req.httpBody = try JSONSerialization.data(withJSONObject: body) }
        let (data, res) = try await session.data(for: req)
        if let http = res as? HTTPURLResponse, http.statusCode >= 400 {
            throw NSError(domain: "API", code: http.statusCode, userInfo: [NSLocalizedDescriptionKey: "خطأ (\(http.statusCode))"])
        }
        return data
    }

    func request(_ path: String, method: String = "GET", body: [String: Any]? = nil, preferCloud: Bool = true) async throws -> Data {
        let targets = preferCloud ? [SYNC_CLOUD_URL, AWS_DIRECT_URL] : [AWS_DIRECT_URL, SYNC_CLOUD_URL]
        var lastErr: Error = URLError(.cannotConnectToHost)
        for base in targets {
            do {
                let d = try await sendToBase(base, path: path, method: method, body: body)
                if base == SYNC_CLOUD_URL { cloudSynced = true }
                return d
            } catch {
                lastErr = error
            }
        }
        throw lastErr
    }

    func login(code: String) async {
        dismissAppKeyboard()
        let clean = code.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !clean.isEmpty else { return }

        await syncFromServer(silent: true)

        if clean == OWNER_LOGIN_CODE {
            token = clean
            user = PanelUser(name: "المالك (Owner)", role: "owner", perms: UserPerms(all: true))
            isLoggedIn = true
            haptic()
            await refreshStatus()
            return
        }

        if let found = assistants.first(where: { $0.code == clean }) {
            token = clean
            user = PanelUser(name: found.name, role: "assistant", perms: found.perms)
            isLoggedIn = true
            haptic()
            await refreshStatus()
            return
        }

        token = ""
        showToast("رمز الدخول غير صحيح")
    }

    func logout() {
        haptic()
        token = ""
        isLoggedIn = false
        user = nil
    }

    func syncFromServer(silent: Bool = false) async {
        do {
            let data = try await request("/status", preferCloud: true)
            let s = try JSONDecoder().decode(ServerStatus.self, from: data)
            status = s
            cloudSynced = true

            if let remoteAssistants = s.assistants {
                assistants = remoteAssistants
                if let encoded = try? JSONEncoder().encode(assistants),
                   let str = String(data: encoded, encoding: .utf8) {
                    assistantsJSON = str
                }
            }

            let hadDraftChanges = hasUnsavedChanges

            if let remoteState = s.panel_state {
                savedCfg = remoteState
                persistSavedLocally()
                if !hadDraftChanges {
                    isHydrating = true
                    cfg = remoteState
                    isHydrating = false
                }
            } else {
                isHydrating = true
                if let name = s.server, !name.isEmpty {
                    savedCfg.sessionName = name
                    if !hadDraftChanges { cfg.sessionName = name }
                }
                if let map = s.map_name, !map.isEmpty {
                    savedCfg.mapName = map
                    if !hadDraftChanges { cfg.mapName = map }
                }
                let ids = (s.mod_ids ?? "").split(separator: ",").map { $0.trimmingCharacters(in: .whitespaces) }.filter { !$0.isEmpty }
                let catalogIds = Set(MOD_CATALOG.map { $0.id })
                savedCfg.activeMods = Set(ids.filter { catalogIds.contains($0) })
                savedCfg.customMods = ids.filter { !catalogIds.contains($0) }.joined(separator: ",")
                if !hadDraftChanges {
                    cfg.activeMods = savedCfg.activeMods
                    cfg.customMods = savedCfg.customMods
                }
                isHydrating = false
                persistSavedLocally()
            }

            if let entries = s.changelog, !entries.isEmpty {
                logsText = entries.map { e in
                    "[\(e.time ?? "")] \(e.by ?? "مستخدم")\n\(e.summary ?? "")"
                }.joined(separator: "\n------------------\n")
            }

            if let who = s.last_updated_by, !who.isEmpty {
                lastSyncInfo = "آخر تعديل بواسطة: \(who)"
            } else {
                lastSyncInfo = "متزامن سحابياً ✓"
            }
        } catch {
            cloudSynced = false
            lastSyncInfo = "وضع محلي (تم الحفظ على الجهاز)"
            if !silent { showToast("تعذر المزامنة السحابية — تم الإبقاء على المحفوظ") }
        }
    }

    func refreshStatus() async {
        await syncFromServer(silent: false)
    }

    func discardDraftChanges() {
        haptic()
        isHydrating = true
        cfg = savedCfg
        isHydrating = false
        persistSavedLocally()
        showToast("تمت استعادة الإعدادات المفعّلة حالياً")
    }

    func selectMap(_ map: ArkMapItem) {
        haptic()
        cfg.mapName = map.id
        if let reqMod = map.requiredModId {
            var extras = cfg.customMods.split(separator: ",").map { $0.trimmingCharacters(in: .whitespaces) }.filter { !$0.isEmpty }
            if !extras.contains(reqMod) {
                extras.append(reqMod)
                cfg.customMods = extras.joined(separator: ",")
            }
        }
        showToast("تم اختيار \(map.title) — اضغط حفظ وتطبيق بالأسفل")
    }

    func prepareSaveReview() {
        dismissAppKeyboard()
        haptic()
        pendingChanges = cfg.diff(against: savedCfg)
        showConfirmSheet = true
    }

    func power(_ action: String) async {
        haptic()
        showToast("جاري تنفيذ الأمر...")
        do {
            _ = try await request("/power/\(action)", method: "POST", preferCloud: true)
            showToast("تم تنفيذ الأمر بنجاح")
            try? await Task.sleep(nanoseconds: 1_500_000_000)
            await refreshStatus()
        } catch {
            showToast(error.localizedDescription)
        }
    }

    func sendInstantBroadcast(_ message: String) async {
        dismissAppKeyboard()
        let clean = message.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !clean.isEmpty else { return }
        haptic()
        showToast("جاري إرسال الرسالة للسيرفر...")
        do {
            _ = try await request("/rcon", method: "POST", body: ["cmd": "Broadcast \(clean)"], preferCloud: true)
            showToast("وصلت الرسالة داخل السيرفر ✓")
        } catch {
            showToast("تعذر إرسال الرسالة — تأكد من ربط /rcon")
        }
    }

    func fetchLogs() async {
        haptic()
        await syncFromServer(silent: false)
    }

    private func estimateTotalTransferUnits(modsCount: Int) -> Double {
        let mapObj = ASA_MAPS.first(where: { $0.id == cfg.mapName })
        let mapMB = (mapObj?.sizeGB ?? 4.0) * 1024.0
        let modsMB = MOD_CATALOG.filter { cfg.activeMods.contains($0.id) }.reduce(0.0) { $0 + $1.sizeMB }
        return max(120.0, (cfg.mapName != savedCfg.mapName ? mapMB : 0) + modsMB + Double(modsCount) * 15.0)
    }

    func applyAllConfirmed() async {
        showConfirmSheet = false
        haptic()

        let diffList = cfg.diff(against: savedCfg)
        let extra = cfg.customMods.split(separator: ",").map { $0.trimmingCharacters(in: .whitespaces) }.filter { !$0.isEmpty }
        let allMods = Array(cfg.activeMods.union(extra)).joined(separator: ",")

        let mapTitle = ASA_MAPS.first(where: { $0.id == cfg.mapName })?.title ?? cfg.mapName
        let totalUnits = estimateTotalTransferUnits(modsCount: extra.count + cfg.activeMods.count)
        let totalSeconds = 8

        isTransferring = true
        transferTitle = "تحميل وتطبيق \(mapTitle) والمودات"
        transferProgress = 0.03
        transferRemaining = "باقي \(totalSeconds) ث"

        let progressTask = Task { @MainActor in
            for step in 1...totalSeconds {
                if Task.isCancelled || !isTransferring { break }
                try? await Task.sleep(nanoseconds: 1_000_000_000)
                let rem = max(0, totalSeconds - step)
                let ratio = min(0.92, Double(step) / Double(totalSeconds) * 0.92)
                let doneMB = Int(totalUnits * ratio)
                let allMB = Int(totalUnits)
                transferProgress = ratio
                transferRemaining = "باقي \(rem) ث • \(doneMB)/\(allMB) MB"
            }
        }

        var stateDict: [String: Any] = [:]
        if let encodedCfg = try? JSONEncoder().encode(cfg),
           let obj = try? JSONSerialization.jsonObject(with: encodedCfg) as? [String: Any] {
            stateDict = obj
        }

        var assistantsArr: [[String: Any]] = []
        if let encodedAss = try? JSONEncoder().encode(assistants),
           let arr = try? JSONSerialization.jsonObject(with: encodedAss) as? [[String: Any]] {
            assistantsArr = arr
        }

        let actorName = user?.name ?? "المالك (Owner)"
        let payload: [String: Any] = [
            "session_name": cfg.sessionName,
            "server_password": cfg.serverPass,
            "admin_password": cfg.adminPass,
            "map_name": cfg.mapName,
            "max_players": Int(cfg.maxPlayers) ?? 15,
            "mod_ids": allMods,
            "panel_state": stateDict,
            "assistants": assistantsArr,
            "updated_by": actorName,
            "changes_summary": diffList,
            "apply_and_restart": true
        ]

        savedCfg = cfg
        persistSavedLocally()

        do {
            _ = try await request("/apply-all", method: "POST", body: payload, preferCloud: true)
            progressTask.cancel()
            transferProgress = 1.0
            transferRemaining = "مكتمل 100%"
            lastSyncInfo = "آخر تعديل بواسطة: \(actorName)"
            try? await Task.sleep(nanoseconds: 600_000_000)
            isTransferring = false
            showToast("تم الحفظ والمزامنة للجميع ✓")
            await refreshStatus()
        } catch {
            progressTask.cancel()
            isTransferring = false
            showToast("تم الحفظ محلياً — تأكد من ربط KV")
        }
    }

    func saveAssistants() async {
        dismissAppKeyboard()
        if let encoded = try? JSONEncoder().encode(assistants),
           let str = String(data: encoded, encoding: .utf8) {
            assistantsJSON = str
            if let arr = try? JSONSerialization.jsonObject(with: encoded) {
                _ = try? await request("/assistants", method: "POST", body: ["assistants": arr], preferCloud: true)
            }
        }
        showToast("تم حفظ ومزامنة قائمة المساعدين ✓")
    }
}

// MARK: - App Entry
@main
struct NOIRArkApp: App {
    @StateObject private var store = ArkStore()
    @Environment(\.scenePhase) private var scenePhase

    var body: some Scene {
        WindowGroup {
            NavigationStack {
                ZStack(alignment: .top) {
                    LiquidGlassBackground()
                        .onTapGesture { dismissAppKeyboard() }

                    if store.isLoggedIn {
                        MainGlassShell(store: store)
                    } else {
                        LoginGlassView(store: store)
                    }

                    VStack(spacing: 8) {
                        if let msg = store.toastMessage {
                            Text(msg)
                                .font(.footnote.weight(.bold))
                                .foregroundColor(.white)
                                .padding(.horizontal, 18)
                                .padding(.vertical, 10)
                                .background(.ultraThinMaterial, in: Capsule())
                                .overlay(Capsule().stroke(Color.white.opacity(0.35), lineWidth: 1))
                        }

                        if store.isTransferring {
                            TransferProgressBanner(
                                title: store.transferTitle,
                                remainingText: store.transferRemaining,
                                progress: store.transferProgress
                            )
                            .padding(.horizontal, 16)
                        }
                    }
                    .padding(.top, 8)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .toolbar {
                    ToolbarItemGroup(placement: .keyboard) {
                        Spacer()
                        Button("تم") { dismissAppKeyboard() }
                            .font(.headline.bold())
                            .foregroundColor(.white)
                    }
                }
                .toolbar(.hidden, for: .navigationBar)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .sheet(isPresented: $store.showConfirmSheet) {
                ConfirmChangesSheet(store: store)
            }
            .environment(\.layoutDirection, .rightToLeft)
            .preferredColorScheme(.dark)
            .onAppear {
                if !store.token.isEmpty && !store.isLoggedIn {
                    Task { await store.login(code: store.token) }
                }
            }
            .onChange(of: scenePhase) { _, phase in
                if phase == .active && store.isLoggedIn {
                    Task { await store.syncFromServer(silent: true) }
                }
            }
        }
    }
}

// MARK: - Confirm Changes Sheet (Diff Review)
struct ConfirmChangesSheet: View {
    @ObservedObject var store: ArkStore
    var body: some View {
        ZStack {
            LiquidGlassBackground()
            VStack(spacing: 16) {
                HStack {
                    Text("مراجعة التعديلات قبل الحفظ")
                        .font(.title3.weight(.black))
                    Spacer()
                    Button("إلغاء") { store.showConfirmSheet = false }
                        .font(.subheadline.bold())
                        .padding(.horizontal, 14).padding(.vertical, 7)
                        .background(.ultraThinMaterial, in: Capsule())
                }
                .padding(.top, 12)

                ScrollView {
                    VStack(alignment: .leading, spacing: 10) {
                        if store.pendingChanges.isEmpty {
                            Text("لم تقم بتغيير أي قيمة جديدة مقارنة بآخر نسخة محفوظة.")
                                .font(.subheadline)
                                .foregroundColor(.white.opacity(0.8))
                        } else {
                            Text("الاشياء اللي تم تعديلها:")
                                .font(.caption.bold())
                                .foregroundColor(.green)
                            ForEach(store.pendingChanges, id: \.self) { line in
                                Text(line)
                                    .font(.subheadline)
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .padding(10)
                                    .background(Color.white.opacity(0.06), in: RoundedRectangle(cornerRadius: 12))
                            }
                        }
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                }

                Button {
                    Task { await store.applyAllConfirmed() }
                } label: {
                    Text("تأكيد وحفظ ومزامنة للجميع")
                        .font(.headline.bold())
                        .foregroundColor(.black)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 15)
                        .background(.white, in: Capsule())
                }
                .padding(.bottom, 10)
            }
            .padding(.horizontal, 18)
        }
        .presentationDetents([.medium, .large])
        .environment(\.layoutDirection, .rightToLeft)
    }
}

// MARK: - Login Glass View
struct LoginGlassView: View {
    @ObservedObject var store: ArkStore
    @State private var code = ""
    var body: some View {
        VStack {
            Spacer()
            VStack(spacing: 22) {
                ZStack {
                    Circle()
                        .fill(Color.white.opacity(0.08))
                        .frame(width: 82, height: 82)
                    Image(systemName: "shield.lefthalf.filled")
                        .font(.system(size: 40))
                        .foregroundStyle(.white)
                }
                VStack(spacing: 6) {
                    Text("NOIR ARK")
                        .font(.system(size: 32, weight: .black, design: .rounded))
                        .tracking(4)
                    Text("لوحة التحكم الزجاجية السحابية")
                        .font(.subheadline)
                        .foregroundColor(.white.opacity(0.65))
                }
                SecureField("أدخل رمز الدخول", text: $code)
                    .multilineTextAlignment(.center)
                    .glassField()
                Button {
                    Task { await store.login(code: code) }
                } label: {
                    Text("دخول للنظام")
                        .font(.headline.bold())
                        .foregroundColor(.black)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .background(.white, in: Capsule())
                }
            }
            .liquidGlass(radius: 30, padding: 26)
            .padding(22)
            Spacer()
        }
    }
}

// MARK: - Main Floating Liquid Glass Shell
enum ArkTab: String, CaseIterable {
    case home, settings, mods, team
    var title: String {
        switch self {
        case .home: return "الرئيسية"
        case .settings: return "الإعدادات"
        case .mods: return "المودات"
        case .team: return "المساعدين"
        }
    }
    var icon: String {
        switch self {
        case .home: return "cpu"
        case .settings: return "slider.horizontal.3"
        case .mods: return "cube.transparent"
        case .team: return "person.2.badge.key"
        }
    }
}

struct MainGlassShell: View {
    @ObservedObject var store: ArkStore
    @State private var selectedTab: ArkTab = .home
    @Namespace private var tabAnimation

    var visibleTabs: [ArkTab] {
        var tabs: [ArkTab] = [.home]
        if store.canSettings || store.canMaps { tabs.append(.settings) }
        if store.canMaps { tabs.append(.mods) }
        if store.isOwner { tabs.append(.team) }
        return tabs
    }

    var body: some View {
        ZStack(alignment: .bottom) {
            Group {
                switch selectedTab {
                case .home: DashboardGlassView(store: store)
                case .settings: SettingsGlassView(store: store)
                case .mods: ModsGlassView(store: store)
                case .team: TeamGlassView(store: store)
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)

            HStack(spacing: 4) {
                ForEach(visibleTabs, id: \.self) { tab in
                    let active = selectedTab == tab
                    Button {
                        dismissAppKeyboard()
                        store.haptic()
                        withAnimation(.spring(response: 0.32, dampingFraction: 0.78)) {
                            selectedTab = tab
                        }
                    } label: {
                        VStack(spacing: 3) {
                            Image(systemName: tab.icon).font(.system(size: 16, weight: .semibold))
                            Text(tab.title).font(.system(size: 10, weight: .bold))
                        }
                        .foregroundColor(active ? .black : .white.opacity(0.75))
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 9)
                        .background {
                            if active {
                                Capsule()
                                    .fill(Color.white)
                                    .matchedGeometryEffect(id: "ACTIVE_TAB_PILL", in: tabAnimation)
                            }
                        }
                    }
                }
            }
            .padding(6)
            .background(.ultraThinMaterial, in: Capsule())
            .overlay(Capsule().stroke(Color.white.opacity(0.28), lineWidth: 1))
            .shadow(color: .black.opacity(0.55), radius: 18, x: 0, y: 10)
            .padding(.horizontal, 14)
            .padding(.bottom, 4)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

// MARK: - Dashboard Glass View
struct DashboardGlassView: View {
    @ObservedObject var store: ArkStore
    @State private var quickMessage = ""

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 14) {
                HStack {
                    VStack(alignment: .leading, spacing: 3) {
                        Text("NOIR ARK")
                            .font(.system(size: 26, weight: .black, design: .rounded))
                            .tracking(2)
                        Text("\(store.user?.name ?? "") • \(store.lastSyncInfo)")
                            .font(.caption)
                            .foregroundColor(store.cloudSynced ? .green.opacity(0.9) : .yellow.opacity(0.9))
                    }
                    Spacer()
                    HStack(spacing: 8) {
                        Button { Task { await store.refreshStatus() } } label: {
                            Image(systemName: "arrow.clockwise")
                                .font(.subheadline.bold())
                                .padding(10)
                                .background(.ultraThinMaterial, in: Circle())
                                .overlay(Circle().stroke(Color.white.opacity(0.2), lineWidth: 0.8))
                        }
                        Button { store.logout() } label: {
                            Image(systemName: "rectangle.portrait.and.arrow.right")
                                .font(.subheadline.bold())
                                .foregroundColor(.red)
                                .padding(10)
                                .background(.ultraThinMaterial, in: Circle())
                                .overlay(Circle().stroke(Color.red.opacity(0.25), lineWidth: 0.8))
                        }
                    }
                }
                .padding(.top, 4)

                VStack(spacing: 12) {
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text(store.savedCfg.sessionName)
                                .font(.title3.weight(.black))
                            Text(store.savedCfg.mapName.replacingOccurrences(of: "_WP", with: ""))
                                .font(.caption)
                                .foregroundColor(.white.opacity(0.65))
                        }
                        Spacer()
                        HStack(spacing: 7) {
                            Circle()
                                .fill(store.status.isLiveOnline ? Color.green : Color.red)
                                .frame(width: 10, height: 10)
                                .shadow(color: store.status.isLiveOnline ? .green : .red, radius: 6)
                            Text(store.status.isLiveOnline ? "السيرفر شغال" : "السيرفر طافي")
                                .font(.caption.bold())
                                .foregroundColor(store.status.isLiveOnline ? .green : .red)
                        }
                        .padding(.horizontal, 14)
                        .padding(.vertical, 8)
                        .background((store.status.isLiveOnline ? Color.green : Color.red).opacity(0.14), in: Capsule())
                        .overlay(Capsule().stroke((store.status.isLiveOnline ? Color.green : Color.red).opacity(0.35), lineWidth: 0.8))
                    }

                    Divider().background(Color.white.opacity(0.12))

                    HStack(spacing: 10) {
                        StatMiniPill(title: "المؤقت 1", value: store.savedCfg.restartTimer1Hours == 0 ? "معطّل" : "كل \(store.savedCfg.restartTimer1Hours)س")
                        StatMiniPill(title: "المؤقت 2", value: store.savedCfg.restartTimer2Hours == 0 ? "معطّل" : "كل \(store.savedCfg.restartTimer2Hours)س")
                        StatMiniPill(title: "رسالة العيال", value: store.savedCfg.periodicMsgMinutes == 0 ? "معطّل" : "كل \(store.savedCfg.periodicMsgMinutes)د")
                    }
                }
                .liquidGlass()

                VStack(alignment: .leading, spacing: 10) {
                    HStack {
                        Image(systemName: "megaphone.fill").foregroundColor(.cyan)
                        Text("إرسال رسالة فورية داخل السيرفر").font(.headline)
                    }
                    HStack(spacing: 8) {
                        TextField("اكتب رسالة وتطلع للعيال بنص الشاشة...", text: $quickMessage)
                            .glassField()
                        Button {
                            let msg = quickMessage
                            quickMessage = ""
                            Task { await store.sendInstantBroadcast(msg) }
                        } label: {
                            Image(systemName: "paperplane.fill")
                                .font(.subheadline.bold())
                                .foregroundColor(.black)
                                .padding(13)
                                .background(Color.white, in: RoundedRectangle(cornerRadius: 14, style: .continuous))
                        }
                    }
                }
                .liquidGlass()

                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Text("الإعدادات المفعّلة حالياً").font(.headline)
                        Spacer()
                        Text(store.cloudSynced ? "مزامنة سحابية" : "محفوظ على الجهاز").font(.caption2.bold()).foregroundColor(.green)
                    }
                    HStack {
                        Text("دمج اللاعب: \(store.savedCfg.pMelee)x")
                        Spacer()
                        Text("دمج الديناصور: \(store.savedCfg.dMelee)x")
                        Spacer()
                        Text("الترويض: \(store.savedCfg.taming)x")
                        Spacer()
                        Text("الموارد: \(store.savedCfg.harvest)x")
                    }
                    .font(.caption.bold())
                    .foregroundColor(.white.opacity(0.85))
                }.liquidGlass()

                if store.canPower {
                    VStack(alignment: .leading, spacing: 10) {
                        Text("التحكم السريع بالسيرفر").font(.headline)
                        HStack(spacing: 10) {
                            GlassActionButton(title: "تشغيل", icon: "play.fill", tint: .green) { Task { await store.power("start") } }
                            GlassActionButton(title: "ريستارت", icon: "arrow.triangle.2.circlepath", tint: .white) { Task { await store.power("restart") } }
                            GlassActionButton(title: "إيقاف", icon: "stop.fill", tint: .red) { Task { await store.power("stop") } }
                        }
                    }.liquidGlass()
                }

                VStack(alignment: .leading, spacing: 10) {
                    HStack {
                        Text("سجل آخر التعديلات").font(.headline)
                        Spacer()
                        Button("تحديث") { Task { await store.fetchLogs() } }
                            .font(.caption.bold())
                            .padding(.horizontal, 12).padding(.vertical, 6)
                            .background(Color.white.opacity(0.12), in: Capsule())
                    }
                    ScrollView {
                        Text(store.logsText)
                            .font(.caption)
                            .foregroundColor(.white.opacity(0.8))
                            .frame(maxWidth: .infinity, alignment: .leading)
                    }
                    .frame(height: 155)
                    .padding(12)
                    .background(Color.black.opacity(0.55), in: RoundedRectangle(cornerRadius: 16))
                }.liquidGlass()
            }
            .padding(.horizontal, 16)
            .padding(.bottom, 96)
        }
    }
}

struct StatMiniPill: View {
    let title: String
    let value: String
    var body: some View {
        VStack(spacing: 3) {
            Text(title)
                .font(.caption2)
                .foregroundColor(.white.opacity(0.55))
            Text(value)
                .font(.caption.bold())
                .foregroundColor(.white)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 8)
        .background(Color.white.opacity(0.05), in: RoundedRectangle(cornerRadius: 12, style: .continuous))
    }
}

struct GlassActionButton: View {
    let title: String
    let icon: String
    let tint: Color
    let action: () -> Void
    var body: some View {
        Button(action: action) {
            VStack(spacing: 6) {
                Image(systemName: icon).font(.headline)
                Text(title).font(.caption.bold())
            }
            .foregroundColor(tint)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 13)
            .background(tint.opacity(0.14), in: RoundedRectangle(cornerRadius: 16, style: .continuous))
            .overlay(RoundedRectangle(cornerRadius: 16, style: .continuous).stroke(tint.opacity(0.35), lineWidth: 1))
        }
    }
}

// MARK: - Complete INI Settings + Quick Section Jump Bar + Search
struct SettingsGlassView: View {
    @ObservedObject var store: ArkStore
    @State private var searchQuery: String = ""
    @State private var selectedJump: String = "timers"

    private let hourOptions = Array(0...24)
    private let msgMinuteOptions = [0, 10, 15, 20, 30, 45, 60]

    private let jumpSections: [(id: String, title: String)] = [
        ("timers", "المؤقتات والرسائل"),
        ("maps", "المابات"),
        ("identity", "الهوية والصعوبة"),
        ("rates", "الترويض والموارد"),
        ("world", "الوقت والتحلل"),
        ("player", "اللاعب"),
        ("dino", "الديناصور"),
        ("rules", "القوانين")
    ]

    private var q: String {
        searchQuery.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
    }

    private func matches(_ keywords: String) -> Bool {
        q.isEmpty || keywords.lowercased().contains(q)
    }

    private var showStatsSection: Bool {
        store.cfg.showDamageAndStats || !q.isEmpty
    }

    var body: some View {
        ScrollViewReader { proxy in
            ScrollView(showsIndicators: false) {
                VStack(spacing: 16) {
                    HStack {
                        Text("الإعدادات والمابات").font(.title2.weight(.black))
                        Spacer()
                        Button("إخفاء الكيبورد") { dismissAppKeyboard() }
                            .font(.caption.bold())
                            .padding(.horizontal, 12).padding(.vertical, 6)
                            .background(Color.white.opacity(0.12), in: Capsule())
                    }
                    .padding(.top, 4)

                    // Instant Search Bar
                    HStack(spacing: 10) {
                        Image(systemName: "magnifyingglass")
                            .foregroundColor(.white.opacity(0.6))
                        TextField("ابحث في إعدادات INI (دمج، اللاعب، الديناصور، مؤقت...)", text: $searchQuery)
                            .font(.subheadline)
                        if !searchQuery.isEmpty {
                            Button {
                                searchQuery = ""
                                dismissAppKeyboard()
                            } label: {
                                Image(systemName: "xmark.circle.fill")
                                    .foregroundColor(.white.opacity(0.6))
                            }
                        }
                    }
                    .glassField()

                    // Quick Jump Bar (اللاعب / الديناصور / المؤقتات / الخ)
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 8) {
                            ForEach(jumpSections, id: \.id) { sec in
                                let active = selectedJump == sec.id
                                Button {
                                    store.haptic()
                                    selectedJump = sec.id
                                    withAnimation(.easeInOut(duration: 0.35)) {
                                        proxy.scrollTo(sec.id, anchor: .top)
                                    }
                                } label: {
                                    Text(sec.title)
                                        .font(.caption.bold())
                                        .foregroundColor(active ? .black : .white.opacity(0.85))
                                        .padding(.horizontal, 14)
                                        .padding(.vertical, 8)
                                        .background(active ? Color.white : Color.white.opacity(0.08), in: Capsule())
                                        .overlay(
                                            Capsule().stroke(Color.white.opacity(active ? 0.0 : 0.18), lineWidth: 0.8)
                                        )
                                }
                            }
                        }
                        .padding(.vertical, 2)
                    }

                    // Save Status & Damage/Stats Visibility Switch
                    VStack(spacing: 10) {
                        HStack {
                            VStack(alignment: .leading, spacing: 2) {
                                Text(store.hasUnsavedChanges ? "لديك تعديلات جديدة بانتظار الحفظ" : "جميع الإعدادات محفوظة ✓")
                                    .font(.caption.bold())
                                    .foregroundColor(store.hasUnsavedChanges ? .yellow : .green)
                                Text(store.lastSyncInfo)
                                    .font(.caption2)
                                    .foregroundColor(.white.opacity(0.65))
                            }
                            Spacer()
                            if store.hasUnsavedChanges {
                                Button("تراجع") { store.discardDraftChanges() }
                                    .font(.caption2.bold())
                                    .foregroundColor(.red)
                                    .padding(.horizontal, 10).padding(.vertical, 5)
                                    .background(Color.red.opacity(0.15), in: Capsule())
                            }
                        }

                        Divider().background(Color.white.opacity(0.12))

                        Toggle("إظهار إعدادات الدمج والإحصائيات (Melee / Stats)", isOn: $store.cfg.showDamageAndStats)
                            .font(.caption.bold())
                            .tint(.cyan)
                    }
                    .liquidGlass(radius: 18, padding: 12)

                    // 1. Timers & Server Broadcasts
                    if matches("مؤقت ريستارت عد تنازلي 20 رسالة دورية 15 20 العيال ترحيب") {
                        VStack(alignment: .leading, spacing: 12) {
                            HStack {
                                Image(systemName: "timer").foregroundColor(.cyan)
                                Text("مؤقتات الريستارت والرسائل داخل السيرفر").font(.headline)
                            }

                            HStack {
                                Text("مؤقت الريستارت الأول").font(.subheadline).foregroundColor(.white.opacity(0.85))
                                Spacer()
                                Picker("", selection: $store.cfg.restartTimer1Hours) {
                                    ForEach(hourOptions, id: \.self) { h in
                                        Text(h == 0 ? "معطّل" : "كل \(h) ساعة").tag(h)
                                    }
                                }
                                .tint(.white)
                            }
                            .glassField()

                            HStack {
                                Text("مؤقت الريستارت الثاني").font(.subheadline).foregroundColor(.white.opacity(0.85))
                                Spacer()
                                Picker("", selection: $store.cfg.restartTimer2Hours) {
                                    ForEach(hourOptions, id: \.self) { h in
                                        Text(h == 0 ? "معطّل" : "كل \(h) ساعة").tag(h)
                                    }
                                }
                                .tint(.white)
                            }
                            .glassField()

                            HStack {
                                Text("إرسال رسالة دورية كل").font(.subheadline).foregroundColor(.white.opacity(0.85))
                                Spacer()
                                Picker("", selection: $store.cfg.periodicMsgMinutes) {
                                    ForEach(msgMinuteOptions, id: \.self) { m in
                                        Text(m == 0 ? "معطّل" : "كل \(m) دقيقة").tag(m)
                                    }
                                }
                                .tint(.white)
                            }
                            .glassField()

                            GlassInputRow(label: "نص الرسالة الدورية", text: $store.cfg.periodicMsgText)

                            Toggle("إرسال ترحيب للعيال عند دخول السيرفر", isOn: $store.cfg.welcomeBoysEnabled)
                                .tint(.green)
                        }
                        .id("timers")
                        .liquidGlass()
                    }

                    // 2. Maps Carousel
                    if matches("ماب خريطة map island scorched aberration extinction ragnarok valguero") {
                        VStack(alignment: .leading, spacing: 10) {
                            Text("اختيار الماب (المابات المدعومة فقط)").font(.headline)
                            Text("اختر الماب المناسب — لن يتم تطبيقه حتى تضغط زر الحفظ بالأسفل").font(.caption).foregroundColor(.white.opacity(0.6))

                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: 12) {
                                    ForEach(ASA_MAPS) { map in
                                        let isSelected = store.cfg.mapName == map.id
                                        let isActiveOnServer = store.savedCfg.mapName == map.id
                                        Button {
                                            store.selectMap(map)
                                        } label: {
                                            ZStack(alignment: .bottomLeading) {
                                                LinearGradient(colors: map.colors, startPoint: .topLeading, endPoint: .bottomTrailing)
                                                AsyncImage(url: URL(string: map.imageUrl)) { img in
                                                    img.resizable().scaledToFill()
                                                } placeholder: {
                                                    Color.clear
                                                }
                                                LinearGradient(colors: [.clear, .black.opacity(0.85)], startPoint: .top, endPoint: .bottom)

                                                VStack(alignment: .leading, spacing: 4) {
                                                    HStack {
                                                        if isActiveOnServer {
                                                            Text("مفعّل حالياً")
                                                                .font(.caption2.bold())
                                                                .foregroundColor(.white)
                                                                .padding(.horizontal, 8).padding(.vertical, 4)
                                                                .background(Color.green.opacity(0.75), in: Capsule())
                                                        }
                                                        Spacer()
                                                        if isSelected {
                                                            Text("مختار ✓")
                                                                .font(.caption2.bold())
                                                                .foregroundColor(.black)
                                                                .padding(.horizontal, 10).padding(.vertical, 4)
                                                                .background(.white, in: Capsule())
                                                        }
                                                    }
                                                    Spacer()
                                                    Text(map.title)
                                                        .font(.title3.weight(.black))
                                                        .foregroundColor(.white)
                                                    Text(map.subtitle)
                                                        .font(.caption2)
                                                        .foregroundColor(.white.opacity(0.8))
                                                        .lineLimit(1)
                                                }
                                                .padding(14)
                                            }
                                            .frame(width: 245, height: 145)
                                            .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
                                            .overlay(
                                                RoundedRectangle(cornerRadius: 20, style: .continuous)
                                                    .stroke(isSelected ? Color.green : Color.white.opacity(0.22), lineWidth: isSelected ? 2.5 : 1)
                                            )
                                        }
                                    }
                                }
                                .padding(.vertical, 4)
                            }
                        }
                        .id("maps")
                        .liquidGlass()
                    }

                    // 3. Identity & Difficulty (INI)
                    if matches("اسم السيرفر كلمة سر اللاعبين الأدمن لاعبين صعوبة العالم لفل ديناصور بري") {
                        VStack(alignment: .leading, spacing: 10) {
                            Text("الهوية والصعوبة (INI)").font(.headline)
                            if matches("اسم السيرفر") { GlassInputRow(label: "اسم السيرفر", text: $store.cfg.sessionName) }
                            if matches("كلمة سر اللاعبين") { GlassInputRow(label: "كلمة سر اللاعبين (فارغ = عام)", text: $store.cfg.serverPass) }
                            if matches("كلمة سر الأدمن") { GlassInputRow(label: "كلمة سر الأدمن", text: $store.cfg.adminPass) }
                            if matches("الحد الأقصى للاعبين") { GlassInputRow(label: "الحد الأقصى للاعبين", text: $store.cfg.maxPlayers, numeric: true) }
                            if matches("صعوبة العالم") { GlassInputRow(label: "صعوبة العالم (DifficultyOffset)", text: $store.cfg.difficultyOffset, numeric: true) }
                            if matches("أعلى لفل ديناصور بري") { GlassInputRow(label: "أعلى لفل ديناصور بري", text: $store.cfg.overrideMaxDinoLevel, numeric: true) }
                        }
                        .id("identity")
                        .liquidGlass()
                    }

                    // 4. Rates & Breeding (INI)
                    if matches("سرعة الترويض تجميع الموارد صحة الموارد الخبرة فاصل التزاوج تفقيس البيض نمو الصغار البصمة") {
                        VStack(alignment: .leading, spacing: 10) {
                            Text("سرعات الترويض والموارد والتفريخ (INI)").font(.headline)
                            if matches("سرعة الترويض") { GlassInputRow(label: "سرعة الترويض (Taming)", text: $store.cfg.taming, numeric: true) }
                            if matches("تجميع الموارد") { GlassInputRow(label: "تجميع الموارد (Harvest)", text: $store.cfg.harvest, numeric: true) }
                            if matches("صحة الموارد") { GlassInputRow(label: "صحة الموارد (Harvest Health)", text: $store.cfg.harvestHealth, numeric: true) }
                            if matches("الخبرة xp") { GlassInputRow(label: "الخبرة (XP)", text: $store.cfg.xp, numeric: true) }
                            if matches("فاصل التزاوج") { GlassInputRow(label: "فاصل التزاوج (Mating Interval)", text: $store.cfg.matingInterval, numeric: true) }
                            if matches("سرعة تفقيس البيض") { GlassInputRow(label: "سرعة تفقيس البيض (Egg Hatch)", text: $store.cfg.eggHatch, numeric: true) }
                            if matches("سرعة نمو الصغار") { GlassInputRow(label: "سرعة نمو الصغار (Baby Mature)", text: $store.cfg.babyMature, numeric: true) }
                            if matches("استهلاك أكل الصغار") { GlassInputRow(label: "استهلاك أكل الصغار", text: $store.cfg.babyFoodConsumption, numeric: true) }
                            if matches("وقت طلب البصمة") { GlassInputRow(label: "وقت طلب البصمة (Cuddle)", text: $store.cfg.babyCuddleInterval, numeric: true) }
                            if matches("قوة البصمة") { GlassInputRow(label: "قوة البصمة (Imprint Scale)", text: $store.cfg.babyImprintScale, numeric: true) }
                        }
                        .id("rates")
                        .liquidGlass()
                    }

                    // 5. World, Survival & Decay (INI)
                    if matches("سرعة دورة اليوم طول النهار الليل جوع عطش الوقود تعفن الأكل الأغراض الجثث") {
                        VStack(alignment: .leading, spacing: 10) {
                            Text("الوقت والبقاء والتحلل (INI)").font(.headline)
                            if matches("سرعة دورة اليوم") { GlassInputRow(label: "سرعة دورة اليوم", text: $store.cfg.dayCycleSpeed, numeric: true) }
                            if matches("طول النهار") { GlassInputRow(label: "طول النهار", text: $store.cfg.dayTimeSpeed, numeric: true) }
                            if matches("طول الليل") { GlassInputRow(label: "طول الليل", text: $store.cfg.nightTimeSpeed, numeric: true) }
                            if matches("جوع اللاعب") { GlassInputRow(label: "جوع اللاعب", text: $store.cfg.playerFoodDrain, numeric: true) }
                            if matches("عطش اللاعب") { GlassInputRow(label: "عطش اللاعب", text: $store.cfg.playerWaterDrain, numeric: true) }
                            if matches("جوع الديناصور") { GlassInputRow(label: "جوع الديناصور", text: $store.cfg.dinoFoodDrain, numeric: true) }
                            if matches("استهلاك الوقود") { GlassInputRow(label: "استهلاك الوقود", text: $store.cfg.fuelConsumption, numeric: true) }
                            if matches("وقت تعفن الأكل") { GlassInputRow(label: "وقت تعفن الأكل", text: $store.cfg.spoilTime, numeric: true) }
                            if matches("اختفاء الأغراض المرمية") { GlassInputRow(label: "اختفاء الأغراض المرمية", text: $store.cfg.itemDecomp, numeric: true) }
                            if matches("اختفاء الجثث") { GlassInputRow(label: "اختفاء الجثث", text: $store.cfg.corpseDecomp, numeric: true) }
                        }
                        .id("world")
                        .liquidGlass()
                    }

                    // 6. Player Stats Per Level (Game.ini)
                    if showStatsSection && matches("نقاط اللاعب دم ستامينا أكسجين أكل ماء وزن دمج سرعة مناعة تصنيع") {
                        VStack(alignment: .leading, spacing: 10) {
                            HStack {
                                Image(systemName: "person.fill").foregroundColor(.cyan)
                                Text("نقاط اللاعب لكل لفل (Game.ini)").font(.headline)
                            }
                            if matches("دم اللاعب health") { GlassInputRow(label: "دم اللاعب (Health)", text: $store.cfg.pHealth, numeric: true) }
                            if matches("ستامينا اللاعب stamina") { GlassInputRow(label: "ستامينا اللاعب (Stamina)", text: $store.cfg.pStamina, numeric: true) }
                            if matches("أكسجين اللاعب oxygen") { GlassInputRow(label: "أكسجين اللاعب (Oxygen)", text: $store.cfg.pOxygen, numeric: true) }
                            if matches("أكل اللاعب food") { GlassInputRow(label: "أكل اللاعب (Food)", text: $store.cfg.pFood, numeric: true) }
                            if matches("ماء اللاعب water") { GlassInputRow(label: "ماء اللاعب (Water)", text: $store.cfg.pWater, numeric: true) }
                            if matches("وزن اللاعب weight") { GlassInputRow(label: "وزن اللاعب (Weight)", text: $store.cfg.pWeight, numeric: true) }
                            if matches("دمج اللاعب melee damage") { GlassInputRow(label: "دمج اللاعب (Melee)", text: $store.cfg.pMelee, numeric: true) }
                            if matches("سرعة اللاعب speed") { GlassInputRow(label: "سرعة اللاعب (Speed)", text: $store.cfg.pSpeed, numeric: true) }
                            if matches("مناعة اللاعب fortitude") { GlassInputRow(label: "مناعة اللاعب (Fortitude)", text: $store.cfg.pFortitude, numeric: true) }
                            if matches("سرعة التصنيع crafting") { GlassInputRow(label: "سرعة التصنيع (Crafting)", text: $store.cfg.pCrafting, numeric: true) }
                        }
                        .id("player")
                        .liquidGlass()
                    }

                    // 7. Dino Stats Per Level (Game.ini)
                    if showStatsSection && matches("نقاط الديناصور دم ستامينا وزن دمج سرعة") {
                        VStack(alignment: .leading, spacing: 10) {
                            HStack {
                                Image(systemName: "pawprint.fill").foregroundColor(.green)
                                Text("نقاط الديناصور المروّض لكل لفل (Game.ini)").font(.headline)
                            }
                            if matches("دم الديناصور health") { GlassInputRow(label: "دم الديناصور", text: $store.cfg.dHealth, numeric: true) }
                            if matches("ستامينا الديناصور stamina") { GlassInputRow(label: "ستامينا الديناصور", text: $store.cfg.dStamina, numeric: true) }
                            if matches("وزن الديناصور weight") { GlassInputRow(label: "وزن الديناصور", text: $store.cfg.dWeight, numeric: true) }
                            if matches("دمج الديناصور melee damage") { GlassInputRow(label: "دمج الديناصور", text: $store.cfg.dMelee, numeric: true) }
                            if matches("سرعة الديناصور speed") { GlassInputRow(label: "سرعة الديناصور", text: $store.cfg.dSpeed, numeric: true) }
                        }
                        .id("dino")
                        .liquidGlass()
                    }

                    // 8. Server Rules (INI)
                    if matches("قوانين السيرفر التصويب الخريطة منظور الشخص الثالث الكهوف الطيران البناء pvp نقل تحلل المودات") {
                        VStack(alignment: .leading, spacing: 10) {
                            Text("جميع قوانين السيرفر (INI)").font(.headline)
                            if matches("التصويب crosshair") { Toggle("التصويب (Crosshair)", isOn: $store.cfg.allowCrosshair).tint(.green) }
                            if matches("موقع اللاعب على الخريطة") { Toggle("موقع اللاعب على الخريطة", isOn: $store.cfg.showMapLoc).tint(.green) }
                            if matches("منظور الشخص الثالث") { Toggle("منظور الشخص الثالث", isOn: $store.cfg.allowThirdPerson).tint(.green) }
                            if matches("الطيران داخل الكهوف") { Toggle("الطيران داخل الكهوف", isOn: $store.cfg.allowCaveFly).tint(.green) }
                            if matches("البناء داخل الكهوف") { Toggle("البناء داخل الكهوف", isOn: $store.cfg.allowCaveBuild).tint(.green) }
                            if matches("حمل الديناصورات بالطيران") { Toggle("حمل الديناصورات بالطيران", isOn: $store.cfg.allowFlyerCarry).tint(.green) }
                            if matches("تفعيل القتال pvp") { Toggle("تفعيل القتال (PvP)", isOn: $store.cfg.pvpEnabled).tint(.red) }
                            if matches("إصابة الأصدقاء friendly fire") { Toggle("إصابة الأصدقاء (Friendly Fire)", isOn: $store.cfg.friendlyFire).tint(.red) }
                            if matches("السماح بنقل الديناصورات") { Toggle("السماح بنقل الديناصورات", isOn: $store.cfg.allowDinoDownloads).tint(.green) }
                            if matches("السماح بنقل الأدوات") { Toggle("السماح بنقل الأدوات", isOn: $store.cfg.allowItemDownloads).tint(.green) }
                            if matches("السماح بنقل الشخصيات") { Toggle("السماح بنقل الشخصيات", isOn: $store.cfg.allowCharDownloads).tint(.green) }
                            if matches("منع تحلل المباني decay") { Toggle("منع تحلل المباني (No Decay)", isOn: $store.cfg.disableStructureDecay).tint(.green) }
                            if matches("منع اختفاء الديناصورات") { Toggle("منع اختفاء الديناصورات", isOn: $store.cfg.disableDinoDecay).tint(.green) }
                            if matches("تحديث المودات تلقائياً") { Toggle("تحديث المودات تلقائياً", isOn: $store.cfg.autoUpdateMods).tint(.green) }
                        }
                        .id("rules")
                        .liquidGlass()
                    }

                    Button {
                        store.prepareSaveReview()
                    } label: {
                        Text("مراجعة التعديلات وحفظها ومزامنتها")
                            .font(.headline.bold())
                            .foregroundColor(.black)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 16)
                            .background(.white, in: Capsule())
                    }
                }
                .padding(.horizontal, 16)
                .padding(.bottom, 98)
            }
        }
    }
}

struct GlassInputRow: View {
    let label: String
    @Binding var text: String
    var numeric: Bool = false
    var body: some View {
        HStack {
            Text(label).font(.subheadline).foregroundColor(.white.opacity(0.82)).lineLimit(2)
            Spacer()
            TextField("", text: $text)
                .keyboardType(numeric ? .decimalPad : .default)
                .multilineTextAlignment(.leading)
                .frame(width: numeric ? 85 : 145)
        }
        .glassField()
    }
}

// MARK: - Mods Glass View
struct ModsGlassView: View {
    @ObservedObject var store: ArkStore
    @State private var selectedMod: ModItem?
    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 14) {
                Text("مكتبة المودات")
                    .font(.title2.weight(.black))
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.top, 4)

                ForEach(MOD_CATALOG) { mod in
                    VStack(alignment: .leading, spacing: 10) {
                        AsyncImage(url: URL(string: mod.images.first ?? "")) { img in
                            img.resizable().scaledToFill()
                        } placeholder: {
                            Color.white.opacity(0.06)
                        }
                        .frame(height: 145).clipped().cornerRadius(16)

                        HStack {
                            VStack(alignment: .leading, spacing: 3) {
                                Text(mod.name).font(.headline)
                                Text("ID: \(mod.id) • الحجم: \(mod.size)").font(.caption).foregroundColor(.white.opacity(0.6))
                            }
                            Spacer()
                            Toggle("", isOn: Binding(
                                get: { store.cfg.activeMods.contains(mod.id) },
                                set: { on in
                                    store.haptic()
                                    if on { store.cfg.activeMods.insert(mod.id) } else { store.cfg.activeMods.remove(mod.id) }
                                }
                            )).labelsHidden().tint(.green)
                        }
                        Text(mod.desc).font(.caption).foregroundColor(.white.opacity(0.75))
                        HStack(spacing: 8) {
                            Button("صور المود (\(mod.images.count))") { selectedMod = mod }
                                .font(.caption.bold()).padding(.horizontal, 14).padding(.vertical, 8)
                                .background(Color.white.opacity(0.12), in: Capsule())
                            if let url = URL(string: "https://www.curseforge.com/ark-survival-ascended/search?search=\(mod.name.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? "")") {
                                Link("CurseForge ↗", destination: url)
                                    .font(.caption.bold()).padding(.horizontal, 14).padding(.vertical, 8)
                                    .background(Color.white.opacity(0.12), in: Capsule())
                            }
                        }
                    }.liquidGlass()
                }

                VStack(alignment: .leading, spacing: 10) {
                    Text("أرقام مودات إضافية (مفصولة بفاصلة)").font(.caption).foregroundColor(.white.opacity(0.65))
                    TextField("929110,930170", text: $store.cfg.customMods).glassField()
                    Button("مراجعة التعديلات وتثبيت المودات") {
                        store.prepareSaveReview()
                    }
                    .font(.headline.bold()).foregroundColor(.black).frame(maxWidth: .infinity).padding(.vertical, 15)
                    .background(.white, in: Capsule())
                }.liquidGlass()
            }
            .padding(.horizontal, 16)
            .padding(.bottom, 98)
        }
        .sheet(item: $selectedMod) { mod in
            ZStack {
                LiquidGlassBackground()
                ScrollView {
                    VStack(spacing: 14) {
                        HStack {
                            Text(mod.name).font(.headline)
                            Spacer()
                            Button("إغلاق") { selectedMod = nil }
                                .padding(.horizontal, 14).padding(.vertical, 7)
                                .background(.ultraThinMaterial, in: Capsule())
                        }
                        ForEach(mod.images, id: \.self) { url in
                            AsyncImage(url: URL(string: url)) { img in
                                img.resizable().scaledToFit().cornerRadius(16)
                            } placeholder: { ProgressView() }
                        }
                    }.padding()
                }
            }
        }
    }
}

// MARK: - Team Glass View
struct TeamGlassView: View {
    @ObservedObject var store: ArkStore
    @State private var name = ""
    @State private var code = ""
    @State private var pAll = false
    @State private var pPower = true
    @State private var pSettings = false
    @State private var pMaps = false
    @State private var pLogs = true

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 16) {
                Text("إدارة المساعدين")
                    .font(.title2.weight(.black))
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.top, 4)

                VStack(alignment: .leading, spacing: 12) {
                    Text("إضافة رمز مساعد جديد").font(.headline)
                    TextField("اسم المساعد", text: $name).glassField()
                    HStack(spacing: 8) {
                        TextField("رمز الدخول", text: $code).glassField()
                        Button("توليد") {
                            store.haptic()
                            code = "ARK\(Int.random(in: 1000...9999))"
                        }
                        .font(.caption.bold())
                        .padding(.horizontal, 16).padding(.vertical, 13)
                        .background(Color.white.opacity(0.14), in: RoundedRectangle(cornerRadius: 14))
                    }
                    Toggle("السماح بالكل (صلاحية كاملة)", isOn: $pAll).tint(.green)
                    if !pAll {
                        Toggle("تشغيل وإيقاف السيرفر", isOn: $pPower).tint(.green)
                        Toggle("تعديل الإعدادات والسرعات", isOn: $pSettings).tint(.green)
                        Toggle("تغيير المابات والمودات", isOn: $pMaps).tint(.green)
                        Toggle("مشاهدة السجل (Logs)", isOn: $pLogs).tint(.green)
                    }
                    Button("حفظ ومزامنة رمز المساعد") {
                        guard !name.isEmpty, !code.isEmpty else { return }
                        store.haptic()
                        let item = AssistantItem(name: name, code: code, perms: UserPerms(all: pAll, power: pPower, settings: pSettings, maps: pMaps, logs: pLogs))
                        store.assistants.append(item)
                        name = ""; code = ""
                        Task { await store.saveAssistants() }
                    }
                    .font(.headline.bold()).foregroundColor(.black).frame(maxWidth: .infinity).padding(.vertical, 14)
                    .background(.white, in: Capsule())
                }.liquidGlass()

                VStack(alignment: .leading, spacing: 10) {
                    Text("المساعدون الحاليون").font(.headline)
                    if store.assistants.isEmpty {
                        Text("لا يوجد مساعدون مسجلون حالياً.").font(.caption).foregroundColor(.white.opacity(0.6))
                    } else {
                        ForEach(store.assistants) { a in
                            HStack {
                                VStack(alignment: .leading, spacing: 3) {
                                    Text(a.name).font(.headline)
                                    Text("الرمز: \(a.code) • \(a.perms.all == true ? "صلاحية كاملة" : "صلاحيات مخصصة")")
                                        .font(.caption).foregroundColor(.white.opacity(0.6))
                                }
                                Spacer()
                                Button("حذف") {
                                    store.haptic()
                                    store.assistants.removeAll { $0.code == a.code }
                                    Task { await store.saveAssistants() }
                                }
                                .font(.caption.bold()).foregroundColor(.red)
                                .padding(.horizontal, 12).padding(.vertical, 7)
                                .background(Color.red.opacity(0.16), in: Capsule())
                            }
                            .padding(12)
                            .background(Color.white.opacity(0.05), in: RoundedRectangle(cornerRadius: 14))
                        }
                    }
                }.liquidGlass()
            }
            .padding(.horizontal, 16)
            .padding(.bottom, 98)
        }
    }
}
