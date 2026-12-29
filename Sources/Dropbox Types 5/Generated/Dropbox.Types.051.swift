public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum FilesFileStatus: Hashable, Sendable, JSON.Coded {
        indirect case active(Dropbox.FilesFileStatusActive)
        indirect case deleted(Dropbox.FilesFileStatusDeleted)
        case other(JSON)
    }
}

extension Dropbox.FilesFileStatus {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("active") { return .active(try Dropbox.FilesFileStatusActive.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("deleted") { return .deleted(try Dropbox.FilesFileStatusDeleted.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .active(let value): try Dropbox.FilesFileStatusActive.coder.json(value)
                case .deleted(let value): try Dropbox.FilesFileStatusDeleted.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
