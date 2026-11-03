import Foundation

@MainActor
final class DemoLog: ObservableObject {

    @Published private(set) var lines: [String] = []

    func record<T>(_ label: String, _ action: () throws -> T) {
        let outcome: String
        do {
            let result = try action()
            outcome = result is Void ? "-> ok" : "-> \(result)"
        } catch {
            outcome = "failed: \(error.localizedDescription)"
        }
        lines.insert("\(Self.time.string(from: Date()))  \(label) \(outcome)", at: 0)
    }

    private static let time: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "HH:mm:ss"
        return formatter
    }()
}
