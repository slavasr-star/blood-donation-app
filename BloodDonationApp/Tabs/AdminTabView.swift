import SwiftUI

struct AdminTabView: View {
    var body: some View {
        TabView {
            AdminHomeView()
                .tabItem {
                    Label("Главная", systemImage: "house")
                }
            
            AdminUsersView()
                .tabItem {
                    Label("Пользователи", systemImage: "person.3.fill")
                }
            
            AdminRequestsView()
                .tabItem {
                    Label("Заявки", systemImage: "list.bullet.rectangle")
                }
            
            AdminProfileView()
                .tabItem {
                    Label("Профиль", systemImage: "person.crop.circle")
                }
        }
    }
}

#Preview {
    AdminTabView()
}
