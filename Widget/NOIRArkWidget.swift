import WidgetKit
import SwiftUI

struct ArkWidgetStatus: Codable {
    var server: String?
    var map_name: String?
    var online: Bool?
    var ram_used_gb: Double?
    var ram_total_gb: Double?
    var cpu_percent: Double?
}

struct ArkEntry: TimelineEntry {
    let date: Date
    let serverName: String
    let mapName: String
    let online: Bool
    let ramUsed: Double
    let ramTotal: Double
    let cpu: Double
}

struct ArkProvider: TimelineProvider {
    func placeholder(in context: Context) -> ArkEntry {
        ArkEntry(date: Date(), serverName: "NOIR ARK", mapName: "TheIsland_WP", online: true, ramUsed: 5.9, ramTotal: 7.6, cpu: 18)
    }

    func getSnapshot(in context: Context, completion: @escaping (ArkEntry) -> Void) {
        completion(placeholder(in: context))
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<ArkEntry>) -> Void) {
        Task {
            let entry = await fetchLiveStatus()
            let next = Calendar.current.date(byAdding: .minute, value: 15, to: Date()) ?? Date().addingTimeInterval(900)
            completion(Timeline(entries: [entry], policy: .after(next)))
        }
    }

    func fetchLiveStatus() async -> ArkEntry {
        guard let url = URL(string: "https://noir-ark-api.mkdos101.workers.dev/status") else {
            return ArkEntry(date: Date(), serverName: "NOIR ARK", mapName: "—", online: false, ramUsed: 0, ramTotal: 8, cpu: 0)
        }
        var req = URLRequest(url: url)
        req.setValue("NOIR2026", forHTTPHeaderField: "x-panel-token")
        do {
            let (data, _) = try await URLSession.shared.data(for: req)
            let s = try JSONDecoder().decode(ArkWidgetStatus.self, from: data)
            return ArkEntry(
                date: Date(),
                serverName: s.server ?? "NOIR ARK",
                mapName: (s.map_name ?? "TheIsland_WP").replacingOccurrences(of: "_WP", with: ""),
                online: s.online ?? false,
                ramUsed: s.ram_used_gb ?? 0,
                ramTotal: max(s.ram_total_gb ?? 8, 1),
                cpu: s.cpu_percent ?? 0
            )
        } catch {
            return ArkEntry(date: Date(), serverName: "NOIR ARK", mapName: "غير متصل", online: false, ramUsed: 0, ramTotal: 8, cpu: 0)
        }
    }
}

struct ArkWidgetView: View {
    var entry: ArkEntry
    @Environment(\.widgetFamily) var family

    var ramRatio: Double { min(max(entry.ramUsed / entry.ramTotal, 0), 1) }

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    Text(entry.serverName)
                        .font(.headline.weight(.black))
                        .foregroundColor(.white)
                    Text(entry.mapName)
                        .font(.caption2)
                        .foregroundColor(.gray)
                }
                Spacer()
                HStack(spacing: 4) {
                    Circle()
                        .fill(entry.online ? Color.green : Color.red)
                        .frame(width: 8, height: 8)
                    if family == .systemMedium {
                        Text(entry.online ? "ONLINE" : "OFFLINE")
                            .font(.caption2.bold())
                            .foregroundColor(entry.online ? .green : .red)
                    }
                }
                .padding(.horizontal, 8)
                .padding(.vertical, 4)
                .background(Color.white.opacity(0.08), in: Capsule())
            }

            Spacer()

            VStack(alignment: .leading, spacing: 6) {
                HStack {
                    Text("RAM")
                        .font(.caption2.bold())
                        .foregroundColor(.gray)
                    Spacer()
                    Text(String(format: "%.1f / %.1f GB", entry.ramUsed, entry.ramTotal))
                        .font(.caption2.bold())
                        .foregroundColor(.white)
                }
                GeometryReader { geo in
                    ZStack(alignment: .leading) {
                        Capsule().fill(Color.white.opacity(0.12))
                        Capsule()
                            .fill(ramRatio > 0.85 ? Color.red : Color.green)
                            .frame(width: geo.size.width * ramRatio)
                    }
                }
                .frame(height: 6)

                HStack {
                    Text("CPU \(Int(entry.cpu))%")
                        .font(.caption2.bold())
                        .foregroundColor(.gray)
                    Spacer()
                    Text("13.63.154.6")
                        .font(.caption2)
                        .foregroundColor(.gray.opacity(0.8))
                }
            }
        }
        .padding(14)
        .containerBackground(for: .widget) {
            LinearGradient(colors: [Color(white: 0.12), Color.black], startPoint: .topLeading, endPoint: .bottomTrailing)
        }
        .environment(\.layoutDirection, .rightToLeft)
    }
}

@main
struct NOIRArkWidget: Widget {
    let kind: String = "NOIRArkWidget"
    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: ArkProvider()) { entry in
            ArkWidgetView(entry: entry)
        }
        .configurationDisplayName("NOIR ARK")
        .description("عرض حالة سيرفر ARK والرام والمعالج مباشرة.")
        .supportedFamilies([.systemSmall, .systemMedium])
    }
}
