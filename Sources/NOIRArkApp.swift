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

    // Server Config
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

    func haptic() {
        UIImpactFeedbackGenerator(style: .medium).impactOccurred()
    }

    func showToast(_ msg: String) {
        toastMessage = msg
        Task {
            try? await Task.sleep(nanoseconds: 2_800_000_000)
            if toastMessage == msg { toastMessage = nil }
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
                isLoggedIn = true
                haptic()
                await refreshStatus()
            }
        } catch {
            token = ""
            showToast(error.localizedDescription)
        }
    }

    func logout() {
        token = ""
        isLoggedIn = false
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
                if store.isLoggedIn {
                    MainTabView(store: store)
                } else {
                    LoginView(store: store)
                }
                if let msg = store.toastMessage {
                    Text(msg)
                        .font(.footnote.bold())
                        .foregroundColor(.black)
                        .padding(.horizontal, 18)
                        .padding(.vertical, 10)
                        .background(.white, in: Capsule())
                        .shadow(radius: 10)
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

// MARK: - Luxury Glass Card Modifier
struct TitaniumCard: ViewModifier {
    func body(content: Content) -> some View {
        content
            .padding(16)
            .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 22, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 22, style: .continuous)
                    .stroke(Color.white.opacity(0.14), lineWidth: 1)
            )
    }
}
extension View { func titaniumCard() -> some View { modifier(TitaniumCard()) } }

// MARK: - Login View
struct LoginView: View {
    @ObservedObject var store: ArkStore
    @State private var code = ""
    var body: some View {
        ZStack {
            LinearGradient(colors: [Color(white: 0.1), .black], startPoint: .top, endPoint: .bottom).ignoresSafeArea()
            VStack(spacing: 22) {
                Image(systemName: "shield.lefthalf.filled")
                    .font(.system(size: 54))
                    .foregroundStyle(.white)
                VStack(spacing: 6) {
                    Text("NOIR ARK")
                        .font(.largeTitle.weight(.black))
                        .tracking(4)
                    Text("لوحة التحكم السحابية")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                }
                SecureField("أدخل رمز المالك أو المساعد", text: $code)
                    .multilineTextAlignment(.center)
                    .padding()
                    .background(Color.white.opacity(0.08), in: RoundedRectangle(cornerRadius: 14))
                    .overlay(RoundedRectangle(cornerRadius: 14).stroke(Color.white.opacity(0.18)))
                Button {
                    Task { await store.login(code: code) }
                } label: {
                    if store.isLoading {
                        ProgressView().tint(.black).frame(maxWidth: .infinity).padding()
                    } else {
                        Text("دخول للنظام").font(.headline).foregroundColor(.black).frame(maxWidth: .infinity).padding()
                    }
                }
                .background(.white, in: RoundedRectangle(cornerRadius: 14))
            }
            .padding(28)
            .titaniumCard()
            .padding(20)
        }
    }
}

// MARK: - Main Tabs
struct MainTabView: View {
    @ObservedObject var store: ArkStore
    var body: some View {
        TabView {
            DashboardView(store: store)
                .tabItem { Label("الرئيسية", systemImage: "cpu") }
            if store.can({ $0.settings }) || store.can({ $0.maps }) {
                SettingsView(store: store)
                    .tabItem { Label("الإعدادات", systemImage: "slider.horizontal.3") }
            }
            if store.can({ $0.maps }) {
                ModsView(store: store)
                    .tabItem { Label("المودات", systemImage: "cube.transparent") }
            }
            if store.isOwner {
                TeamView(store: store)
                    .tabItem { Label("المساعدين", systemImage: "person.2.badge.key") }
            }
        }
        .tint(.white)
    }
}

