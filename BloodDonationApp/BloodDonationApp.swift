import SwiftUI
import SwiftData

@main
struct BloodDonationAppApp: App {
    @StateObject private var session = AppSession()
    
    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            User.self,
            BloodRequest.self
        ])
        
        let config = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)
        
        do {
            let container = try ModelContainer(for: schema, configurations: [config])
            AppBootstrap.seedIfNeeded(modelContext: container.mainContext)
            return container
        } catch {
            fatalError("Не удалось создать ModelContainer")
        }
    }()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(session)
        }
        .modelContainer(sharedModelContainer)
    }
}
