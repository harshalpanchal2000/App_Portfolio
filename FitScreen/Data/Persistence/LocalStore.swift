import Foundation

/// Lightweight JSON file-based local storage.
///
/// ## Why file-based instead of Core Data:
///
/// - The data model is simple (few entity types, no complex relationships).
/// - JSON files are easy to debug, export, and migrate.
/// - Avoids Core Data boilerplate for a v1 app with modest data volumes.
/// - Can be swapped for Core Data or SwiftData later if needed.
///
/// Each entity type gets its own JSON file in the app's documents directory.
///
final class LocalStore {
    private let fileManager = FileManager.default

    private var documentsURL: URL {
        fileManager.urls(for: .documentDirectory, in: .userDomainMask)[0]
    }

    private func fileURL(for filename: String) -> URL {
        documentsURL.appendingPathComponent(filename)
    }

    func save<T: Encodable>(_ value: T, filename: String) throws {
        let data = try JSONEncoder().encode(value)
        try data.write(to: fileURL(for: filename), options: .atomic)
    }

    func load<T: Decodable>(_ type: T.Type, filename: String) throws -> T? {
        let url = fileURL(for: filename)
        guard fileManager.fileExists(atPath: url.path) else { return nil }
        let data = try Data(contentsOf: url)
        return try JSONDecoder().decode(T.self, from: data)
    }

    func delete(filename: String) throws {
        let url = fileURL(for: filename)
        if fileManager.fileExists(atPath: url.path) {
            try fileManager.removeItem(at: url)
        }
    }
}