// MARK: - Dashboard
struct DashboardView: View {
    @ObservedObject var store: ArkStore
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 16) {
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text(store.status.server ?? "NOIR ARK").font(.title2.bold())
                            Text("13.63.154.6:7777 • \(store.user?.name ?? "")").font(.caption).foregroundColor(.gray)
                        }
                        Spacer()
                        HStack(spacing: 6) {
                            Circle().fill(store.status.online == true ? Color.green : Color.red).frame(width: 9, height: 9)
                            Text(store.status.online == true ? "شغال" : "متوقف").font(.caption.bold())
                        }
                        .padding(.horizontal, 12).padding(.vertical, 6)
                        .background(Color.white.opacity(0.08), in: Capsule())
                    }
                    .titaniumCard()

                    HStack(spacing: 12) {
                        VStack(alignment: .leading, spacing: 6) {
                            Label("الرام RAM", systemImage: "memorychip").font(.caption).foregroundColor(.gray)
                            Text(String(format: "%.1f / %.1f GB", store.status.ram_used_gb ?? 0, store.status.ram_total_gb ?? 0)).font(.title3.bold())
                        }.frame(maxWidth: .infinity, alignment: .leading).titaniumCard()

                        VStack(alignment: .leading, spacing: 6) {
                            Label("المعالج CPU", systemImage: "gauge.medium").font(.caption).foregroundColor(.gray)
                            Text(String(format: "%.0f%%", store.status.cpu_percent ?? 0)).font(.title3.bold())
                        }.frame(maxWidth: .infinity, alignment: .leading).titaniumCard()
                    }

                    if store.can({ $0.power }) {
                        VStack(alignment: .leading, spacing: 12) {
                            Text("التحكم السريع").font(.headline)
                            HStack(spacing: 10) {
                                Button("تشغيل") { Task { await store.power("start") } }
                                    .frame(maxWidth: .infinity).padding(.vertical, 12)
                                    .background(Color.green.opacity(0.2), in: RoundedRectangle(cornerRadius: 12))
                                    .foregroundColor(.green)
                                Button("ريستارت") { Task { await store.power("restart") } }
                                    .frame(maxWidth: .infinity).padding(.vertical, 12)
                                    .background(Color.white.opacity(0.12), in: RoundedRectangle(cornerRadius: 12))
                                    .foregroundColor(.white)
                                Button("إيقاف") { Task { await store.power("stop") } }
                                    .frame(maxWidth: .infinity).padding(.vertical, 12)
                                    .background(Color.red.opacity(0.2), in: RoundedRectangle(cornerRadius: 12))
                                    .foregroundColor(.red)
                            }.font(.subheadline.bold())
                        }.titaniumCard()
                    }

                    if store.can({ $0.logs }) {
                        VStack(alignment: .leading, spacing: 10) {
                            HStack {
                                Text("سجل السيرفر الحي").font(.headline)
                                Spacer()
                                Button("تحديث") { Task { await store.fetchLogs() } }.font(.caption.bold())
                            }
                            ScrollView {
                                Text(store.logsText)
                                    .font(.system(size: 11, design: .monospaced))
                                    .foregroundColor(.gray)
                                    .frame(maxWidth: .infinity, alignment: .leading)
                            }
                            .frame(height: 180)
                            .padding(10)
                            .background(Color.black, in: RoundedRectangle(cornerRadius: 12))
                            .environment(\.layoutDirection, .leftToRight)
                        }.titaniumCard()
                    }
                }
                .padding()
            }
            .background(Color.black.ignoresSafeArea())
            .navigationTitle("NOIR ARK")
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button { Task { await store.refreshStatus() } } label: { Image(systemName: "arrow.clockwise") }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button("خروج") { store.logout() }.foregroundColor(.red)
                }
            }
        }
    }
}

