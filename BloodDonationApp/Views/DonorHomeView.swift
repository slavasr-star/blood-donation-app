import SwiftUI
import SwiftData

struct DonorHomeView: View {
    @EnvironmentObject var session: AppSession
    @Query private var requests: [BloodRequest]
    
    var myAccepted: [BloodRequest] {
        requests.filter { $0.donorName == session.currentUserName }
    }
    
    var waitingDoctorCount: Int {
        myAccepted.filter { $0.status == "На рассмотрении врача" }.count
    }
    
    var approvedCount: Int {
        myAccepted.filter { $0.status == "Подтверждена врачом" }.count
    }
    
    var body: some View {
        NavigationStack {
            ZStack {
                AppColors.background.ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 20) {
                        ZStack(alignment: .bottomLeading) {
                            LinearGradient(
                                colors: [Color(red: 0.75, green: 0.05, blue: 0.16), Color(red: 0.96, green: 0.26, blue: 0.30)],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                            
                            VStack(alignment: .leading, spacing: 12) {
                                Text("Донор")
                                    .font(.headline)
                                    .foregroundStyle(.white.opacity(0.88))
                                
                                Text(session.currentUserName)
                                    .font(.system(size: 30, weight: .bold))
                                    .foregroundStyle(.white)
                                
                                Text("Выбирайте заявки, центр крови и отслеживайте подтверждение врача")
                                    .foregroundStyle(.white.opacity(0.92))
                            }
                            .padding(24)
                        }
                        .frame(height: 230)
                        .clipShape(RoundedRectangle(cornerRadius: 30))
                        .shadow(color: AppColors.primary.opacity(0.18), radius: 24, x: 0, y: 12)
                        
                        HStack(spacing: 14) {
                            statCard(title: "Ждут врача", value: "\(waitingDoctorCount)", icon: "hourglass")
                            statCard(title: "Подтверждено", value: "\(approvedCount)", icon: "heart.fill")
                        }
                        
                        if let lastRequest = myAccepted.first {
                            VStack(alignment: .leading, spacing: 12) {
                                Text("Последний отклик")
                                    .font(.headline)
                                
                                Text("\(lastRequest.bloodType) \(lastRequest.rhFactor)")
                                    .font(.title3.bold())
                                
                                Text("Центр: \(lastRequest.centerName)")
                                Text("Статус: \(lastRequest.status)")
                                Text("Пациент: \(lastRequest.patientName)")
                            }
                            .sectionCard()
                        }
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
    DonorHomeView()
}
