public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum FilesCreateFolderEntryError: Hashable, Sendable, JSON.Coded {
        indirect case path(Dropbox.FilesCreateFolderEntryErrorPath)
        case other(JSON)
    }
}

extension Dropbox.FilesCreateFolderEntryError {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("path") { return .path(try Dropbox.FilesCreateFolderEntryErrorPath.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .path(let value): try Dropbox.FilesCreateFolderEntryErrorPath.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
