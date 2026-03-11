import SwiftUI
import SwiftData

struct DonorRequestsView: View {
    @Environment(\.modelContext) private var modelContext
    @EnvironmentObject var session: AppSession
    @Query(sort: \BloodRequest.createdAt, order: .reverse) private var requests: [BloodRequest]
    @Query private var users: [User]
    
    @State private var selectedRequest: BloodRequest?
    @State private var showCenterSheet = false
    @State private var selectedCenter = "Городской центр крови"
    @State private var showSuccessBanner = false
    @State private var successMessage = ""
    
    let centers = [
        "Городской центр крови",
        "Областная станция переливания",
        "Клинический донорский пункт"
    ]
    
    var availableRequests: [BloodRequest] {
        requests.filter { $0.status == "Новая" }
    }
    
    var body: some View {
        NavigationStack {
            ZStack(alignment: .top) {
                AppColors.background.ignoresSafeArea()
                
                if availableRequests.isEmpty {
                    VStack(spacing: 16) {
                        Image(systemName: "heart.text.square")
                            .font(.system(size: 54))
                            .foregroundStyle(AppColors.primary)
                        
                        Text("Доступных заявок пока нет")
                            .font(.title3.bold())
                    }
                    .padding()
                } else {
                    ScrollView {
                        VStack(spacing: 16) {
                            ForEach(availableRequests) { request in
                                VStack(alignment: .leading, spacing: 12) {
                                    HStack {
                                        Text("\(request.bloodType) \(request.rhFactor)")
                                            .font(.headline)
                                        
                                        Spacer()
                                        
                                        Text(request.urgency)
                                            .font(.caption.weight(.semibold))
                                            .padding(.horizontal, 10)
                                            .padding(.vertical, 6)
                                            .background(urgencyColor(request.urgency).opacity(0.16))
                                            .clipShape(Capsule())
                                    }
                                    
                                    Text("Пациент: \(request.patientName)")
                                    Text("Город: \(request.city)")
                                    Text("Центр: \(request.centerName)")
                                    
                                    if !request.notes.isEmpty {
                                        Text(request.notes)
                                            .foregroundStyle(AppColors.secondaryText)
                                    }
                                    
                                    Button {
                                        selectedRequest = request
                                        selectedCenter = request.centerName
                                        showCenterSheet = true
                                    } label: {
                                        Text("Откликнуться")
                                            .font(.headline)
                                            .foregroundStyle(.white)
                                            .frame(maxWidth: .infinity)
                                            .padding(.vertical, 14)
                                            .background(AppColors.primary)
                                            .clipShape(RoundedRectangle(cornerRadius: 16))
                                    }
                                }
                                .sectionCard()
                            }
                        }
                        .padding()
                    }
                }
                
                if showSuccessBanner {
                    HStack(spacing: 12) {
                        Image(systemName: "checkmark.circle.fill")
                            .foregroundStyle(.green)
                            .font(.title3)
                        
                        Text(successMessage)
                            .font(.subheadline.weight(.semibold))
                    }
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.white)
                    .clipShape(RoundedRectangle(cornerRadius: 18))
                    .shadow(color: .black.opacity(0.08), radius: 16, x: 0, y: 8)
                    .padding()
                    .transition(.move(edge: .top).combined(with: .opacity))
                }
            }
            .navigationTitle("Заявки")
            .animation(.easeInOut, value: showSuccessBanner)
            .sheet(isPresented: $showCenterSheet) {
                NavigationStack {
                    VStack(spacing: 20) {
                        Text("Выберите центр крови")
                            .font(.title2.bold())
                            .frame(maxWidth: .infinity, alignment: .leading)
                        
                        Picker("Центр крови", selection: $selectedCenter) {
                            ForEach(centers, id: \.self) { center in
                                Text(center)
                            }
                        }
                        .pickerStyle(.wheel)
                        
                        Button {
                            if let request = selectedRequest {
                                acceptRequest(request)
                            }
                        } label: {
                            Text("Подтвердить отклик")
                                .font(.headline)
                                .foregroundStyle(.white)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(AppColors.primary)
                                .clipShape(RoundedRectangle(cornerRadius: 18))
                        }
                        
                        Spacer()
                    }
                    .padding()
                    .navigationTitle("Центр")
                    .toolbar {
                        ToolbarItem(placement: .topBarLeading) {
                            Button("Отмена") {
                                showCenterSheet = false
                            }
                        }
                    }
                }
                .presentationDetents([.medium])
            }
        }
    }
    
    func acceptRequest(_ request: BloodRequest) {
        let doctorForCenter = users.first {
            $0.role == "doctor" && $0.centerName == selectedCenter
        }
        
        request.donorName = session.currentUserName
        request.centerName = selectedCenter
        request.doctorName = doctorForCenter?.fullName
        request.status = "На рассмотрении врача"
        
        do {
            try modelContext.save()
            showCenterSheet = false
            selectedRequest = nil
            
            successMessage = "Заявка передана врачу \(doctorForCenter?.fullName ?? "центра крови")"
            showSuccessBanner = true
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) {
                showSuccessBanner = false
            }
        } catch {
            print("Ошибка сохранения отклика")
        }
    }
    
    func urgencyColor(_ urgency: String) -> Color {
        switch urgency {
        case "Критическая":
            return .red
        case "Высокая":
            return .orange
        case "Средняя":
            return .blue
        default:
            return .green
        }
    }
}

#Preview {
    DonorRequestsView()
}
