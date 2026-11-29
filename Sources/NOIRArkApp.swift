import SwiftUI

// MARK: - API & Models
let WORKER_URL = "https://noir-ark-api.mkdos101.workers.dev"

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

struct AuthResponse: Codable {
    var ok: Bool?
    var user: PanelUser?
    var assistants: [AssistantItem]?
    var error: String?
}

struct ServerStatus: Codable {
    var server: String?
    var map_name: String?
    var mod_ids: String?
    var online: Bool?
    var ram_used_gb: Double?
    var ram_total_gb: Double?
    var cpu_percent: Double?
}

struct LogsResponse: Codable {
    var logs: String?
}

struct ModItem: Identifiable {
    let id: String
    let name: String
    let size: String
    let desc: String
    let images: [String]
}

let ALL_MAPS: [(id: String, name: String)] = [
    ("TheIsland_WP", "The Island (الجزيرة)"),
    ("ScorchedEarth_WP", "Scorched Earth (الصحراء)"),
    ("TheCenter_WP", "The Center (السنتر)"),
    ("Aberration_WP", "Aberration (أبيريشن)"),
    ("Extinction_WP", "Extinction (إكستنكشن)"),
    ("Astraeos_WP", "Astraeos (أسترايوس)"),
    ("Ragnarok_WP", "Ragnarok (راجناروك)"),
    ("Valguero_WP", "Valguero (فالغيرو)"),
    ("CrystalIsles_WP", "Crystal Isles (جزر الكريستال)"),
    ("Fjordur_WP", "Fjordur (فيوردور)"),
    ("LostIsland_WP", "Lost Island (الجزيرة المفقودة)"),
    ("Genesis_WP", "Genesis Part 1"),
    ("Gen2_WP", "Genesis Part 2"),
    ("Svartalfheim_WP", "Svartalfheim (مود 962796)"),
    ("BobsMissions_WP", "Club ARK (Bobs Missions)")
]

let MOD_CATALOG: [ModItem] = [
    ModItem(id: "929110", name: "Super Spyglass Plus", size: "18.4 MB", desc: "منظار مطوّر يكشف نقاط الديناصور ومستواه وألوانه بدقة قبل الترويض.", images: ["https://media.forgecdn.net/attachments/746/105/sp1.png", "https://media.forgecdn.net/attachments/746/106/sp2.png"]),
    ModItem(id: "930170", name: "Automated Ark (AA)", size: "146.2 MB", desc: "أتمتة كاملة للمخازن وفرز الموارد وتجميع البيض داخل القاعدة.", images: ["https://media.forgecdn.net/attachments/748/824/aa1.jpg", "https://media.forgecdn.net/attachments/748/825/aa2.jpg"]),
    ModItem(id: "928597", name: "Utilities Plus", size: "12.1 MB", desc: "أدوات لا نهائية قابلة لإعادة الاستخدام (منظار، مظلة، خطاف، كرات صيد).", images: ["https://media.forgecdn.net/attachments/744/912/up1.png"]),
    ModItem(id: "933099", name: "Dino Depot", size: "43.8 MB", desc: "بديل مطور لكرات الكرايو لحفظ الديناصورات وتفريخ البيض وتجميع الموارد.", images: ["https://media.forgecdn.net/attachments/755/310/dd1.png"]),
    ModItem(id: "928793", name: "Awesome Teleporters!", size: "35.6 MB", desc: "بوابات انتقال فورية بين القواعد مع جهاز استرجاع الديناصورات والجثث.", images: ["https://media.forgecdn.net/attachments/745/401/at1.jpg"]),
    ModItem(id: "928621", name: "Der Dino Finder", size: "9.3 MB", desc: "رادار متقدم يبحث في الخريطة ويحدد موقع ومستوى أي ديناصور.", images: ["https://media.forgecdn.net/attachments/745/112/df1.png"]),
    ModItem(id: "936457", name: "TG Stacking 10000-90", size: "6.8 MB", desc: "يرفع سعة تخزين الموارد إلى 10,000 قطعة ويخفف وزنها بنسبة 90%.", images: ["https://media.forgecdn.net/attachments/762/510/tg1.png"]),
    ModItem(id: "932365", name: "Custom Dino Levels", size: "4.2 MB", desc: "يرفع احتمالية ظهور الديناصورات البرية بمستويات عالية (130-150).", images: ["https://media.forgecdn.net/attachments/753/880/cdl1.png"])
]

