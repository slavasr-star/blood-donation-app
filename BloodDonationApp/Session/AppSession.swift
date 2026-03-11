import Foundation
import Combine

final class AppSession: ObservableObject {
    @Published var isLoggedIn = false
    @Published var currentUserId: UUID?
    @Published var currentUserEmail = ""
    @Published var currentUserRole = ""
    @Published var currentUserName = ""
    @Published var currentUserCenter = ""
    
    func login(id: UUID, email: String, role: String, name: String, center: String = "") {
        currentUserId = id
        currentUserEmail = email
        currentUserRole = role
        currentUserName = name
        currentUserCenter = center
        isLoggedIn = true
    }
    
    func logout() {
        currentUserId = nil
        currentUserEmail = ""
        currentUserRole = ""
        currentUserName = ""
        currentUserCenter = ""
        isLoggedIn = false
    }
}
