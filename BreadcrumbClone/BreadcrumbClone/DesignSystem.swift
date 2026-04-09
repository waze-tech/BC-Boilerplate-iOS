import SwiftUI

extension Color {
    static let screenBackground = Color(red: 0.94, green: 0.96, blue: 0.99)
    static let ink = Color(red: 0.23, green: 0.23, blue: 0.33)
    static let secondaryText = Color(red: 0.44, green: 0.46, blue: 0.62)
    static let actionFill = Color(red: 0.98, green: 0.72, blue: 0.30)
    static let checkout = Color(red: 0.88, green: 0.41, blue: 0.39)
    static let badge = Color(red: 0.90, green: 0.45, blue: 0.42)
    static let separator = Color(red: 0.91, green: 0.92, blue: 0.94)
    static let cardShadow = Color.black.opacity(0.08)
}

struct PrototypeCard<Content: View>: View {
    @ViewBuilder var content: Content

    var body: some View {
        content
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(.white)
            .clipShape(RoundedRectangle(cornerRadius: 14))
            .shadow(color: .cardShadow, radius: 12, y: 4)
    }
}

struct PrimaryActionButton: View {
    let title: String
    let systemName: String
    var action: () -> Void = {}

    var body: some View {
        Button(action: action) {
            HStack(spacing: 16) {
                Image(systemName: systemName)
                    .font(.system(size: 34, weight: .medium))
                    .frame(width: 34)

                Text(title)
                    .font(.system(size: 25, weight: .semibold))
                    .multilineTextAlignment(.center)
                    .lineSpacing(-1)
            }
            .foregroundStyle(Color.ink)
            .frame(maxWidth: .infinity)
            .frame(height: 80)
            .background(Color.actionFill)
            .clipShape(RoundedRectangle(cornerRadius: 10))
            .shadow(color: .black.opacity(0.10), radius: 8, y: 4)
        }
        .buttonStyle(.plain)
    }
}

struct SecondaryActionButton: View {
    let title: String
    let systemName: String
    var action: () -> Void = {}

    var body: some View {
        Button(action: action) {
            HStack {
                Image(systemName: systemName)
                    .font(.system(size: 33, weight: .medium))
                    .frame(width: 42)

                Spacer()

                Text(title)
                    .font(.system(size: 27, weight: .semibold))

                Spacer()
            }
            .foregroundStyle(Color.ink)
            .padding(.horizontal, 18)
            .frame(maxWidth: .infinity)
            .frame(height: 74)
            .overlay {
                RoundedRectangle(cornerRadius: 10)
                    .stroke(Color.ink, lineWidth: 2)
            }
        }
        .buttonStyle(.plain)
    }
}

struct SectionShell<Content: View>: View {
    let title: String
    let subtitle: String
    @ViewBuilder var content: Content

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: 18) {
                VStack(alignment: .leading, spacing: 8) {
                    Text(title)
                        .font(.system(size: 34, weight: .bold))
                        .foregroundStyle(Color.ink)

                    Text(subtitle)
                        .font(.system(size: 18, weight: .medium))
                        .foregroundStyle(Color.secondaryText)
                }

                content
            }
            .padding(18)
            .padding(.bottom, 24)
        }
        .background(Color.screenBackground.ignoresSafeArea())
        .navigationBarTitleDisplayMode(.inline)
    }
}
