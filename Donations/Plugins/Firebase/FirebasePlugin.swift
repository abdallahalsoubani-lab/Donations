import Foundation
import FirebaseCore

final class FirebasePlugin: ApplicationService {
    func start() {
        FirebaseApp.configure()
        #if DEBUG
        print("FirebasePlugin: Firebase initialized successfully")
        #endif
    }
}
