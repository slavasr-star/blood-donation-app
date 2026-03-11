import SwiftUI
import SwiftData

struct DoctorHomeView: View {
    @EnvironmentObject var session: AppSession
    @Query private var requests: [BloodRequest]
    
    var currentCenter: String {
        session.currentUserCenter.isEmpty ? "Центр не указан" : session.currentUserCenter
    }
    
    var centerRequests: [BloodRequest] {
        requests.filter {
            $0.centerName == session.currentUserCenter ||
            $0.doctorName == session.currentUserName
        }
    }
    
    var waitingCount: Int {
        centerRequests.filter { $0.status == "На рассмотрении врача" }.count
    }
    
    var criticalCount: Int {
        centerRequests.filter { $0.urgency == "Критическая" }.count
    }
    
    var body: some View {
        NavigationStack {
            ZStack {
                AppColors.background.ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 20) {
                        ZStack(alignment: .bottomLeading) {
                            LinearGradient(
                                colors: [Color(red: 0.66, green: 0.04, blue: 0.15), Color(red: 0.90, green: 0.22, blue: 0.28)],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                            
                            VStack(alignment: .leading, spacing: 12) {
                                Text("Врач")
                                    .font(.headline)
                                    .foregroundStyle(.white.opacity(0.88))
                                
                                Text(session.currentUserName)
                                    .font(.system(size: 30, weight: .bold))
                                    .foregroundStyle(.white)
                                
                                Text("Центр: \(currentCenter)")
                                    .foregroundStyle(.white.opacity(0.95))
                                
                                Text("Контролируйте заявки именно вашего центра крови")
                                    .foregroundStyle(.white.opacity(0.92))
                            }
                            .padding(24)
                        }
                        .frame(height: 250)
                        .clipShape(RoundedRectangle(cornerRadius: 30))
                        .shadow(color: AppColors.primary.opacity(0.18), radius: 24, x: 0, y: 12)
                        
                        HStack(spacing: 14) {
                            statCard(title: "На проверке", value: "\(waitingCount)", icon: "stethoscope")
                            statCard(title: "Критические", value: "\(criticalCount)", icon: "exclamationmark.triangle.fill")
                        }
                        
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Приоритет врача")
                                .font(.headline)
                            Text("Во вкладке «Заявки» отображаются обращения, назначенные вашему центру крови.")
                                .foregroundStyle(AppColors.secondaryText)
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
    DoctorHomeView()
}