// MARK: - Settings & 15 Maps
struct SettingsView: View {
    @ObservedObject var store: ArkStore
    var body: some View {
        NavigationStack {
            Form {
                Section("العالم واختيار الماب (15 ماب)") {
                    TextField("اسم السيرفر", text: $store.sessionName)
                    TextField("كلمة سر اللاعبين (فارغ = عام)", text: $store.serverPass)
                    TextField("كلمة سر الأدمن", text: $store.adminPass)
                    Picker("الماب", selection: $store.mapName) {
                        ForEach(ALL_MAPS, id: \.id) { m in Text(m.name).tag(m.id) }
                    }
                    TextField("الحد الأقصى للاعبين", text: $store.maxPlayers).keyboardType(.numberPad)
                }
                Section("السرعات والتفقيس") {
                    LabeledField("سرعة الترويض (Taming)", text: $store.taming)
                    LabeledField("الموارد (Harvest)", text: $store.harvest)
                    LabeledField("الخبرة (XP)", text: $store.xp)
                    LabeledField("تفقيس البيض (Egg Hatch)", text: $store.hatch)
                    LabeledField("نمو الصغار (Baby Mature)", text: $store.mature)
                }
                Section("نقاط اللاعب والديناصور لكل لفل") {
                    LabeledField("دم اللاعب", text: $store.pHealth)
                    LabeledField("ستامينا اللاعب", text: $store.pStamina)
                    LabeledField("وزن اللاعب", text: $store.pWeight)
                    LabeledField("دمج اللاعب", text: $store.pMelee)
                    LabeledField("دم الديناصور", text: $store.dHealth)
                    LabeledField("وزن الديناصور", text: $store.dWeight)
                    LabeledField("دمج الديناصور", text: $store.dMelee)
                }
                Section("القوانين") {
                    Toggle("التصويب (Crosshair)", isOn: $store.allowCrosshair)
                    Toggle("موقع اللاعب على الخريطة", isOn: $store.showMapLoc)
                    Toggle("الطيران داخل الكهوف", isOn: $store.allowCaveFly)
                    Toggle("تفعيل القتال (PvP)", isOn: $store.pvpEnabled)
                }
                Section {
                    Button {
                        Task { await store.applyAll() }
                    } label: {
                        Text("حفظ وتطبيق جميع الإعدادات على السيرفر")
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .foregroundColor(.black)
                    }
                    .listRowBackground(Color.white)
                }
            }
            .scrollContentBackground(.hidden)
            .background(Color.black.ignoresSafeArea())
            .navigationTitle("الإعدادات والمابات")
        }
    }
}

struct LabeledField: View {
    let title: String
    @Binding var text: String
    init(_ title: String, text: Binding<String>) { self.title = title; self._text = text }
    var body: some View {
        HStack {
            Text(title)
            Spacer()
            TextField("", text: $text).keyboardType(.decimalPad).multilineTextAlignment(.leading).frame(width: 80)
        }
    }
}