// MARK: - Liquid Glass Design System
struct LiquidGlassBackground: View {
    var body: some View {
        ZStack {
            Color(red: 0.03, green: 0.03, blue: 0.05).ignoresSafeArea()
            Circle()
                .fill(Color.white.opacity(0.10))
                .frame(width: 340, height: 340)
                .blur(radius: 100)
                .offset(x: -110, y: -260)
            Circle()
                .fill(Color.cyan.opacity(0.08))
                .frame(width: 300, height: 300)
                .blur(radius: 110)
                .offset(x: 130, y: 120)
            Circle()
                .fill(Color.white.opacity(0.06))
                .frame(width: 260, height: 260)
                .blur(radius: 90)
                .offset(x: -90, y: 320)
        }
        .ignoresSafeArea()
    }
}

struct LiquidGlassCard: ViewModifier {
    var radius: CGFloat = 26
    var padding: CGFloat = 16
    func body(content: Content) -> some View {
        content
            .padding(padding)
            .background(
                ZStack {
                    RoundedRectangle(cornerRadius: radius, style: .continuous)
                        .fill(.ultraThinMaterial)
                    RoundedRectangle(cornerRadius: radius, style: .continuous)
                        .fill(
                            LinearGradient(
                                colors: [Color.white.opacity(0.14), Color.white.opacity(0.02), Color.clear],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                }
            )
            .overlay(
                RoundedRectangle(cornerRadius: radius, style: .continuous)
                    .stroke(
                        LinearGradient(
                            colors: [Color.white.opacity(0.45), Color.white.opacity(0.08), Color.white.opacity(0.22)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        ),
                        lineWidth: 1
                    )
            )
            .shadow(color: Color.black.opacity(0.45), radius: 22, x: 0, y: 12)
    }
}

struct LiquidGlassField: ViewModifier {
    func body(content: Content) -> some View {
        content
            .padding(.horizontal, 14)
            .padding(.vertical, 12)
            .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .stroke(Color.white.opacity(0.18), lineWidth: 0.9)
            )
    }
}

extension View {
    func liquidGlass(radius: CGFloat = 26, padding: CGFloat = 16) -> some View {
        modifier(LiquidGlassCard(radius: radius, padding: padding))
    }
    func glassField() -> some View {
        modifier(LiquidGlassField())
    }
}

// MARK: - Store
@MainActor
class ArkStore: ObservableObject {
    @AppStorage("noir_ark_token") var token: String = ""
    @Published var isLoggedIn = false
    @Published var user: PanelUser?
    @Published var assistants: [AssistantItem] = []
    @Published var status = ServerStatus()
    @Published var logsText = "اضغط تحديث لعرض سجل السيرفر الحي..."
    @Published var toastMessage: String?
    @Published var isLoading = false

    @Published var sessionName = "NOIR ARK"
    @Published var serverPass = ""
    @Published var adminPass = "Admin1234"
    @Published var mapName = "TheIsland_WP"
    @Published var maxPlayers = "15"
    @Published var taming = "5"
    @Published var harvest = "3"
    @Published var xp = "3"
    @Published var hatch = "15"
    @Published var mature = "15"
    @Published var pHealth = "2"
    @Published var pStamina = "2.5"
    @Published var pWeight = "5"
    @Published var pMelee = "1.5"
    @Published var dHealth = "1.5"
    @Published var dWeight = "5"
    @Published var dMelee = "1.5"
    @Published var allowCrosshair = true
    @Published var showMapLoc = true
    @Published var allowCaveFly = true
    @Published var pvpEnabled = false
    @Published var activeMods: Set<String> = []
    @Published var customMods = ""

    var isOwner: Bool { user?.role == "owner" }
    func can(_ check: (UserPerms) -> Bool?) -> Bool {
        if isOwner { return true }
        guard let p = user?.perms else { return false }
        return p.all == true || check(p) == true
    }

    func haptic() { UIImpactFeedbackGenerator(style: .light).impactOccurred() }

    func showToast(_ msg: String) {
        withAnimation(.spring(response: 0.35, dampingFraction: 0.8)) { toastMessage = msg }
        Task {
            try? await Task.sleep(nanoseconds: 2_800_000_000)
            if toastMessage == msg {
                withAnimation { toastMessage = nil }
            }
        }
    }

    func request(_ path: String, method: String = "GET", body: [String: Any]? = nil) async throws -> Data {
        guard let url = URL(string: WORKER_URL + path) else { throw URLError(.badURL) }
        var req = URLRequest(url: url)
        req.httpMethod = method
        req.setValue("application/json", forHTTPHeaderField: "Content-Type")
        req.setValue(token, forHTTPHeaderField: "x-panel-token")
        if let body { req.httpBody = try JSONSerialization.data(withJSONObject: body) }
        let (data, res) = try await URLSession.shared.data(for: req)
        if let http = res as? HTTPURLResponse, http.statusCode >= 400 {
            throw NSError(domain: "API", code: http.statusCode, userInfo: [NSLocalizedDescriptionKey: "رمز غير صحيح أو لا تملك صلاحية"])
        }
        return data
    }

    func login(code: String) async {
        token = code.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !token.isEmpty else { return }
        isLoading = true
        defer { isLoading = false }
        do {
            let data = try await request("/auth")
            let auth = try JSONDecoder().decode(AuthResponse.self, from: data)
            if let u = auth.user {
                user = u
                assistants = auth.assistants ?? []
                withAnimation(.spring(response: 0.45, dampingFraction: 0.85)) { isLoggedIn = true }
                haptic()
                await refreshStatus()
            }
        } catch {
            token = ""
            showToast(error.localizedDescription)
        }
    }

    func logout() {
        haptic()
        token = ""
        withAnimation { isLoggedIn = false }
        user = nil
    }

    func refreshStatus() async {
        do {
            let data = try await request("/status")
            let s = try JSONDecoder().decode(ServerStatus.self, from: data)
            status = s
            if let name = s.server, !name.isEmpty { sessionName = name }
            if let map = s.map_name, !map.isEmpty { mapName = map }
            let ids = (s.mod_ids ?? "").split(separator: ",").map { $0.trimmingCharacters(in: .whitespaces) }.filter { !$0.isEmpty }
            activeMods = Set(ids)
            let catalogIds = Set(MOD_CATALOG.map { $0.id })
            customMods = ids.filter { !catalogIds.contains($0) }.joined(separator: ",")
        } catch {
            showToast("تعذر تحديث حالة السيرفر")
        }
    }

    func power(_ action: String) async {
        haptic()
        showToast("جاري تنفيذ الأمر وحفظ العالم...")
        do {
            _ = try await request("/power/\(action)", method: "POST")
            showToast("تم تنفيذ الأمر بنجاح")
            try? await Task.sleep(nanoseconds: 2_500_000_000)
            await refreshStatus()
        } catch {
            showToast(error.localizedDescription)
        }
    }

    func fetchLogs() async {
        haptic()
        do {
            let data = try await request("/logs")
            let res = try JSONDecoder().decode(LogsResponse.self, from: data)
            logsText = res.logs ?? "السجل فارغ"
        } catch {
            showToast("تعذر جلب السجل")
        }
    }

    func applyAll() async {
        haptic()
        showToast("جاري حفظ الإعدادات وإعادة تشغيل السيرفر...")
        let extra = customMods.split(separator: ",").map { $0.trimmingCharacters(in: .whitespaces) }.filter { !$0.isEmpty }
        let allMods = Array(activeMods.union(extra)).joined(separator: ",")
        let gameIni = """
        [/script/shootergame.shootergamemode]
        EggHatchSpeedMultiplier=\(hatch)
        BabyMatureSpeedMultiplier=\(mature)
        PerLevelStatsMultiplier_Player[0]=\(pHealth)
        PerLevelStatsMultiplier_Player[1]=\(pStamina)
        PerLevelStatsMultiplier_Player[7]=\(pWeight)
        PerLevelStatsMultiplier_Player[8]=\(pMelee)
        PerLevelStatsMultiplier_DinoTamed[0]=\(dHealth)
        PerLevelStatsMultiplier_DinoTamed[7]=\(dWeight)
        PerLevelStatsMultiplier_DinoTamed[8]=\(dMelee)
        """
        let payload: [String: Any] = [
            "session_name": sessionName,
            "server_password": serverPass,
            "admin_password": adminPass,
            "map_name": mapName,
            "max_players": Int(maxPlayers) ?? 15,
            "mod_ids": allMods,
            "gus_settings": [
                "TamingSpeedMultiplier": taming,
                "HarvestAmountMultiplier": harvest,
                "XPMultiplier": xp,
                "ServerCrosshair": allowCrosshair ? "True" : "False",
                "ShowMapPlayerLocation": showMapLoc ? "True" : "False",
                "ForceAllowCaveFlyers": allowCaveFly ? "True" : "False",
                "ServerPVE": pvpEnabled ? "False" : "True"
            ],
            "game_ini_text": gameIni,
            "apply_and_restart": true
        ]
        do {
            _ = try await request("/apply-all", method: "POST", body: payload)
            showToast("تم التطبيق وإعادة التشغيل بنجاح!")
            await refreshStatus()
        } catch {
            showToast(error.localizedDescription)
        }
    }

    func saveAssistants() async {
        do {
            let encoded = try JSONEncoder().encode(assistants)
            let arr = try JSONSerialization.jsonObject(with: encoded)
            _ = try await request("/assistants", method: "POST", body: ["assistants": arr])
            showToast("تم تحديث قائمة المساعدين")
        } catch {
            showToast("تعذر حفظ المساعدين")
        }
    }
}

// MARK: - App Entry
@main
struct NOIRArkApp: App {
    @StateObject private var store = ArkStore()
    var body: some Scene {
        WindowGroup {
            ZStack(alignment: .top) {
                LiquidGlassBackground()
                if store.isLoggedIn {
                    MainGlassShell(store: store)
                } else {
                    LoginGlassView(store: store)
                }
                if let msg = store.toastMessage {
                    Text(msg)
                        .font(.footnote.weight(.bold))
                        .foregroundColor(.white)
                        .padding(.horizontal, 20)
                        .padding(.vertical, 11)
                        .background(.ultraThinMaterial, in: Capsule())
                        .overlay(Capsule().stroke(Color.white.opacity(0.35), lineWidth: 1))
                        .shadow(color: .black.opacity(0.5), radius: 14, y: 6)
                        .padding(.top, 12)
                        .transition(.move(edge: .top).combined(with: .opacity))
                }
            }
            .environment(\.layoutDirection, .rightToLeft)
            .preferredColorScheme(.dark)
            .task {
                if !store.token.isEmpty { await store.login(code: store.token) }
            }
        }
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
                        .fill(.ultraThinMaterial)
                        .frame(width: 82, height: 82)
                        .overlay(Circle().stroke(Color.white.opacity(0.35), lineWidth: 1.2))
                    Image(systemName: "shield.lefthalf.filled")
                        .font(.system(size: 36))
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
                SecureField("أدخل رمز المالك أو المساعد", text: $code)
                    .multilineTextAlignment(.center)
                    .glassField()
                Button {
                    Task { await store.login(code: code) }
                } label: {
                    Group {
                        if store.isLoading {
                            ProgressView().tint(.black)
                        } else {
                            Text("دخول للنظام").font(.headline.bold()).foregroundColor(.black)
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .background(.white, in: Capsule())
                    .shadow(color: .white.opacity(0.25), radius: 12, y: 4)
                }
            }
            .liquidGlass(radius: 32, padding: 28)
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
    @Namespace private var tabNS

    var visibleTabs: [ArkTab] {
        var tabs: [ArkTab] = [.home]
        if store.can({ $0.settings }) || store.can({ $0.maps }) { tabs.append(.settings) }
        if store.can({ $0.maps }) { tabs.append(.mods) }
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

            // Floating Liquid Glass Tab Bar
            HStack(spacing: 4) {
                ForEach(visibleTabs, id: \.self) { tab in
                    let active = selectedTab == tab
                    Button {
                        store.haptic()
                        withAnimation(.spring(response: 0.35, dampingFraction: 0.78)) {
                            selectedTab = tab
                        }
                    } label: {
                        VStack(spacing: 3) {
                            Image(systemName: tab.icon)
                                .font(.system(size: 17, weight: .semibold))
                            Text(tab.title)
                                .font(.system(size: 10, weight: .bold))
                        }
                        .foregroundColor(active ? .black : .white.opacity(0.7))
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 9)
                        .background {
                            if active {
                                Capsule()
                                    .fill(.white)
                                    .matchedGeometryEffect(id: "GLASS_TAB", in: tabNS)
                                    .shadow(color: .white.opacity(0.35), radius: 10)
                            }
                        }
                    }
                }
            }
            .padding(6)
            .background(.ultraThinMaterial, in: Capsule())
            .overlay(
                Capsule().stroke(
                    LinearGradient(colors: [.white.opacity(0.45), .white.opacity(0.1)], startPoint: .topLeading, endPoint: .bottomTrailing),
                    lineWidth: 1
                )
            )
            .shadow(color: .black.opacity(0.55), radius: 20, y: 10)
            .padding(.horizontal, 18)
            .padding(.bottom, 8)
        }
    }
}

// MARK: - Dashboard Glass View
struct DashboardGlassView: View {
    @ObservedObject var store: ArkStore
    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 16) {
                // Header Pill
                HStack {
                    VStack(alignment: .leading, spacing: 3) {
                        Text("NOIR ARK")
                            .font(.title2.weight(.black))
                            .tracking(1.5)
                        Text("\(store.user?.name ?? "") • 13.63.154.6:7777")
                            .font(.caption)
                            .foregroundColor(.white.opacity(0.6))
                    }
                    Spacer()
                    HStack(spacing: 8) {
                        Button { Task { await store.refreshStatus() } } label: {
                            Image(systemName: "arrow.clockwise")
                                .font(.subheadline.bold())
                                .padding(10)
                                .background(.ultraThinMaterial, in: Circle())
                                .overlay(Circle().stroke(Color.white.opacity(0.25), lineWidth: 1))
                        }
                        Button { store.logout() } label: {
                            Image(systemName: "rectangle.portrait.and.arrow.right")
                                .font(.subheadline.bold())
                                .foregroundColor(.red)
                                .padding(10)
                                .background(.ultraThinMaterial, in: Circle())
                                .overlay(Circle().stroke(Color.red.opacity(0.35), lineWidth: 1))
                        }
                    }
                }
                .padding(.top, 8)

                // Live Status Card
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(store.status.server ?? "NOIR ARK").font(.title3.bold())
                        Text((store.status.map_name ?? "TheIsland_WP").replacingOccurrences(of: "_WP", with: ""))
                            .font(.caption).foregroundColor(.white.opacity(0.6))
                    }
                    Spacer()
                    HStack(spacing: 6) {
                        Circle()
                            .fill(store.status.online == true ? Color.green : Color.red)
                            .frame(width: 9, height: 9)
                            .shadow(color: store.status.online == true ? .green : .red, radius: 6)
                        Text(store.status.online == true ? "شغال ONLINE" : "متوقف")
                            .font(.caption.bold())
                    }
                    .padding(.horizontal, 14).padding(.vertical, 8)
                    .background(Color.white.opacity(0.08), in: Capsule())
                    .overlay(Capsule().stroke(Color.white.opacity(0.2), lineWidth: 1))
                }
                .liquidGlass()

