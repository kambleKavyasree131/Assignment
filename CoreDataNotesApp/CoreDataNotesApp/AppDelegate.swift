import UIKit
import CoreData

@main
class AppDelegate: UIResponder, UIApplicationDelegate {

    func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions:
        [UIApplication.LaunchOptionsKey: Any]?
    ) -> Bool {
        return true
    }

    lazy var persistentContainer: NSPersistentContainer = {

        let container = NSPersistentContainer(
            name: "CoreDataNotesApp"
        )

        container.loadPersistentStores { description, error in

            if let error = error {
                fatalError(
                    "Core Data error: \(error.localizedDescription)"
                )
            }
        }

        return container
    }()

    func saveContext() {

        let context = persistentContainer.viewContext

        if context.hasChanges {
            do {
                try context.save()
            } catch {
                print("Save error:", error.localizedDescription)
            }
        }
    }
}
