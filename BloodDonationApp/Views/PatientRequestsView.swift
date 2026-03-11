import SwiftUI
import SwiftData

struct PatientRequestsView: View {
    @EnvironmentObject var session: AppSession
    @Query(sort: \BloodRequest.createdAt, order: .reverse) private var allRequests: [BloodRequest]
    
    @State private var showCreateSheet = false
    
    var myRequests: [BloodRequest] {
        allRequests.filter { $0.patientEmail == session.currentUserEmail }
    }
    
    var body: some View {
        NavigationStack {
            ZStack {
                AppColors.background.ignoresSafeArea()
                
                Group {
                    if myRequests.isEmpty {
                        VStack(spacing: 16) {
                            Image(systemName: "drop.circle")
                                .font(.system(size: 54))
                                .foregroundStyle(AppColors.primary)
                            
                            Text("У вас пока нет заявок")
                                .font(.title3.bold())
                            
                            Text("Создайте первую заявку, чтобы начать поиск донора")
                                .foregroundStyle(AppColors.secondaryText)
                                .multilineTextAlignment(.center)
                            
                            Button("Создать заявку") {
                                showCreateSheet = true
                            }
                            .buttonStyle(.borderedProminent)
                        }
                        .padding()
                    } else {
                        ScrollView {
                            VStack(spacing: 16) {
                                ForEach(myRequests) { request in
                                    VStack(alignment: .leading, spacing: 10) {
                                        HStack {
                                            Text("\(request.bloodType) \(request.rhFactor)")
                                                .font(.headline)
                                            
                                            Spacer()
                                            
                                            Text(request.status)
                                                .font(.caption.weight(.semibold))
                                                .padding(.horizontal, 10)
                                                .padding(.vertical, 6)
                                                .background(statusColor(request.status).opacity(0.14))
                                                .clipShape(Capsule())
                                        }
                                        
                                        if request.status == "На рассмотрении врача" {
                                            HStack(spacing: 10) {
                                                Image(systemName: "bell.badge.fill")
                                                    .foregroundStyle(.orange)
                                                Text("Ваша заявка находится на рассмотрении врача \(request.doctorName ?? "")")
                                                    .font(.subheadline.weight(.semibold))
                                            }
                                            .padding()
                                            .frame(maxWidth: .infinity, alignment: .leading)
                                            .background(Color.orange.opacity(0.12))
                                            .clipShape(RoundedRectangle(cornerRadius: 16))
                                        }
                                        
                                        if request.status == "Подтверждена врачом" {
                                            HStack(spacing: 10) {
                                                Image(systemName: "checkmark.circle.fill")
                                                    .foregroundStyle(.green)
                                                Text("Заявка подтверждена врачом \(request.doctorName ?? "")")
                                                    .font(.subheadline.weight(.semibold))
                                            }
                                            .padding()
                                            .frame(maxWidth: .infinity, alignment: .leading)
                                            .background(Color.green.opacity(0.12))
                                            .clipShape(RoundedRectangle(cornerRadius: 16))
                                        }
                                        
                                        Text("Город: \(request.city)")
                                        Text("Центр крови: \(request.centerName)")
                                        Text("Срочность: \(request.urgency)")
                                        
                                        if !request.notes.isEmpty {
                                            Text("Комментарий: \(request.notes)")
                                                .foregroundStyle(AppColors.secondaryText)
                                        }
                                        
                                        if let donorName = request.donorName {
                                            Text("Донор: \(donorName)")
                                        }
                                        
                                        if let doctorName = request.doctorName {
                                            Text("Врач: \(doctorName)")
                                        }
                                        
                                        if let doctorComment = request.doctorComment,
                                           !doctorComment.isEmpty {
                                            Text("Комментарий врача: \(doctorComment)")
                                        }
                                    }
                                    .sectionCard()
                                }
                            }
                            .padding()
                        }
                    }
                }
            }
            .navigationTitle("Мои заявки")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showCreateSheet = true
                    } label: {
                        Image(systemName: "plus.circle.fill")
                            .font(.title3)
                            .foregroundStyle(AppColors.primary)
                    }
                }
            }
            .sheet(isPresented: $showCreateSheet) {
                CreateBloodRequestView()
            }
        }
    }
    
    func statusColor(_ status: String) -> Color {
        switch status {
        case "Новая":
            return .orange
        case "На рассмотрении врача":
            return .blue
        case "Подтверждена врачом":
            return .green
        default:
            return .gray
        }
    }
}

#Preview {
    PatientRequestsView()
}