                // Metrics
                HStack(spacing: 12) {
                    VStack(alignment: .leading, spacing: 8) {
                        Label("الرام RAM", systemImage: "memorychip").font(.caption).foregroundColor(.white.opacity(0.65))
                        Text(String(format: "%.1f / %.1f GB", store.status.ram_used_gb ?? 0, store.status.ram_total_gb ?? 0))
                            .font(.title3.weight(.heavy))
                    }.frame(maxWidth: .infinity, alignment: .leading).liquidGlass()

                    VStack(alignment: .leading, spacing: 8) {
                        Label("المعالج CPU", systemImage: "gauge.medium").font(.caption).foregroundColor(.white.opacity(0.65))
                        Text(String(format: "%.0f%%", store.status.cpu_percent ?? 0))
                            .font(.title3.weight(.heavy))
                    }.frame(maxWidth: .infinity, alignment: .leading).liquidGlass()
                }

                // Power Controls
                if store.can({ $0.power }) {
                    VStack(alignment: .leading, spacing: 12) {
                        Text("التحكم السريع بالسيرفر").font(.headline)
                        HStack(spacing: 10) {
                            GlassActionButton(title: "تشغيل", icon: "play.fill", tint: .green) { Task { await store.power("start") } }
                            GlassActionButton(title: "ريستارت", icon: "arrow.triangle.2.circlepath", tint: .white) { Task { await store.power("restart") } }
                            GlassActionButton(title: "إيقاف", icon: "stop.fill", tint: .red) { Task { await store.power("stop") } }
                        }
                    }.liquidGlass()
                }