// MARK: - Mods & Gallery
struct ModsView: View {
    @ObservedObject var store: ArkStore
    @State private var selectedMod: ModItem?
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 14) {
                    ForEach(MOD_CATALOG) { mod in
                        VStack(alignment: .leading, spacing: 10) {
                            AsyncImage(url: URL(string: mod.images.first ?? "")) { img in
                                img.resizable().scaledToFill()
                            } placeholder: {
                                Color.white.opacity(0.06)
                            }
                            .frame(height: 150).clipped().cornerRadius(14)

                            HStack {
                                VStack(alignment: .leading, spacing: 3) {
                                    Text(mod.name).font(.headline)
                                    Text("ID: \(mod.id) • الحجم: \(mod.size)").font(.caption).foregroundColor(.gray)
                                }
                                Spacer()
                                Toggle("", isOn: Binding(
                                    get: { store.activeMods.contains(mod.id) },
                                    set: { on in
                                        store.haptic()
                                        if on { store.activeMods.insert(mod.id) } else { store.activeMods.remove(mod.id) }
                                    }
                                )).labelsHidden()
                            }
                            Text(mod.desc).font(.caption).foregroundColor(.secondary)
                            HStack {
                                Button("صور المود (\(mod.images.count))") { selectedMod = mod }
                                    .font(.caption.bold()).padding(.horizontal, 12).padding(.vertical, 7)
                                    .background(Color.white.opacity(0.1), in: Capsule())
                                if let url = URL(string: "https://www.curseforge.com/ark-survival-ascended/search?search=\(mod.name.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? "")") {
                                    Link("CurseForge ↗", destination: url)
                                        .font(.caption.bold()).padding(.horizontal, 12).padding(.vertical, 7)
                                        .background(Color.white.opacity(0.1), in: Capsule())
                                }
                            }
                        }.titaniumCard()
                    }

                    VStack(alignment: .leading, spacing: 8) {
                        Text("أرقام مودات إضافية (مفصولة بفاصلة)").font(.caption).foregroundColor(.gray)
                        TextField("929110,930170", text: $store.customMods)
                            .padding(12).background(Color.white.opacity(0.08), in: RoundedRectangle(cornerRadius: 12))
                        Button("تثبيت المودات وإعادة تشغيل السيرفر") {
                            Task { await store.applyAll() }
                        }
                        .font(.headline).foregroundColor(.black).frame(maxWidth: .infinity).padding()
                        .background(.white, in: RoundedRectangle(cornerRadius: 14))
                    }.titaniumCard()
                }.padding()
            }
            .background(Color.black.ignoresSafeArea())
            .navigationTitle("مكتبة المودات")
            .sheet(item: $selectedMod) { mod in
                NavigationStack {
                    ScrollView {
                        VStack(spacing: 12) {
                            ForEach(mod.images, id: \.self) { url in
                                AsyncImage(url: URL(string: url)) { img in
                                    img.resizable().scaledToFit().cornerRadius(14)
                                } placeholder: { ProgressView() }
                            }
                        }.padding()
                    }
                    .background(Color.black.ignoresSafeArea())
                    .navigationTitle(mod.name)
                    .toolbar { Button("إغلاق") { selectedMod = nil } }
                }
            }
        }
    }
}

// MARK: - Team Management (Owner Only)
struct TeamView: View {
    @ObservedObject var store: ArkStore
    @State private var name = ""
    @State private var code = ""
    @State private var pAll = false
    @State private var pPower = true
    @State private var pSettings = false
    @State private var pMaps = false
    @State private var pLogs = true

    var body: some View {
        NavigationStack {
            Form {
                Section("إضافة رمز مساعد جديد") {
                    TextField("اسم المساعد", text: $name)
                    HStack {
                        TextField("رمز الدخول", text: $code)
                        Button("توليد") { code = "ARK\(Int.random(in: 1000...9999))" }.font(.caption.bold())
                    }
                    Toggle("السماح بالكل (صلاحية كاملة)", isOn: $pAll)
                    if !pAll {
                        Toggle("تشغيل وإيقاف السيرفر", isOn: $pPower)
                        Toggle("تعديل الإعدادات والسرعات", isOn: $pSettings)
                        Toggle("تغيير المابات والمودات", isOn: $pMaps)
                        Toggle("مشاهدة السجل (Logs)", isOn: $pLogs)
                    }
                    Button("حفظ رمز المساعد") {
                        guard !name.isEmpty, !code.isEmpty else { return }
                        let item = AssistantItem(name: name, code: code, perms: UserPerms(all: pAll, power: pPower, settings: pSettings, maps: pMaps, logs: pLogs))
                        store.assistants.append(item)
                        name = ""; code = ""
                        Task { await store.saveAssistants() }
                    }.foregroundColor(.green)
                }
                Section("المساعدون الحاليون") {
                    ForEach(store.assistants) { a in
                        HStack {
                            VStack(alignment: .leading) {
                                Text(a.name).font(.headline)
                                Text("الرمز: \(a.code) • \(a.perms.all == true ? "صلاحية كاملة" : "مخصصة")").font(.caption).foregroundColor(.gray)
                            }
                            Spacer()
                            Button("حذف", role: .destructive) {
                                store.assistants.removeAll { $0.code == a.code }
                                Task { await store.saveAssistants() }
                            }
                        }
                    }
                }
            }
            .scrollContentBackground(.hidden)
            .background(Color.black.ignoresSafeArea())
            .navigationTitle("إدارة المساعدين")
        }
    }
}
