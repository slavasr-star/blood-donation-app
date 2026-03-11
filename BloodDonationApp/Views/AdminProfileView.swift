import SwiftUI

struct AdminProfileView: View {
    @EnvironmentObject var session: AppSession
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                Text("Профиль администратора")
                    .font(.title)
                    .fontWeight(.bold)
                
                infoRow(title: "Имя", value: session.currentUserName)
                infoRow(title: "Логин", value: session.currentUserEmail)
                infoRow(title: "Роль", value: "Администратор")
                
                Button("Выйти") {
                    session.logout()
                }
                .buttonStyle(.bordered)
                .padding(.top, 20)
            }
            .padding()
            .navigationTitle("Профиль")
        }
    }
    
    @ViewBuilder
    func infoRow(title: String, value: String) -> some View {
        HStack {
            Text("\(title):")
                .fontWeight(.semibold)
            Spacer()
            Text(value)
        }
    }
}

#Preview {
    AdminProfileView()
}
