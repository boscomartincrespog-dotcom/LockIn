import AppKit

/// Manages detection and future blocking of running applications.
final class AppBlockingManager {

    // MARK: - Running Apps

    /// Returns all currently running user applications (excludes background agents and system daemons).
    func runningApps() -> [NSRunningApplication] {
        NSWorkspace.shared.runningApplications.filter {
            $0.activationPolicy == .regular
        }
    }

    /// Prints the names of all running applications to the console.
    func printRunningApps() {
        let apps = runningApps()
        print("── Running applications (\(apps.count)) ──")
        apps.forEach { app in
            print("• \(app.localizedName ?? "Unknown")")
        }
    }

    // MARK: - Observation

    private var observers: [NSObjectProtocol] = []

    /// Starts observing app launch and termination events.
    func startObserving() {
        let nc = NSWorkspace.shared.notificationCenter

        let launchObserver = nc.addObserver(
            forName: NSWorkspace.didLaunchApplicationNotification,
            object: nil,
            queue: .main
        ) { [weak self] notification in
            guard let app = notification.userInfo?[NSWorkspace.applicationUserInfoKey]
                    as? NSRunningApplication else { return }
            print("[+] Launched: \(app.localizedName ?? "Unknown")")
            self?.printRunningApps()
        }

        let terminateObserver = nc.addObserver(
            forName: NSWorkspace.didTerminateApplicationNotification,
            object: nil,
            queue: .main
        ) { [weak self] notification in
            guard let app = notification.userInfo?[NSWorkspace.applicationUserInfoKey]
                    as? NSRunningApplication else { return }
            print("[-] Terminated: \(app.localizedName ?? "Unknown")")
            self?.printRunningApps()
        }

        observers = [launchObserver, terminateObserver]
        print("[AppBlockingManager] Observation started.")
    }

    /// Stops observing app events and cleans up.
    func stopObserving() {
        let nc = NSWorkspace.shared.notificationCenter
        observers.forEach { nc.removeObserver($0) }
        observers.removeAll()
        print("[AppBlockingManager] Observation stopped.")
    }
}
