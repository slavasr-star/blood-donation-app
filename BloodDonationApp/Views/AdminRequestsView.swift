import SwiftUI
import SwiftData

struct AdminRequestsView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \BloodRequest.createdAt, order: .reverse) private var requests: [BloodRequest]
    
    var body: some View {
        NavigationStack {
            Group {
                if requests.isEmpty {
                    Text("Заявок пока нет")
                        .font(.title3)
                        .padding()
                } else {
                    List {
                        ForEach(requests) { request in
                            VStack(alignment: .leading, spacing: 8) {
                                Text("\(request.bloodType) \(request.rhFactor)")
                                    .font(.headline)
                                
                                Text("Пациент: \(request.patientName)")
                                Text("Логин пациента: \(request.patientEmail)")
                                Text("Город: \(request.city)")
                                Text("Центр: \(request.centerName)")
                                Text("Срочность: \(request.urgency)")
                                Text("Статус: \(request.status)")
                                
                                if !request.notes.isEmpty {
                                    Text("Комментарий: \(request.notes)")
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
                            .padding(.vertical, 6)
                        }
                        .onDelete(perform: deleteRequests)
                    }
                }
            }
            .navigationTitle("Заявки")
            .toolbar {
                EditButton()
            }
        }
    }
    
    func deleteRequests(at offsets: IndexSet) {
        for index in offsets {
            let request = requests[index]
            modelContext.delete(request)
        }
        
        do {
            try modelContext.save()
        } catch {
            print("Ошибка удаления заявки")
        }
    }
}

#Preview {
    AdminRequestsView()
}
