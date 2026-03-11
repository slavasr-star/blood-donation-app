import SwiftUI
import SwiftData

struct AdminHomeView: View {
    @EnvironmentObject var session: AppSession
    @Query private var users: [User]
    @Query private var requests: [BloodRequest]
    
    var donorsCount: Int { users.filter { $0.role == "donor" }.count }
    var patientsCount: Int { users.filter { $0.role == "patient" }.count }
    var doctorsCount: Int { users.filter { $0.role == "doctor" }.count }
    var waitingDoctorCount: Int { requests.filter { $0.status == "На рассмотрении врача" }.count }
    var criticalCount: Int { requests.filter { $0.urgency == "Критическая" }.count }
    
    var body: some View {
        NavigationStack {
            ZStack {
                AppColors.background.ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 20) {
                        ZStack(alignment: .bottomLeading) {
                            LinearGradient(
                                colors: [Color.black.opacity(0.85), AppColors.primary],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                            
                            VStack(alignment: .leading, spacing: 12) {
                                Text("Администратор")
                                    .font(.headline)
                                    .foregroundStyle(.white.opacity(0.88))
                                
                                Text(session.currentUserName)
                                    .font(.system(size: 30, weight: .bold))
                                    .foregroundStyle(.white)
                                
                                Text("Управление пользователями, заявками и общей координацией платформы")
                                    .foregroundStyle(.white.opacity(0.92))
                            }
                            .padding(24)
                        }
                        .frame(height: 230)
                        .clipShape(RoundedRectangle(cornerRadius: 30))
                        .shadow(color: .black.opacity(0.18), radius: 24, x: 0, y: 12)
                        
                        HStack(spacing: 14) {
                            statCard(title: "Пользователи", value: "\(users.count)", icon: "person.3.fill")
                            statCard(title: "Критические", value: "\(criticalCount)", icon: "bolt.heart.fill")
                        }
                        
                        HStack(spacing: 14) {
                            statCard(title: "Врачи", value: "\(doctorsCount)", icon: "cross.case.fill")
                            statCard(title: "На проверке", value: "\(waitingDoctorCount)", icon: "stethoscope")
                        }
                        
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Система")
                                .font(.headline)
                            Text("Доноры: \(donorsCount)")
                            Text("Пациенты: \(patientsCount)")
                            Text("Всего заявок: \(requests.count)")
                        }
                        .sectionCard()
                    }
                    .padding()
                }
            }
            .navigationTitle("Главная")
        }
    }
    
    func statCard(title: String, value: String, icon: String) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundStyle(AppColors.primary)
            Text(value)
                .font(.system(size: 28, weight: .bold))
            Text(title)
                .foregroundStyle(AppColors.secondaryText)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 24))
        .shadow(color: .black.opacity(0.05), radius: 14, x: 0, y: 8)
    }
}

#Preview {
    AdminHomeView()
}
