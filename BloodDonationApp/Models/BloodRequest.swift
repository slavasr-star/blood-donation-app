import Foundation
import SwiftData

@Model
final class BloodRequest {
    var id: UUID
    var patientId: UUID?
    var patientName: String
    var patientEmail: String
    var bloodType: String
    var rhFactor: String
    var city: String
    var notes: String
    var urgency: String
    var status: String
    var createdAt: Date
    var donorName: String?
    var doctorName: String?
    var doctorComment: String?
    var centerName: String
    
    init(
        patientId: UUID? = nil,
        patientName: String,
        patientEmail: String,
        bloodType: String,
        rhFactor: String,
        city: String,
        notes: String,
        urgency: String,
        status: String = "Новая",
        donorName: String? = nil,
        doctorName: String? = nil,
        doctorComment: String? = nil,
        centerName: String
    ) {
        self.id = UUID()
        self.patientId = patientId
        self.patientName = patientName
        self.patientEmail = patientEmail
        self.bloodType = bloodType
        self.rhFactor = rhFactor
        self.city = city
        self.notes = notes
        self.urgency = urgency
        self.status = status
        self.createdAt = Date()
        self.donorName = donorName
        self.doctorName = doctorName
        self.doctorComment = doctorComment
        self.centerName = centerName
    }
}
