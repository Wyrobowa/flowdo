import SwiftUI
import WidgetKit

/// What the widget shows from `from` until the next moment. Written by the app,
/// see `lib/services/widget_service.dart`.
struct Moment: Decodable {
  let from: Double
  let label: String
  var title: String?
  var startedAt: Double?
  var endsAt: Double?
  var time: String?
  var isBreak = false

  /// Before the app has run once there is nothing to go by.
  static let unknown = Moment(from: 0, label: "Flowdo")

  static func load() -> [Moment] {
    guard
      let url = FileManager.default
        .containerURL(forSecurityApplicationGroupIdentifier: "group.com.wyrobowa.flowdo")?
        .appendingPathComponent("widget.json"),
      let data = try? Data(contentsOf: url),
      let moments = try? JSONDecoder().decode([Moment].self, from: data),
      !moments.isEmpty
    else { return [.unknown] }
    return moments
  }

  var countdown: ClosedRange<Date>? {
    guard let startedAt, let endsAt, startedAt < endsAt else { return nil }
    return Date(timeIntervalSince1970: startedAt / 1000)...Date(timeIntervalSince1970: endsAt / 1000)
  }
}

struct MomentEntry: TimelineEntry {
  let date: Date
  let moment: Moment
}

struct Provider: TimelineProvider {
  func placeholder(in context: Context) -> MomentEntry {
    MomentEntry(date: .now, moment: .unknown)
  }

  func getSnapshot(in context: Context, completion: @escaping (MomentEntry) -> Void) {
    completion(entries()[0])
  }

  func getTimeline(in context: Context, completion: @escaping (Timeline<MomentEntry>) -> Void) {
    // The app reloads the timeline whenever the session changes.
    completion(Timeline(entries: entries(), policy: .never))
  }

  /// The moment that is on now, then every one still ahead.
  private func entries() -> [MomentEntry] {
    let now = Date.now
    let all = Moment.load().map {
      MomentEntry(date: Date(timeIntervalSince1970: $0.from / 1000), moment: $0)
    }
    let current = all.last { $0.date <= now } ?? all[0]
    return [MomentEntry(date: now, moment: current.moment)] + all.filter { $0.date > now }
  }
}

/// The tones of `lib/theme.dart` and `lib/extensions.dart`.
struct Tones {
  let background, ink, muted, focus, rest: Color

  init(_ scheme: ColorScheme) {
    let dark = scheme == .dark
    background = Color(hex: dark ? 0x1E1C1A : 0xFFFFFF)
    ink = Color(hex: dark ? 0xF5F2EE : 0x1C1917)
    muted = Color(hex: dark ? 0xA8A29A : 0x6B6560)
    focus = Color(hex: dark ? 0xF5A524 : 0xB45309)
    rest = Color(hex: dark ? 0x14B8A6 : 0x0F766E)
  }
}

extension Color {
  init(hex: UInt32) {
    self.init(
      red: Double(hex >> 16 & 0xFF) / 255,
      green: Double(hex >> 8 & 0xFF) / 255,
      blue: Double(hex & 0xFF) / 255)
  }
}

struct FlowdoWidgetView: View {
  let moment: Moment
  @Environment(\.colorScheme) private var scheme

  var body: some View {
    let tones = Tones(scheme)
    let accent = moment.isBreak ? tones.rest : tones.focus
    VStack(alignment: .leading, spacing: 4) {
      if let countdown = moment.countdown {
        heading(accent)
        Spacer(minLength: 0)
        time(Text(timerInterval: countdown, countsDown: true), tones.ink)
        ProgressView(timerInterval: countdown, countsDown: true) {
        } currentValueLabel: {
        }
        .tint(accent)
        subtitle(tones.muted)
      } else if let paused = moment.time {
        heading(accent)
        Spacer(minLength: 0)
        time(Text(paused), tones.muted)
        subtitle(tones.muted)
      } else {
        Image(systemName: "timer")
          .font(.system(size: 34, weight: .semibold))
          .foregroundStyle(accent)
          .widgetAccentable()
          .accessibilityHidden(true)
        Spacer(minLength: 0)
        Text(moment.label)
          .font(.headline)
          .foregroundStyle(tones.ink)
          .minimumScaleFactor(0.7)
          .lineLimit(2)
      }
    }
    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
    .containerBackground(tones.background, for: .widget)
    .widgetURL(URL(string: "flowdo://app/widget"))
  }

  private func heading(_ color: Color) -> some View {
    Text(moment.label)
      .font(.headline)
      .foregroundStyle(color)
      .lineLimit(1)
      .minimumScaleFactor(0.7)
      .widgetAccentable()
  }

  private func time(_ text: Text, _ color: Color) -> some View {
    text
      .font(.system(size: 38, weight: .bold, design: .rounded))
      .monospacedDigit()
      .foregroundStyle(color)
      .lineLimit(1)
      .minimumScaleFactor(0.5)
  }

  @ViewBuilder
  private func subtitle(_ color: Color) -> some View {
    if let title = moment.title {
      Text(title)
        .font(.footnote)
        .foregroundStyle(color)
        .lineLimit(1)
    }
  }
}

@main
struct FlowdoWidget: Widget {
  var body: some WidgetConfiguration {
    StaticConfiguration(kind: "FlowdoWidget", provider: Provider()) { entry in
      FlowdoWidgetView(moment: entry.moment)
    }
    .configurationDisplayName("Flowdo")
    .supportedFamilies([.systemSmall])
  }
}
