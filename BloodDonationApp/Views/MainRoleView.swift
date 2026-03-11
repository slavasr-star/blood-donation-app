import SwiftUI

struct MainRoleView: View {
    @EnvironmentObject var session: AppSession
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                Text("Blood Donation App")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                
                Text("Добро пожаловать, \(session.currentUserName)")
                    .font(.title3)
                    .multilineTextAlignment(.center)
                
                Text("Выберите роль")
                    .font(.title3)
                
                VStack(spacing: 12) {
                    NavigationLink("Донор") {
                        DonorHomeView()
                    }
                    .buttonStyle(.borderedProminent)
                    
                    NavigationLink("Пациент") {
                        PatientHomeView()
                    }
                    .buttonStyle(.borderedProminent)
                    
                    NavigationLink("Врач") {
                        DoctorHomeView()
                    }
                    .buttonStyle(.borderedProminent)
                    
                    NavigationLink("Админ") {
                        AdminHomeView()
                    }
                    .buttonStyle(.borderedProminent)
                }
                
                Button("Logout") {
                    session.logout()
                }
                .buttonStyle(.bordered)
                .padding(.top, 20)
            }
            .padding()
        }
    }
}

#Preview {
    MainRoleView()
}
