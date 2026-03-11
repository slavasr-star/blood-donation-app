import SwiftUI
import SwiftData

struct DoctorRequestsView: View {
    @Environment(\.modelContext) private var modelContext
    @EnvironmentObject var session: AppSession
    @Query(sort: \BloodRequest.createdAt, order: .reverse) private var requests: [BloodRequest]
    
    var doctorRequests: [BloodRequest] {
        requests.filter {
            $0.centerName == session.currentUserCenter ||
            $0.doctorName == session.currentUserName
        }
    }
    
    var body: some View {
        NavigationStack {
            ZStack {
                AppColors.background.ignoresSafeArea()
                
                if doctorRequests.isEmpty {
                    VStack(spacing: 16) {
                        Image(systemName: "cross.case")
                            .font(.system(size: 54))
                            .foregroundStyle(AppColors.primary)
                        
                        Text("Заявок по вашему центру пока нет")
                            .font(.title3.bold())
                        
                        if !session.currentUserCenter.isEmpty {
                            Text("Центр: \(session.currentUserCenter)")
                                .foregroundStyle(AppColors.secondaryText)
                        }
                    }
                    .padding()
                } else {
                    ScrollView {
                        VStack(spacing: 16) {
                            ForEach(doctorRequests) { request in
                                VStack(alignment: .leading, spacing: 12) {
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
                                    
                                    Text("Пациент: \(request.patientName)")
                                    Text("Город: \(request.city)")
                                    Text("Центр: \(request.centerName)")
                                    Text("Срочность: \(request.urgency)")
                                    
                                    if let donorName = request.donorName {
                                        Text("Донор: \(donorName)")
                                    }
                                    
                                    if let doctorName = request.doctorName, !doctorName.isEmpty {
                                        Text("Назначенный врач: \(doctorName)")
                                    }
                                    
                                    if !request.notes.isEmpty {
                                        Text(request.notes)
                                            .foregroundStyle(AppColors.secondaryText)
                                    }
                                    
                                    if request.status == "На рассмотрении врача" {
                                        Button {
                                            approveRequest(request)
                                        } label: {
                                            Text("Подтвердить")
                                                .font(.headline)
                                                .foregroundStyle(.white)
                                                .frame(maxWidth: .infinity)
                                                .padding(.vertical, 14)
                                                .background(AppColors.primary)
                                                .clipShape(RoundedRectangle(cornerRadius: 16))
                                        }
                                    }
                                }
                                .sectionCard()
                            }
                        }
                        .padding()
                    }
                }
            }
            .navigationTitle("Заявки")
        }
    }
    
    func approveRequest(_ request: BloodRequest) {
        request.status = "Подтверждена врачом"
        request.doctorName = session.currentUserName
        request.doctorComment = "Заявка проверена и подтверждена врачом"
        
        do {
            try modelContext.save()
        } catch {
            print("Ошибка подтверждения")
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
    DoctorRequestsView()
}
