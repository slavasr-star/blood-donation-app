import SwiftUI
import SwiftData

struct AdminUsersView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \User.createdAt, order: .reverse) private var users: [User]
    
    var body: some View {
        NavigationStack {
            Group {
                if users.isEmpty {
                    Text("Пользователей пока нет")
                        .font(.title3)
                        .padding()
                } else {
                    List {
                        ForEach(users) { user in
                            VStack(alignment: .leading, spacing: 6) {
                                Text(user.fullName)
                                    .font(.headline)
                                
                                Text("Роль: \(roleTitle(user.role))")
                                Text("Почта: \(user.email)")
                                
                                if !user.city.isEmpty {
                                    Text("Город: \(user.city)")
                                }
                                
                                if !user.phone.isEmpty {
                                    Text("Телефон: \(user.phone)")
                                }
                                
                                if user.role == "donor" {
                                    Text("Доступен: \(user.isAvailable ? "Да" : "Нет")")
                                }
                            }
                            .padding(.vertical, 4)
                        }
                        .onDelete(perform: deleteUsers)
                    }
                }
            }
            .navigationTitle("Пользователи")
            .toolbar {
                EditButton()
            }
        }
    }
    
    func deleteUsers(at offsets: IndexSet) {
        for index in offsets {
            let user = users[index]
            modelContext.delete(user)
        }
        
        do {
            try modelContext.save()
        } catch {
            print("Ошибка удаления пользователя")
        }
    }
    
    func roleTitle(_ role: String) -> String {
        switch role {
        case "donor":
            return "Донор"
        case "patient":
            return "Пациент"
        case "doctor":
            return "Врач"
        case "admin":
            return "Администратор"
        default:
            return role
        }
    }
}

#Preview {
    AdminUsersView()
}
