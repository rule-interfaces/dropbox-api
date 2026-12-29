public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum FilesMediaInfo: Hashable, Sendable, JSON.Coded {
        indirect case pending(Dropbox.FilesMediaInfoPending)
        indirect case metadata(Dropbox.FilesMediaInfoMetadata)
        case other(JSON)
    }
}

extension Dropbox.FilesMediaInfo {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("metadata") { return .metadata(try Dropbox.FilesMediaInfoMetadata.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("pending") { return .pending(try Dropbox.FilesMediaInfoPending.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .pending(let value): try Dropbox.FilesMediaInfoPending.coder.json(value)
                case .metadata(let value): try Dropbox.FilesMediaInfoMetadata.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
