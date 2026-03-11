import SwiftUI
import SwiftData
import MapKit

struct BloodCenterPlace: Identifiable {
    let id = UUID()
    let name: String
    let address: String
    let hours: String
    let phone: String
    let coordinate: CLLocationCoordinate2D
}

struct BloodNeedItem: Identifiable {
    let id = UUID()
    let label: String
    let count: Int
    
    var level: String {
        if count >= 4 { return "Критично" }
        if count >= 3 { return "Высокая" }
        if count >= 1 { return "Средняя" }
        return "Низкая"
    }
    
    var color: Color {
        if count >= 4 { return .red }
        if count >= 3 { return .orange }
        if count >= 1 { return .blue }
        return .green
    }
}

struct BloodCenterView: View {
    @Query private var requests: [BloodRequest]
    
    @State private var cameraPosition: MapCameraPosition = .region(
        MKCoordinateRegion(
            center: CLLocationCoordinate2D(latitude: 50.2839, longitude: 57.1660),
            span: MKCoordinateSpan(latitudeDelta: 0.18, longitudeDelta: 0.18)
        )
    )
    
    let centers: [BloodCenterPlace] = [
        BloodCenterPlace(
            name: "Городской центр крови",
            address: "пр. Абая, 28",
            hours: "08:00–17:00",
            phone: "+7 7132 55 10 10",
            coordinate: CLLocationCoordinate2D(latitude: 50.2918, longitude: 57.1545)
        ),
        BloodCenterPlace(
            name: "Областная станция переливания",
            address: "ул. Маресьева, 84",
            hours: "09:00–18:00",
            phone: "+7 7132 55 20 20",
            coordinate: CLLocationCoordinate2D(latitude: 50.2710, longitude: 57.1455)
        ),
        BloodCenterPlace(
            name: "Клинический донорский пункт",
            address: "ул. Санкибай Батыра, 74",
            hours: "08:30–16:30",
            phone: "+7 7132 55 30 30",
            coordinate: CLLocationCoordinate2D(latitude: 50.3002, longitude: 57.1843)
        )
    ]
    
    var activeRequests: [BloodRequest] {
        requests.filter {
            $0.status == "Новая" ||
            $0.status == "Принята донором" ||
            $0.status == "Подтверждена врачом"
        }
    }
    
    var bloodNeeds: [BloodNeedItem] {
        let groups = ["I+", "I-", "II+", "II-", "III+", "III-", "IV+", "IV-"]
        
        return groups.map { group in
            let count = activeRequests.filter { "\($0.bloodType)\($0.rhFactor)" == group }.count
            return BloodNeedItem(label: group, count: count)
        }
    }
    
    var topNeed: BloodNeedItem? {
        bloodNeeds.max(by: { $0.count < $1.count })
    }
    
