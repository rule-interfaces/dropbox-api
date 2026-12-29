public import Dropbox_Types_1
public import Dropbox_Types_8
public import JSON

extension Dropbox {
    public enum FilesMetadataV2: Hashable, Sendable, JSON.Coded {
        indirect case metadata(Dropbox.FilesMetadataV2Metadata)
        case other(JSON)
    }
}

extension Dropbox.FilesMetadataV2 {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("metadata") { return .metadata(try Dropbox.FilesMetadataV2Metadata.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .metadata(let value): try Dropbox.FilesMetadataV2Metadata.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