                // Live Logs
                if store.can({ $0.logs }) {
                    VStack(alignment: .leading, spacing: 10) {
                        HStack {
                            Text("سجل السيرفر الحي").font(.headline)
                            Spacer()
                            Button("تحديث") { Task { await store.fetchLogs() } }
                                .font(.caption.bold())
                                .padding(.horizontal, 12).padding(.vertical, 6)
                                .background(Color.white.opacity(0.12), in: Capsule())
                        }
                        ScrollView {
                            Text(store.logsText)
                                .font(.system(size: 11, design: .monospaced))
                                .foregroundColor(.white.opacity(0.75))
                                .frame(maxWidth: .infinity, alignment: .leading)
                        }
                        .frame(height: 170)
                        .padding(12)
                        .background(Color.black.opacity(0.55), in: RoundedRectangle(cornerRadius: 16))
                        .overlay(RoundedRectangle(cornerRadius: 16).stroke(Color.white.opacity(0.12)))
                        .environment(\.layoutDirection, .leftToRight)
                    }.liquidGlass()
                }
            }
            .padding(.horizontal, 16)
            .padding(.bottom, 100)
        }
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
            .padding(.vertical, 14)
            .background(tint.opacity(0.14), in: RoundedRectangle(cornerRadius: 18, style: .continuous))
            .overlay(RoundedRectangle(cornerRadius: 18, style: .continuous).stroke(tint.opacity(0.35), lineWidth: 1))
        }
    }
}

