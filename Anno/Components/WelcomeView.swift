import SwiftUI

/// Keep both language names legible even when the currently selected language is unfamiliar.
struct LanguageChoice: View {
    @Binding var language: LanguageMode
    @Environment(\.dynamicTypeSize) private var size

    var body: some View {
        let layout = size >= .xxLarge
            ? AnyLayout(VStackLayout(spacing: 10))
            : AnyLayout(HStackLayout(spacing: 10))
        layout {
            choice(.vietnamese, "Tiếng Việt")
            choice(.english, "English")
        }
        .sensoryFeedback(.selection, trigger: language)
    }

    private func choice(_ value: LanguageMode, _ name: String) -> some View {
        let selected = language == value
        return Button {
            language = value
        } label: {
            HStack(spacing: 6) {
                if selected {
                    Image(systemName: "checkmark")
                        .accessibilityHidden(true)
                }
                Text(name)
                    .fixedSize(horizontal: false, vertical: true)
                    .environment(\.locale, Locale(identifier: value == .vietnamese ? "vi" : "en"))
            }
            .font(.headline)
            .foregroundStyle(selected ? AnnoTheme.goldLeaf : AnnoTheme.vellum)
            .padding(8)
            .frame(maxWidth: .infinity, minHeight: 52)
            .background(AnnoTheme.choir, in: RoundedRectangle(cornerRadius: 14))
            .overlay {
                RoundedRectangle(cornerRadius: 14)
                    .strokeBorder(selected ? AnnoTheme.goldLeaf : AnnoTheme.incense, lineWidth: selected ? 2 : 1)
            }
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel(name)
        .accessibilityAddTraits(selected ? .isSelected : [])
        .accessibilityIdentifier("language." + value.rawValue)
    }
}

struct WelcomeView: View {
    @Binding var language: LanguageMode
    let hasToday: Bool
    let onRead: () -> Void
    let onPilgrimage: () -> Void
    private var vi: Bool { language == .vietnamese }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                Label("Anno", systemImage: "cross")
                    .font(Typography.title2BoldSerif)
                    .foregroundStyle(AnnoTheme.goldLeaf)

                LanguageChoice(language: $language)
                Text(vi ? "Xin chào!" : "Welcome!")
                    .font(Typography.largeTitleBoldSerif)
                    .accessibilityAddTraits(.isHeader)
                VStack(spacing: 14) {
                    destination(
                        hasToday
                            ? (vi ? "Đọc bài hôm nay" : "Read today’s entry")
                            : (vi ? "Xem các bài đọc" : "Browse readings"),
                        symbol: "book", primary: true, action: onRead
                    )
                    .accessibilityIdentifier("welcome.begin")
                    destination(
                        vi ? "Hành hương" : "Pilgrimage",
                        symbol: "figure.walk", primary: false, action: onPilgrimage
                    )
                    .accessibilityIdentifier("welcome.pilgrimage")
                }
                Text(vi
                     ? "Không cần đăng nhập hay bật định vị."
                     : "No sign-in or location access needed.")
                    .font(.body)
                Text(vi
                     ? "Bài đọc từ ngày 3 tháng 7 đến ngày 31 tháng 12 năm 2026. Một số bài chỉ có tiếng Anh."
                     : "Readings from July 3 to December 31, 2026. Some are only in English.")
                    .font(.body)
                    .foregroundStyle(AnnoTheme.gilt)
            }
            .foregroundStyle(AnnoTheme.vellum)
            .fixedSize(horizontal: false, vertical: true)
            .padding(24)
            .frame(maxWidth: 560)
            .frame(maxWidth: .infinity)
        }
        .background(AnnoTheme.narthex)
    }

    private func destination(_ name: String, symbol: String, primary: Bool, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            HStack(spacing: 12) {
                Image(systemName: symbol).accessibilityHidden(true)
                Text(name)
                    .multilineTextAlignment(.leading)
                    .fixedSize(horizontal: false, vertical: true)
                Spacer(minLength: 0)
                Image(systemName: "chevron.right").accessibilityHidden(true)
            }
            .font(.title3.weight(.semibold))
            .padding(.horizontal, 16)
            .frame(minHeight: 34)
        }
        .buttonStyle(AnnoGildedButtonStyle(prominent: primary))
    }
}

/// Button style matching Anno's restrained gilded aesthetic.
struct AnnoGildedButtonStyle: ButtonStyle {
    var prominent: Bool = false

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(Typography.headlineSerif)
            .foregroundStyle(prominent ? AnnoTheme.narthex : AnnoTheme.goldLeaf)
            .padding(.vertical, 14)
            .frame(maxWidth: .infinity)
            .background(
                RoundedRectangle(cornerRadius: AnnoTheme.radiusCard, style: .continuous)
                    .fill(prominent ? AnnoTheme.goldLeaf : AnnoTheme.choir)
                    .overlay(
                        RoundedRectangle(cornerRadius: AnnoTheme.radiusCard, style: .continuous)
                            .stroke(AnnoTheme.ash, lineWidth: 1)
                    )
            )
            .scaleEffect(configuration.isPressed ? 0.98 : 1.0)
            .animation(.easeOut(duration: 0.1), value: configuration.isPressed)
    }
}

#Preview {
    WelcomeView(language: .constant(.vietnamese), hasToday: true, onRead: {}, onPilgrimage: {})
        .preferredColorScheme(.dark)
}
