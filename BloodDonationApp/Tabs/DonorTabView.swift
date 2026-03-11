import SwiftUI

struct DonorTabView: View {
    var body: some View {
        TabView {
            DonorHomeView()
                .tabItem {
                    Label("Главная", systemImage: "house")
                }
            
            BloodCenterView()
                .tabItem {
                    Label("Центр крови", systemImage: "cross.case.fill")
                }
            
            DonorRequestsView()
                .tabItem {
                    Label("Заявки", systemImage: "drop.fill")
                }
            
            DonorProfileView()
                .tabItem {
                    Label("Профиль", systemImage: "person.crop.circle")
                }
        }
    }
}

#Preview {
    DonorTabView()
}
