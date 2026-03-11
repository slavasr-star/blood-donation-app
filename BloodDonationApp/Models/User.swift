import Foundation
import SwiftData

@Model
final class User {
    var id: UUID
    var fullName: String
    var email: String
    var password: String
    var role: String
    var bloodType: String
    var rhFactor: String
    var city: String
    var phone: String
    var isAvailable: Bool
    var centerName: String
    var createdAt: Date
    
    init(
        fullName: String,
        email: String,
        password: String,
        role: String,
        bloodType: String = "",
        rhFactor: String = "",
        city: String = "",
        phone: String = "",
        isAvailable: Bool = true,
        centerName: String = ""
    ) {
        self.id = UUID()
        self.fullName = fullName
        self.email = email
        self.password = password
        self.role = role
        self.bloodType = bloodType
        self.rhFactor = rhFactor
        self.city = city
        self.phone = phone
        self.isAvailable = isAvailable
        self.centerName = centerName
        self.createdAt = Date()
    }
}