// MARK: - Settings Glass View (No Default Form!)
struct SettingsGlassView: View {
    @ObservedObject var store: ArkStore
    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 16) {
                Text("الإعدادات والمابات")
                    .font(.title2.weight(.black))
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.top, 8)

                VStack(alignment: .leading, spacing: 12) {
                    Text("العالم واختيار الماب (15 ماب)").font(.headline)
                    GlassInputRow(label: "اسم السيرفر", text: $store.sessionName)
                    GlassInputRow(label: "كلمة سر اللاعبين (فارغ = عام)", text: $store.serverPass)
                    GlassInputRow(label: "كلمة سر الأدمن", text: $store.adminPass)
                    HStack {
                        Text("الماب").font(.subheadline).foregroundColor(.white.opacity(0.75))
                        Spacer()
                        Picker("الماب", selection: $store.mapName) {
                            ForEach(ALL_MAPS, id: \.id) { m in Text(m.name).tag(m.id) }
                        }.tint(.white)
                    }.glassField()
                    GlassInputRow(label: "الحد الأقصى للاعبين", text: $store.maxPlayers, numeric: true)
                }.liquidGlass()

                VStack(alignment: .leading, spacing: 12) {
                    Text("السرعات والتفقيس").font(.headline)
                    GlassInputRow(label: "سرعة الترويض (Taming)", text: $store.taming, numeric: true)
                    GlassInputRow(label: "الموارد (Harvest)", text: $store.harvest, numeric: true)
                    GlassInputRow(label: "الخبرة (XP)", text: $store.xp, numeric: true)
                    GlassInputRow(label: "تفقيس البيض (Egg Hatch)", text: $store.hatch, numeric: true)
                    GlassInputRow(label: "نمو الصغار (Baby Mature)", text: $store.mature, numeric: true)
                }.liquidGlass()

                VStack(alignment: .leading, spacing: 12) {
                    Text("نقاط اللاعب والديناصور لكل لفل").font(.headline)
                    GlassInputRow(label: "دم اللاعب", text: $store.pHealth, numeric: true)
                    GlassInputRow(label: "ستامينا اللاعب", text: $store.pStamina, numeric: true)
                    GlassInputRow(label: "وزن اللاعب", text: $store.pWeight, numeric: true)
                    GlassInputRow(label: "دمج اللاعب", text: $store.pMelee, numeric: true)
                    GlassInputRow(label: "دم الديناصور", text: $store.dHealth, numeric: true)
                    GlassInputRow(label: "وزن الديناصور", text: $store.dWeight, numeric: true)
                    GlassInputRow(label: "دمج الديناصور", text: $store.dMelee, numeric: true)
                }.liquidGlass()

                VStack(alignment: .leading, spacing: 10) {
                    Text("القوانين").font(.headline)
                    Toggle("التصويب (Crosshair)", isOn: $store.allowCrosshair).tint(.green)
                    Divider().background(Color.white.opacity(0.1))
                    Toggle("موقع اللاعب على الخريطة", isOn: $store.showMapLoc).tint(.green)
                    Divider().background(Color.white.opacity(0.1))
                    Toggle("الطيران داخل الكهوف", isOn: $store.allowCaveFly).tint(.green)
                    Divider().background(Color.white.opacity(0.1))
                    Toggle("تفعيل القتال (PvP)", isOn: $store.pvpEnabled).tint(.red)
                }.liquidGlass()

                Button {
                    Task { await store.applyAll() }
                } label: {
                    Text("حفظ وتطبيق جميع الإعدادات على السيرفر")
                        .font(.headline.bold())
                        .foregroundColor(.black)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(.white, in: Capsule())
                        .shadow(color: .white.opacity(0.25), radius: 12)
                }
            }
            .padding(.horizontal, 16)
            .padding(.bottom, 105)
        }
    }
}

