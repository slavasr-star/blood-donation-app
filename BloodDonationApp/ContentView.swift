import SwiftUI

struct ContentView: View {
    @EnvironmentObject var session: AppSession
    
    var body: some View {
        Group {
            if session.isLoggedIn {
                roleBasedRootView
            } else {
                LoginView()
            }
        }
    }
    
    @ViewBuilder
    var roleBasedRootView: some View {
        switch session.currentUserRole {
        case "donor":
            DonorTabView()
        case "patient":
            PatientTabView()
        case "doctor":
            DoctorTabView()
        case "admin":
            AdminTabView()
        default:
            LoginView()
        }
    }
}

#Preview {
    ContentView()
}
