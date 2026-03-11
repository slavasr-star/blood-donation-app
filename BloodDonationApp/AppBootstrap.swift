import Foundation
import SwiftData

enum AppBootstrap {
    static func seedIfNeeded(modelContext: ModelContext) {
        let descriptor = FetchDescriptor<User>()
        
        do {
            let existingUsers = try modelContext.fetch(descriptor)
            if !existingUsers.isEmpty {
                return
            }
        } catch {
            return
        }
        
        let city = "Актобе"
        
        let doctor1 = User(
            fullName: "Елена Соколова",
            email: "elena",
            password: "1111",
            role: "doctor",
            city: city,
            phone: "87010000001",
            isAvailable: false,
            centerName: "Городской центр крови"
        )
        
        let doctor2 = User(
            fullName: "Асхат Тлеубаев",
            email: "askhat",
            password: "1111",
            role: "doctor",
            city: city,
            phone: "87010000002",
            isAvailable: false,
            centerName: "Областная станция переливания"
        )
        
        let doctor3 = User(
            fullName: "Мила Доктор",
            email: "miladr",
            password: "1111",
            role: "doctor",
            city: city,
            phone: "87010000003",
            isAvailable: false,
            centerName: "Клинический донорский пункт"
        )
        
        let patient1 = User(
            fullName: "Аружан Сейтова",
            email: "aruzhan",
            password: "1111",
            role: "patient",
            bloodType: "II",
            rhFactor: "+",
            city: city,
            phone: "87011111111",
            isAvailable: false
        )
        
        let patient2 = User(
            fullName: "Дмитрий Волков",
            email: "dmitry",
            password: "1111",
            role: "patient",
            bloodType: "I",
            rhFactor: "-",
            city: city,
            phone: "87012222222",
            isAvailable: false
        )
        
        let patient3 = User(
            fullName: "Айгерим Нурланова",
            email: "aigerim",
            password: "1111",
            role: "patient",
            bloodType: "IV",
            rhFactor: "-",
            city: city,
            phone: "87013333333",
            isAvailable: false
        )
        
        let patient4 = User(
            fullName: "Тимур Ергалиев",
            email: "timur",
            password: "1111",
            role: "patient",
            bloodType: "III",
            rhFactor: "+",
            city: city,
            phone: "87014444441",
            isAvailable: false
        )
        
        let patient5 = User(
            fullName: "Виктория Карпова",
            email: "vika",
            password: "1111",
            role: "patient",
            bloodType: "II",
            rhFactor: "-",
            city: city,
            phone: "87014444442",
            isAvailable: false
        )
        
        let patient6 = User(
            fullName: "Мила Пациент",
            email: "milap",
            password: "1111",
            role: "patient",
            bloodType: "IV",
            rhFactor: "+",
            city: city,
            phone: "87014444443",
            isAvailable: false
        )
        
        let donor1 = User(
            fullName: "Руслан Жумабеков",
            email: "ruslan",
            password: "1111",
            role: "donor",
            bloodType: "II",
            rhFactor: "+",
            city: city,
            phone: "87015555551",
            isAvailable: true
        )
        
        let donor2 = User(
            fullName: "Мария Ковалева",
            email: "maria",
            password: "1111",
            role: "donor",
            bloodType: "I",
            rhFactor: "-",
            city: city,
            phone: "87015555552",
            isAvailable: true
        )
        
        let donor3 = User(
            fullName: "Нурсултан Беков",
            email: "nursultan",
            password: "1111",
            role: "donor",
            bloodType: "IV",
            rhFactor: "-",
            city: city,
            phone: "87015555553",
            isAvailable: true
        )
        
        let donor4 = User(
            fullName: "Айдос Мусин",
            email: "aidos",
            password: "1111",
            role: "donor",
            bloodType: "III",
            rhFactor: "+",
            city: city,
            phone: "87015555554",
            isAvailable: true
        )
        
        let donor5 = User(
            fullName: "Екатерина Смирнова",
            email: "katya",
            password: "1111",
            role: "donor",
            bloodType: "II",
            rhFactor: "-",
            city: city,
            phone: "87015555555",
            isAvailable: true
        )
        
        let donor6 = User(
            fullName: "Мила Донор",
            email: "miladn",
            password: "1111",
            role: "donor",
            bloodType: "I",
            rhFactor: "+",
            city: city,
            phone: "87015555556",
            isAvailable: true
        )
        
        let allUsers = [
            doctor1, doctor2, doctor3,
            patient1, patient2, patient3, patient4, patient5, patient6,
            donor1, donor2, donor3, donor4, donor5, donor6
        ]
        
        for user in allUsers {
            modelContext.insert(user)
        }
        
        let request1 = BloodRequest(
            patientId: patient1.id,
            patientName: patient1.fullName,
            patientEmail: patient1.email,
            bloodType: "II",
            rhFactor: "+",
            city: city,
            notes: "Плановое переливание",
            urgency: "Средняя",
            status: "Новая",
            centerName: "Городской центр крови"
        )

        let request2 = BloodRequest(
            patientId: patient2.id,
            patientName: patient2.fullName,
            patientEmail: patient2.email,
            bloodType: "I",
            rhFactor: "-",
            city: city,
            notes: "Высокий приоритет",
            urgency: "Высокая",
            status: "На рассмотрении врача",
            donorName: donor2.fullName,
            doctorName: doctor2.fullName,
            centerName: "Областная станция переливания"
        )

        let request3 = BloodRequest(
            patientId: patient3.id,
            patientName: patient3.fullName,
            patientEmail: patient3.email,
            bloodType: "IV",
            rhFactor: "-",
            city: city,
            notes: "Срочный случай",
            urgency: "Критическая",
            status: "Подтверждена врачом",
            donorName: donor3.fullName,
            doctorName: doctor3.fullName,
            doctorComment: "Подтверждено врачом",
            centerName: "Клинический донорский пункт"
        )

        let request4 = BloodRequest(
            patientId: patient4.id,
            patientName: patient4.fullName,
            patientEmail: patient4.email,
            bloodType: "III",
            rhFactor: "+",
            city: city,
            notes: "Повторная заявка",
            urgency: "Средняя",
            status: "Новая",
            centerName: "Городской центр крови"
        )

        let request5 = BloodRequest(
            patientId: patient5.id,
            patientName: patient5.fullName,
            patientEmail: patient5.email,
            bloodType: "II",
            rhFactor: "-",
            city: city,
            notes: "Требуется в ближайшее время",
            urgency: "Высокая",
            status: "На рассмотрении врача",
            donorName: donor5.fullName,
            doctorName: doctor1.fullName,
            centerName: "Городской центр крови"
        )

        let request6 = BloodRequest(
            patientId: patient6.id,
            patientName: patient6.fullName,
            patientEmail: patient6.email,
            bloodType: "IV",
            rhFactor: "+",
            city: city,
            notes: "Демо-заявка для защиты",
            urgency: "Критическая",
            status: "Новая",
            centerName: "Клинический донорский пункт"
        )

        let request7 = BloodRequest(
            patientId: patient1.id,
            patientName: patient1.fullName,
            patientEmail: patient1.email,
            bloodType: "II",
            rhFactor: "+",
            city: city,
            notes: "Еще одна активная заявка",
            urgency: "Высокая",
            status: "Подтверждена врачом",
            donorName: donor1.fullName,
            doctorName: doctor1.fullName,
            doctorComment: "Подтверждено врачом",
            centerName: "Городской центр крови"
        )

        let request8 = BloodRequest(
            patientId: patient2.id,
            patientName: patient2.fullName,
            patientEmail: patient2.email,
            bloodType: "I",
            rhFactor: "-",
            city: city,
            notes: "Стабильное наблюдение",
            urgency: "Низкая",
            status: "Новая",
            centerName: "Областная станция переливания"
        )

        // специальные заявки для Мила Доктор
        let request9 = BloodRequest(
            patientId: patient6.id,
            patientName: patient6.fullName,
            patientEmail: patient6.email,
            bloodType: "IV",
            rhFactor: "+",
            city: city,
            notes: "Заявка специально для врача miladr",
            urgency: "Высокая",
            status: "На рассмотрении врача",
            donorName: donor6.fullName,
            doctorName: doctor3.fullName,
            centerName: "Клинический донорский пункт"
        )

        let request10 = BloodRequest(
            patientId: patient3.id,
            patientName: patient3.fullName,
            patientEmail: patient3.email,
            bloodType: "IV",
            rhFactor: "-",
            city: city,
            notes: "Еще одна заявка для клинического центра",
            urgency: "Средняя",
            status: "На рассмотрении врача",
            donorName: donor3.fullName,
            doctorName: doctor3.fullName,
            centerName: "Клинический донорский пункт"
        )

        let request11 = BloodRequest(
            patientId: patient6.id,
            patientName: patient6.fullName,
            patientEmail: patient6.email,
            bloodType: "I",
            rhFactor: "+",
            city: city,
            notes: "Новая заявка без донора для центра miladr",
            urgency: "Низкая",
            status: "Новая",
            centerName: "Клинический донорский пункт"
        )

        let allRequests = [
            request1, request2, request3, request4, request5,
            request6, request7, request8, request9, request10, request11
        ]
        
        for request in allRequests {
            modelContext.insert(request)
        }
        
        do {
            try modelContext.save()
        } catch {
            print("Seed error")
        }
    }
}
