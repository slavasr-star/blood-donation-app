import SwiftUI
import SwiftData

struct PatientHomeView: View {
    @EnvironmentObject var session: AppSession
    @Query private var allRequests: [BloodRequest]
    
    var myRequests: [BloodRequest] {
        allRequests.filter { $0.patientEmail == session.currentUserEmail }
    }
    
    var activeCount: Int {
        myRequests.filter { $0.status != "Подтверждена врачом" }.count
    }
    
    var approvedCount: Int {
        myRequests.filter { $0.status == "Подтверждена врачом" }.count
    }
    
    var highlightedRequest: BloodRequest? {
        myRequests.first { $0.status == "На рассмотрении врача" } ?? myRequests.first
    }
    
    var body: some View {
        NavigationStack {
            ZStack {
                AppColors.background.ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 20) {
                        ZStack(alignment: .bottomLeading) {
                            LinearGradient(
                                colors: [Color(red: 0.84, green: 0.07, blue: 0.18), Color(red: 0.98, green: 0.33, blue: 0.34)],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                            
                            VStack(alignment: .leading, spacing: 12) {
                                Text("Пациент")
                                    .font(.headline)
                                    .foregroundStyle(.white.opacity(0.88))
                                
                                Text(session.currentUserName)
                                    .font(.system(size: 30, weight: .bold))
                                    .foregroundStyle(.white)
                                
                                Text("Следите за обращениями, статусами и центром крови в одном окне")
                                    .foregroundStyle(.white.opacity(0.92))
                            }
                            .padding(24)
                        }
                        .frame(height: 230)
                        .clipShape(RoundedRectangle(cornerRadius: 30))
                        .shadow(color: AppColors.primary.opacity(0.18), radius: 24, x: 0, y: 12)
                        
                        HStack(spacing: 14) {
                            statCard(title: "Активные", value: "\(activeCount)", icon: "waveform.path.ecg")
                            statCard(title: "Подтверждено", value: "\(approvedCount)", icon: "checkmark.seal.fill")
                        }
                        
                        if let request = highlightedRequest {
                            VStack(alignment: .leading, spacing: 12) {
                                Text("Главный статус")
                                    .font(.headline)
                                
                                Text("Заявка: \(request.bloodType) \(request.rhFactor)")
                                    .font(.title3.bold())
                                
                                Text("Статус: \(request.status)")
                                Text("Центр: \(request.centerName)")
                                
                                if let doctorName = request.doctorName {
                                    Text("Врач: \(doctorName)")
                                }
                            }
                            .sectionCard()
                        }
                        
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Что делать дальше")
                                .font(.headline)
                            Text("Откройте «Мои заявки», чтобы создать новое обращение или проверить текущий прогресс.")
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
    PatientHomeView()
}
