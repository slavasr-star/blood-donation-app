import SwiftUI

struct DoctorTabView: View {
    var body: some View {
        TabView {
            DoctorHomeView()
                .tabItem {
                    Label("Главная", systemImage: "house")
                }
            
            BloodCenterView()
                .tabItem {
                    Label("Центр крови", systemImage: "cross.case.fill")
                }
            
            DoctorRequestsView()
                .tabItem {
                    Label("Заявки", systemImage: "stethoscope")
                }
            
            DoctorProfileView()
                .tabItem {
                    Label("Профиль", systemImage: "person.crop.circle")
                }
        }
        .tint(AppColors.primary)
    }
}

#Preview {
    DoctorTabView()
}
