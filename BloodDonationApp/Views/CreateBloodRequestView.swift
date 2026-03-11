import SwiftUI
import SwiftData

struct CreateBloodRequestView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext
    @EnvironmentObject var session: AppSession
    
    @State private var bloodType = "I"
    @State private var rhFactor = "+"
    @State private var city = ""
    @State private var notes = ""
    @State private var urgency = "Средняя"
    @State private var centerName = "Городской центр крови"
    
    @State private var errorMessage = ""
    
    let bloodTypes = ["I", "II", "III", "IV"]
    let rhFactors = ["+", "-"]
    let urgencyLevels = ["Низкая", "Средняя", "Высокая", "Критическая"]
    let centers = [
        "Городской центр крови",
        "Областная станция переливания",
        "Клинический донорский пункт"
    ]
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Данные заявки") {
                    Picker("Группа крови", selection: $bloodType) {
                        ForEach(bloodTypes, id: \.self) { type in
                            Text(type)
                        }
                    }
                    
                    Picker("Резус-фактор", selection: $rhFactor) {
                        ForEach(rhFactors, id: \.self) { rh in
                            Text(rh)
                        }
                    }
                    
                    Picker("Срочность", selection: $urgency) {
                        ForEach(urgencyLevels, id: \.self) { level in
                            Text(level)
                        }
                    }
                    
                    Picker("Центр крови", selection: $centerName) {
                        ForEach(centers, id: \.self) { center in
                            Text(center)
                        }
                    }
                    
                    TextField("Город", text: $city)
                    
                    TextField("Комментарий", text: $notes, axis: .vertical)
                        .lineLimit(3...5)
                }
                
                if !errorMessage.isEmpty {
                    Section {
                        Text(errorMessage)
                            .foregroundColor(.red)
                    }
                }
            }
            .navigationTitle("Новая заявка")
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Отмена") {
                        dismiss()
                    }
                }
                
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Сохранить") {
                        saveRequest()
                    }
                }
            }
        }
    }
    
    func saveRequest() {
        let trimmedCity = city.trimmingCharacters(in: .whitespacesAndNewlines)
        let trimmedNotes = notes.trimmingCharacters(in: .whitespacesAndNewlines)
        
        guard !trimmedCity.isEmpty else {
            errorMessage = "Укажи город"
            return
        }
        
        let newRequest = BloodRequest(
            patientId: session.currentUserId,
            patientName: session.currentUserName,
            patientEmail: session.currentUserEmail,
            bloodType: bloodType,
            rhFactor: rhFactor,
            city: trimmedCity,
            notes: trimmedNotes,
            urgency: urgency,
            status: "Новая",
            centerName: centerName
        )
        
        modelContext.insert(newRequest)
        
        do {
            try modelContext.save()
            dismiss()
        } catch {
            errorMessage = "Не удалось сохранить заявку"
        }
    }
}

#Preview {
    CreateBloodRequestView()
}
