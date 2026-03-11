import SwiftUI

struct PatientTabView: View {
    var body: some View {
        TabView {
            PatientHomeView()
                .tabItem {
                    Label("Главная", systemImage: "house")
                }
            
            BloodCenterView()
                .tabItem {
                    Label("Центр крови", systemImage: "cross.case.fill")
                }
            
            PatientRequestsView()
                .tabItem {
                    Label("Мои заявки", systemImage: "drop.fill")
                }
            
            PatientProfileView()
                .tabItem {
                    Label("Профиль", systemImage: "person.crop.circle")
                }
        }
    }
}

#Preview {
    PatientTabView()
}
