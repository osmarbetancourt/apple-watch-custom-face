import WidgetKit
import SwiftUI

// MARK: - Timeline
// Minimal provider — the time text auto-updates via Text(date, style:),
// so we don't need frequent timeline reloads.
struct P4Entry: TimelineEntry {
    let date: Date
}

struct P4Provider: TimelineProvider {
    func placeholder(in context: Context) -> P4Entry { P4Entry(date: .now) }

    func getSnapshot(in context: Context, completion: @escaping (P4Entry) -> Void) {
        completion(P4Entry(date: .now))
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<P4Entry>) -> Void) {
        // One entry; the system renders the live clock inside Text(style:).
        completion(Timeline(entries: [P4Entry(date: .now)], policy: .never))
    }
}

// MARK: - Complication View
private let p4FontName = "Fontsona 4 Golden"
private let p4Cream = Color(red: 0.97, green: 0.93, blue: 0.78)
private let p4Yellow = Color(red: 0.953, green: 0.780, blue: 0.098)

struct MidnightComplicationView: View {
    @Environment(\.widgetFamily) private var family
    let entry: P4Entry

    var body: some View {
        switch family {
        case .accessoryRectangular:
            rectangular
        case .accessoryInline:
            // System styles inline text; custom font won't apply here.
            Text(entry.date, style: .time)
        case .accessoryCircular:
            circular
        default:
            rectangular
        }
    }

    // The real test: live auto-updating time in our custom font.
    private var rectangular: some View {
        VStack(alignment: .leading, spacing: -2) {
            Text(entry.date, format: .dateTime.weekday(.abbreviated).month(.abbreviated).day())
                .font(.custom(p4FontName, size: 11))
                .foregroundStyle(p4Yellow)
            Text(entry.date, format: .dateTime.hour(.twoDigits(amPM: .omitted)).minute(.twoDigits))
                .font(.custom(p4FontName, size: 26))
                .foregroundStyle(p4Cream)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
        .containerBackground(for: .widget) { Color.black }
    }

    private var circular: some View {
        Text(entry.date, format: .dateTime.hour(.twoDigits(amPM: .omitted)).minute(.twoDigits))
            .font(.custom(p4FontName, size: 14))
            .foregroundStyle(p4Cream)
            .containerBackground(for: .widget) { Color.black }
    }
}

// MARK: - Widget
struct MidnightComplication: Widget {
    let kind = "MidnightComplication"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: P4Provider()) { entry in
            MidnightComplicationView(entry: entry)
        }
        .configurationDisplayName("Midnight Channel")
        .description("P4G time in the Fontsona font.")
        .supportedFamilies([.accessoryRectangular, .accessoryCircular, .accessoryInline])
    }
}

// watchOS discovers complications through the WidgetBundle, not a bare
// @main Widget. Without this wrapper the extension installs and embeds
// but never appears in the watch-face complication picker.
@main
struct MidnightComplicationBundle: WidgetBundle {
    var body: some Widget {
        MidnightComplication()
    }
}
