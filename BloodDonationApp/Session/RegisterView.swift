import SwiftUI
import SwiftData

struct RegisterView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext
    @Query private var users: [User]
    
    @State private var fullName = ""
    @State private var email = ""
    @State private var password = ""
    @State private var role: String
    @State private var bloodType = "I"
    @State private var rhFactor = "+"
    @State private var city = ""
    @State private var phone = ""
    @State private var centerName = "Городской центр крови"
    
    @State private var errorMessage = ""
    @State private var successMessage = ""
    
    let bloodTypes = ["I", "II", "III", "IV"]
    let rhFactors = ["+", "-"]
    let centers = [
        "Городской центр крови",
        "Областная станция переливания",
        "Клинический донорский пункт"
    ]
    
    init(defaultRole: String = "patient") {
        _role = State(initialValue: defaultRole == "admin" ? "patient" : defaultRole)
    }
    
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color.white,
                    Color(red: 0.96, green: 0.97, blue: 0.99)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: 20) {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Регистрация")
                            .font(.system(size: 34, weight: .bold))
                        
                        Text("Создай профиль и начни пользоваться приложением")
                            .foregroundStyle(AppColors.secondaryText)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.top, 12)
                    
                    VStack(spacing: 16) {
                        customField(title: "ФИО", text: $fullName, placeholder: "Введите ФИО")
                        customField(title: "Логин / почта", text: $email, placeholder: "Введите логин", keyboard: .emailAddress)
                        
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Пароль")
                                .font(.subheadline.weight(.semibold))
                            
                            SecureField("Введите пароль", text: $password)
                                .padding()
                                .background(Color(.systemGray6))
                                .clipShape(RoundedRectangle(cornerRadius: 16))
                        }
                        
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Роль")
                                .font(.subheadline.weight(.semibold))
                            
                            Picker("Роль", selection: $role) {
                                Text("Донор").tag("donor")
                                Text("Пациент").tag("patient")
                                Text("Врач").tag("doctor")
                            }
                            .pickerStyle(.segmented)
                        }
                    }
                    .sectionCard()
                    
                    if role == "donor" || role == "patient" {
                        VStack(spacing: 16) {
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Группа крови")
                                    .font(.subheadline.weight(.semibold))
                                
                                Picker("Группа крови", selection: $bloodType) {
                                    ForEach(bloodTypes, id: \.self) { type in
                                        Text(type)
                                    }
                                }
                                .pickerStyle(.segmented)
                            }
                            
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Резус-фактор")
                                    .font(.subheadline.weight(.semibold))
                                
                                Picker("Резус-фактор", selection: $rhFactor) {
                                    ForEach(rhFactors, id: \.self) { rh in
                                        Text(rh)
                                    }
                                }
                                .pickerStyle(.segmented)
                            }
                            
                            customField(title: "Город", text: $city, placeholder: "Введите город")
                            customField(title: "Телефон", text: $phone, placeholder: "Введите телефон", keyboard: .phonePad)
                        }
                        .sectionCard()
                    }
                    
                    if role == "doctor" {
                        VStack(spacing: 16) {
                            customField(title: "Город", text: $city, placeholder: "Введите город")
                            customField(title: "Телефон", text: $phone, placeholder: "Введите телефон", keyboard: .phonePad)
                            
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Центр крови")
                                    .font(.subheadline.weight(.semibold))
                                
                                Picker("Центр крови", selection: $centerName) {
                                    ForEach(centers, id: \.self) { center in
                                        Text(center)
                                    }
                                }
                                .pickerStyle(.menu)
                                .padding()
                                .background(Color(.systemGray6))
                                .clipShape(RoundedRectangle(cornerRadius: 16))
                            }
                        }
                        .sectionCard()
                    }
                    
                    if !errorMessage.isEmpty {
                        Text(errorMessage)
                            .foregroundStyle(.red)
                            .font(.footnote)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .sectionCard()
                    }
                    
                    if !successMessage.isEmpty {
                        Text(successMessage)
                            .foregroundStyle(.green)
                            .font(.footnote)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .sectionCard()
                    }
                    
                    VStack(spacing: 12) {
                        Button {
                            registerUser()
                        } label: {
                            Text("Зарегистрироваться")
                                .font(.headline)
                                .foregroundStyle(.white)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(AppColors.primary)
                                .clipShape(RoundedRectangle(cornerRadius: 18))
                        }
                        
                        Button {
                            dismiss()
                        } label: {
                            Text("Назад")
                                .font(.headline)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.white)
                                .clipShape(RoundedRectangle(cornerRadius: 18))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 18)
                                        .stroke(Color.black.opacity(0.08), lineWidth: 1)
                                )
                        }
                    }
                }
                .padding()
            }
        }
    }
    
    func customField(title: String, text: Binding<String>, placeholder: String, keyboard: UIKeyboardType = .default) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.subheadline.weight(.semibold))
            
            TextField(placeholder, text: text)
                .padding()
                .background(Color(.systemGray6))
                .clipShape(RoundedRectangle(cornerRadius: 16))
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                .keyboardType(keyboard)
        }
    }
    
    func registerUser() {
        let trimmedName = fullName.trimmingCharacters(in: .whitespacesAndNewlines)
        let trimmedEmail = email.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        let trimmedPassword = password.trimmingCharacters(in: .whitespacesAndNewlines)
        let trimmedCity = city.trimmingCharacters(in: .whitespacesAndNewlines)
        let trimmedPhone = phone.trimmingCharacters(in: .whitespacesAndNewlines)
        
        guard !trimmedName.isEmpty,
              !trimmedEmail.isEmpty,
              !trimmedPassword.isEmpty else {
            errorMessage = "Заполни обязательные поля"
            successMessage = ""
            return
        }
        
        if (role == "donor" || role == "patient" || role == "doctor") &&
            (trimmedCity.isEmpty || trimmedPhone.isEmpty) {
            errorMessage = "Заполни город и телефон"
            successMessage = ""
            return
        }
        
        let emailExists = users.contains { $0.email.lowercased() == trimmedEmail }
        
        if emailExists {
            errorMessage = "Пользователь с таким логином уже есть"
            successMessage = ""
            return
        }
        
        let savedBloodType = (role == "donor" || role == "patient") ? bloodType : ""
        let savedRhFactor = (role == "donor" || role == "patient") ? rhFactor : ""
        let savedCenter = role == "doctor" ? centerName : ""
        
        let newUser = User(
            fullName: trimmedName,
            email: trimmedEmail,
            password: trimmedPassword,
            role: role,
            bloodType: savedBloodType,
            rhFactor: savedRhFactor,
            city: trimmedCity,
            phone: trimmedPhone,
            isAvailable: role == "donor",
            centerName: savedCenter
        )
        
        modelContext.insert(newUser)
        
        do {
            try modelContext.save()
            errorMessage = ""
            successMessage = "Регистрация прошла успешно"
            clearFields()
        } catch {
            errorMessage = "Ошибка сохранения"
            successMessage = ""
        }
    }
    
    func clearFields() {
        fullName = ""
        email = ""
        password = ""
        bloodType = "I"
        rhFactor = "+"
        city = ""
        phone = ""
        centerName = "Городской центр крови"
    }
}

#Preview {
    RegisterView()
}
