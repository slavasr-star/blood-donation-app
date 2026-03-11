import SwiftUI
import SwiftData

struct EditDoctorProfileView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext
    
    let user: User
    
    @State private var fullName: String
    @State private var city: String
    @State private var phone: String
    
    @State private var errorMessage = ""
    
    init(user: User) {
        self.user = user
        _fullName = State(initialValue: user.fullName)
        _city = State(initialValue: user.city)
        _phone = State(initialValue: user.phone)
    }
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Основные данные") {
                    TextField("ФИО", text: $fullName)
                    TextField("Город", text: $city)
                    TextField("Телефон", text: $phone)
                        .keyboardType(.phonePad)
                    
                    HStack {
                        Text("Центр крови")
                        Spacer()
                        Text(user.centerName)
                            .foregroundStyle(.secondary)
                    }
                }
                
                if !errorMessage.isEmpty {
                    Section {
                        Text(errorMessage)
                            .foregroundColor(.red)
                    }
                }
            }
            .navigationTitle("Редактировать")
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Отмена") {
                        dismiss()
                    }
                }
                
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Сохранить") {
                        saveProfile()
                    }
                }
            }
        }
    }
    
    func saveProfile() {
        let trimmedName = fullName.trimmingCharacters(in: .whitespacesAndNewlines)
        let trimmedCity = city.trimmingCharacters(in: .whitespacesAndNewlines)
        let trimmedPhone = phone.trimmingCharacters(in: .whitespacesAndNewlines)
        
        guard !trimmedName.isEmpty, !trimmedCity.isEmpty, !trimmedPhone.isEmpty else {
            errorMessage = "Заполни все поля"
            return
        }
        
        user.fullName = trimmedName
        user.city = trimmedCity
        user.phone = trimmedPhone
        
        do {
            try modelContext.save()
            dismiss()
        } catch {
            errorMessage = "Не удалось сохранить изменения"
        }
    }
}

#Preview {
    Text("Preview")
}