    var body: some View {
        NavigationStack {
            ZStack {
                AppColors.background.ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 20) {
                        heroBlock
                        mapBlock
                        urgentBlock
                        needGrid
                        centerCards
                        tipsBlock
                    }
                    .padding()
                }
            }
            .navigationTitle("Центр крови")
            .navigationBarTitleDisplayMode(.large)
        }
    }
    
    var heroBlock: some View {
        ZStack(alignment: .bottomLeading) {
            LinearGradient(
                colors: [
                    AppColors.primary,
                    Color(red: 0.95, green: 0.25, blue: 0.30)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            
            VStack(alignment: .leading, spacing: 10) {
                HStack {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Центр крови")
                            .font(.system(size: 28, weight: .bold))
                            .foregroundStyle(.white)
                        
                        Text("Координация доноров, пациентов и врачей в одном месте")
                            .foregroundStyle(.white.opacity(0.9))
                    }
                    
                    Spacer()
                    
                    Image(systemName: "drop.circle.fill")
                        .font(.system(size: 46))
                        .foregroundStyle(.white.opacity(0.95))
                }
                
                HStack(spacing: 12) {
                    metricPill(title: "Активных заявок", value: "\(activeRequests.count)")
                    metricPill(title: "Центров", value: "\(centers.count)")
                }
            }
            .padding(22)
        }
        .frame(height: 220)
        .clipShape(RoundedRectangle(cornerRadius: 30))
        .shadow(color: AppColors.primary.opacity(0.18), radius: 22, x: 0, y: 12)
    }
    
    var mapBlock: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("Карта центров")
                .font(.headline)
            
            Map(position: $cameraPosition) {
                ForEach(centers) { center in
                    Annotation(center.name, coordinate: center.coordinate) {
                        VStack(spacing: 4) {
                            Image(systemName: "cross.case.fill")
                                .font(.title2)
                                .foregroundStyle(.white)
                                .padding(10)
                                .background(AppColors.primary)
                                .clipShape(Circle())
                            
                            Text(center.name)
                                .font(.caption2)
                                .padding(.horizontal, 8)
                                .padding(.vertical, 4)
                                .background(.white)
                                .clipShape(Capsule())
                        }
                    }
                }
            }
            .frame(height: 260)
            .clipShape(RoundedRectangle(cornerRadius: 24))
        }
        .sectionCard()
    }
    
    var urgentBlock: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Срочная потребность")
                .font(.headline)
            
            if let topNeed, topNeed.count > 0 {
                HStack {
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Сейчас особенно нужна кровь")
                            .foregroundStyle(AppColors.secondaryText)
                        
                        Text(topNeed.label)
                            .font(.system(size: 30, weight: .bold))
                        
                        Text("Уровень: \(topNeed.level)")
                            .foregroundStyle(topNeed.color)
                    }
                    
                    Spacer()
                    
                    Image(systemName: "exclamationmark.circle.fill")
                        .font(.system(size: 42))
                        .foregroundStyle(topNeed.color)
                }
            } else {
                Text("Сейчас нет выраженного дефицита по активным заявкам")
                    .foregroundStyle(AppColors.secondaryText)
            }
        }
        .sectionCard()
    }
    
    var needGrid: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("Текущая потребность по группам крови")
                .font(.headline)
            
            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 14) {
                ForEach(bloodNeeds) { item in
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            Text(item.label)
                                .font(.title3.bold())
                            Spacer()
                            Circle()
                                .fill(item.color)
                                .frame(width: 12, height: 12)
                        }
                        
                        Text(item.level)
                            .font(.subheadline.weight(.semibold))
                            .foregroundStyle(item.color)
                        
                        Text("Активных заявок: \(item.count)")
                            .font(.caption)
                            .foregroundStyle(AppColors.secondaryText)
                    }
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color.white)
                    .clipShape(RoundedRectangle(cornerRadius: 22))
                    .shadow(color: .black.opacity(0.05), radius: 14, x: 0, y: 8)
                }
            }
        }
    }
    
    var centerCards: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("Ближайшие центры")
                .font(.headline)
            
            ForEach(centers) { center in
                VStack(alignment: .leading, spacing: 10) {
                    Text(center.name)
                        .font(.headline)
                    
                    Text(center.address)
                    Text("Время работы: \(center.hours)")
                    Text("Телефон: \(center.phone)")
                        .foregroundStyle(AppColors.secondaryText)
                }
                .sectionCard()
            }
        }
    }
    
    var tipsBlock: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Памятка перед донацией")
                .font(.headline)
            
            tipRow("Выспитесь перед сдачей крови")
            tipRow("За 48 часов не употребляйте алкоголь")
            tipRow("Пейте воду и легко позавтракайте")
            tipRow("Возьмите удостоверение личности")
        }
        .sectionCard()
    }
    
    func metricPill(title: String, value: String) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title)
                .font(.caption)
                .foregroundStyle(.white.opacity(0.82))
            Text(value)
                .font(.headline.bold())
                .foregroundStyle(.white)
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 10)
        .background(Color.white.opacity(0.14))
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
    
    func tipRow(_ text: String) -> some View {
        HStack(alignment: .top, spacing: 10) {
            Image(systemName: "checkmark.circle.fill")
                .foregroundStyle(AppColors.primary)
            Text(text)
        }
    }
}

#Preview {
    BloodCenterView()
}
