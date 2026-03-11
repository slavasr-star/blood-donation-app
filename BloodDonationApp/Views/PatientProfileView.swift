import SwiftUI
import SwiftData

struct PatientProfileView: View {
    @EnvironmentObject var session: AppSession
    @Query private var users: [User]
    
    @State private var showEditSheet = false
    
    var currentUser: User? {
        users.first { $0.id == session.currentUserId }
    }
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                if let user = currentUser {
                    Text("Профиль пациента")
                        .font(.title)
                        .fontWeight(.bold)
                    
                    infoRow(title: "ФИО", value: user.fullName)
                    infoRow(title: "Почта", value: user.email)
                    infoRow(title: "Группа крови", value: user.bloodType)
                    infoRow(title: "Резус-фактор", value: user.rhFactor)
                    infoRow(title: "Город", value: user.city)
                    infoRow(title: "Телефон", value: user.phone)
                    
                    Button("Редактировать") {
                        showEditSheet = true
                    }
                    .buttonStyle(.borderedProminent)
                    .padding(.top, 8)
                    
                    Button("Выйти") {
                        session.logout()
                    }
                    .buttonStyle(.bordered)
                    .padding(.top, 8)
                    .sheet(isPresented: $showEditSheet) {
                        EditPatientProfileView(user: user)
                    }
                } else {
                    Text("Пользователь не найден")
                }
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
            Text(value.isEmpty ? "-" : value)
                .multilineTextAlignment(.trailing)
        }
    }
}

#Preview {
    PatientProfileView()
}