struct GlassInputRow: View {
    let label: String
    @Binding var text: String
    var numeric: Bool = false
    var body: some View {
        HStack {
            Text(label).font(.subheadline).foregroundColor(.white.opacity(0.75))
            Spacer()
            TextField("", text: $text)
                .keyboardType(numeric ? .decimalPad : .default)
                .multilineTextAlignment(.leading)
                .frame(width: numeric ? 80 : 150)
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
                    .padding(.top, 8)

                ForEach(MOD_CATALOG) { mod in
                    VStack(alignment: .leading, spacing: 10) {
                        AsyncImage(url: URL(string: mod.images.first ?? "")) { img in
                            img.resizable().scaledToFill()
                        } placeholder: {
                            Color.white.opacity(0.06)
                        }
                        .frame(height: 150).clipped().cornerRadius(18)

                        HStack {
                            VStack(alignment: .leading, spacing: 3) {
                                Text(mod.name).font(.headline)
                                Text("ID: \(mod.id) • الحجم: \(mod.size)").font(.caption).foregroundColor(.white.opacity(0.6))
                            }
                            Spacer()
                            Toggle("", isOn: Binding(
                                get: { store.activeMods.contains(mod.id) },
                                set: { on in
                                    store.haptic()
                                    if on { store.activeMods.insert(mod.id) } else { store.activeMods.remove(mod.id) }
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
                    TextField("929110,930170", text: $store.customMods).glassField()
                    Button("تثبيت المودات وإعادة تشغيل السيرفر") {
                        Task { await store.applyAll() }
                    }
                    .font(.headline.bold()).foregroundColor(.black).frame(maxWidth: .infinity).padding(.vertical, 15)
                    .background(.white, in: Capsule())
                }.liquidGlass()
            }
            .padding(.horizontal, 16)
            .padding(.bottom, 105)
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
                                img.resizable().scaledToFit().cornerRadius(18)
                            } placeholder: { ProgressView() }
                        }
                    }.padding()
                }
            }
        }
    }
}

// MARK: - Team Glass View (Owner Only)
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
                    .padding(.top, 8)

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
                        .background(Color.white.opacity(0.14), in: RoundedRectangle(cornerRadius: 16))
                    }
                    Toggle("السماح بالكل (صلاحية كاملة)", isOn: $pAll).tint(.green)
                    if !pAll {
                        Toggle("تشغيل وإيقاف السيرفر", isOn: $pPower).tint(.green)
                        Toggle("تعديل الإعدادات والسرعات", isOn: $pSettings).tint(.green)
                        Toggle("تغيير المابات والمودات", isOn: $pMaps).tint(.green)
                        Toggle("مشاهدة السجل (Logs)", isOn: $pLogs).tint(.green)
                    }
                    Button("حفظ رمز المساعد") {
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
                            .background(Color.white.opacity(0.05), in: RoundedRectangle(cornerRadius: 16))
                        }
                    }
                }.liquidGlass()
            }
            .padding(.horizontal, 16)
            .padding(.bottom, 105)
        }
    }
}
