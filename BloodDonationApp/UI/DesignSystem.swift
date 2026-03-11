import SwiftUI

struct AppColors {
    static let background = Color(red: 0.96, green: 0.97, blue: 0.99)
    static let card = Color.white
    static let primary = Color(red: 0.82, green: 0.05, blue: 0.18)
    static let secondaryText = Color.gray
    static let success = Color.green
    static let warning = Color.orange
}

struct SectionCardModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .padding()
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(AppColors.card)
            .clipShape(RoundedRectangle(cornerRadius: 24))
            .shadow(color: .black.opacity(0.06), radius: 18, x: 0, y: 8)
    }
}

extension View {
    func sectionCard() -> some View {
        modifier(SectionCardModifier())
    }
}
