import SwiftUI
import SwiftData

struct LoginView: View {
    @EnvironmentObject var session: AppSession
    @Query private var users: [User]
    
    @State private var selectedRole = "patient"
    @State private var loginValue = ""
    @State private var password = ""
    @State private var showRegister = false
    @State private var errorMessage = ""
    
    var body: some View {
        NavigationStack {
            ZStack {
                LinearGradient(
                    colors: [
                        Color.white,
                        Color(red: 0.95, green: 0.96, blue: 0.99),
                        Color(red: 0.93, green: 0.95, blue: 0.98)
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 24) {
                        VStack(spacing: 14) {
                            ZStack {
                                Circle()
                                    .fill(Color.white.opacity(0.85))
                                    .frame(width: 96, height: 96)
                                    .shadow(color: .black.opacity(0.08), radius: 18, x: 0, y: 8)
                                
                                Image(systemName: "drop.fill")
                                    .font(.system(size: 38))
                                    .foregroundStyle(AppColors.primary)
                            }
                            .padding(.top, 40)
                            
                            Text("Blood Donation App")
                                .font(.system(size: 34, weight: .bold))
                            
                            Text("Безопасный и быстрый поиск доноров крови")
                                .font(.subheadline)
                                .foregroundStyle(AppColors.secondaryText)
                                .multilineTextAlignment(.center)
                        }
                        
                        VStack(spacing: 18) {
                            Text("Вход")
                                .font(.title2.bold())
                                .frame(maxWidth: .infinity, alignment: .leading)
                            
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Роль")
                                    .font(.subheadline.weight(.semibold))
                                
                                Picker("Роль", selection: $selectedRole) {
                                    Text("Пациент").tag("patient")
                                    Text("Донор").tag("donor")
                                    Text("Врач").tag("doctor")
                                    Text("Администратор").tag("admin")
                                }
                                .pickerStyle(.segmented)
                            }
                            
                            VStack(alignment: .leading, spacing: 8) {
                                Text(selectedRole == "admin" ? "Логин" : "Почта")
                                    .font(.subheadline.weight(.semibold))
                                
                                TextField(selectedRole == "admin" ? "Введите логин" : "Введите почту", text: $loginValue)
                                    .padding()
                                    .background(Color(.systemGray6))
                                    .clipShape(RoundedRectangle(cornerRadius: 16))
                                    .textInputAutocapitalization(.never)
                                    .autocorrectionDisabled()
                                    .keyboardType(selectedRole == "admin" ? .default : .emailAddress)
                            }
                            
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Пароль")
                                    .font(.subheadline.weight(.semibold))
                                
                                SecureField("Введите пароль", text: $password)
                                    .padding()
                                    .background(Color(.systemGray6))
                                    .clipShape(RoundedRectangle(cornerRadius: 16))
                            }
                            
                            if !errorMessage.isEmpty {
                                Text(errorMessage)
                                    .foregroundStyle(.red)
                                    .font(.footnote)
                                    .frame(maxWidth: .infinity, alignment: .leading)
                            }
                            
                            Button {
                                loginUser()
                            } label: {
                                Text("Войти")
                                    .font(.headline)
                                    .foregroundStyle(.white)
                                    .frame(maxWidth: .infinity)
                                    .padding()
                                    .background(AppColors.primary)
                                    .clipShape(RoundedRectangle(cornerRadius: 18))
                            }
                            
                            if selectedRole != "admin" {
                                Button {
                                    showRegister = true
                                } label: {
                                    Text("Создать аккаунт")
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
                        .sectionCard()
                    }
                    .padding()
                }
            }
            .navigationDestination(isPresented: $showRegister) {
                RegisterView(defaultRole: selectedRole)
            }
        }
    }
    
    func loginUser() {
        let trimmedLogin = loginValue.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        let trimmedPassword = password.trimmingCharacters(in: .whitespacesAndNewlines)
        
        guard !trimmedLogin.isEmpty, !trimmedPassword.isEmpty else {
            errorMessage = "Заполни все поля"
            return
        }
        
        if selectedRole == "admin" {
            if trimmedLogin == "admin" && trimmedPassword == "admin" {
                session.login(
                    id: UUID(),
                    email: "admin",
                    role: "admin",
                    name: "Администратор",
                    center: ""
                )
                errorMessage = ""
            } else {
                errorMessage = "Неверный логин или пароль администратора"
            }
            return
        }
        
        if let user = users.first(where: {
            $0.email.lowercased() == trimmedLogin &&
            $0.password == trimmedPassword &&
            $0.role == selectedRole
        }) {
            session.login(
                id: user.id,
                email: user.email,
                role: user.role,
                name: user.fullName,
                center: user.centerName
            )
            errorMessage = ""
        } else {
            errorMessage = "Пользователь не найден"
        }
    }
}

#Preview {
    LoginView()
}
