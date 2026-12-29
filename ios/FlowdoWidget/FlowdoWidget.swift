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
  /// How much of a paused phase is left, from 1 down to 0.
  var left: Double?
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

/// The tones of `lib/theme.dart` and `lib/extensions.dart`, on a soft wash of
/// the phase's own hue.
struct Tones {
  let top, bottom, ink, muted, accent: Color

  init(_ scheme: ColorScheme, isBreak: Bool) {
    let dark = scheme == .dark
    ink = Color(hex: dark ? 0xF5F2EE : 0x1C1917)
    muted = Color(hex: dark ? 0xA8A29A : 0x6B6560)
    if isBreak {
      accent = Color(hex: dark ? 0x14B8A6 : 0x0F766E)
      top = Color(hex: dark ? 0x1A1E1D : 0xF3FCFA)
      bottom = Color(hex: dark ? 0x0D332F : 0xD3F1EB)
    } else {
      accent = Color(hex: dark ? 0xF5A524 : 0xB45309)
      top = Color(hex: dark ? 0x1E1C1A : 0xFFFBF4)
      bottom = Color(hex: dark ? 0x3A2810 : 0xFDEFD9)
    }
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
    let tones = Tones(scheme, isBreak: moment.isBreak)
    Group {
      if let countdown = moment.countdown {
        dial(tones, Text(timerInterval: countdown, countsDown: true), tones.ink) {
          // The only ring that empties by itself between two moments.
          ProgressView(timerInterval: countdown, countsDown: true) {
          } currentValueLabel: {
          }
          .progressViewStyle(.circular)
          .tint(tones.accent)
        }
      } else if let paused = moment.time {
        dial(tones, Text(paused), tones.muted) {
          ProgressView(value: min(max(moment.left ?? 1, 0), 1))
            .progressViewStyle(.circular)
            .tint(tones.accent)
        }
      } else {
        VStack(spacing: 10) {
          FlowRing()
            .foregroundStyle(tones.accent)
            .widgetAccentable()
            .accessibilityHidden(true)
          Text(moment.label)
            .font(.system(.subheadline, design: .rounded, weight: .semibold))
            .foregroundStyle(tones.ink)
            .minimumScaleFactor(0.7)
            .lineLimit(1)
        }
      }
    }
    .frame(maxWidth: .infinity, maxHeight: .infinity)
    .containerBackground(for: .widget) {
      LinearGradient(
        colors: [tones.top, tones.bottom], startPoint: .top, endPoint: .bottom)
    }
    .widgetURL(URL(string: "flowdo://app/widget"))
  }

  /// The time in the middle of its ring, between the phase and the task.
  private func dial<Ring: View>(
    _ tones: Tones, _ time: Text, _ timeColor: Color, @ViewBuilder ring: () -> Ring
  ) -> some View {
    ZStack {
      ring()
        .widgetAccentable()
        .accessibilityHidden(true)
      VStack(spacing: 0) {
        Text(moment.label)
          .font(.system(.caption, design: .rounded, weight: .semibold))
          .foregroundStyle(tones.accent)
          .widgetAccentable()
        time
          .font(.system(size: 32, weight: .bold, design: .rounded))
          .monospacedDigit()
          .foregroundStyle(timeColor)
          .multilineTextAlignment(.center)
        if let title = moment.title {
          Text(title)
            .font(.system(.caption2, design: .rounded))
            .foregroundStyle(tones.muted)
            .padding(.horizontal, 10)
        }
      }
      .lineLimit(1)
      .minimumScaleFactor(0.5)
      .padding(.horizontal, 20)
    }
  }
}

/// The mark from the app icon.
struct FlowRing: View {
  var body: some View {
    GeometryReader { space in
      let side = min(space.size.width, space.size.height)
      let line = side * 0.125
      ZStack {
        Circle()
          .trim(from: 0, to: 0.92)
          .stroke(style: StrokeStyle(lineWidth: line, lineCap: .round))
          .rotationEffect(.degrees(135))
          .padding(line / 2)
        Circle()
          .stroke(lineWidth: side * 0.077)
          .frame(width: side * 0.235, height: side * 0.235)
      }
      .frame(width: side, height: side)
      .frame(maxWidth: .infinity, maxHeight: .infinity)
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
