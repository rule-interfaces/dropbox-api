public import Dropbox_Types_1
public import Dropbox_Types_7
public import JSON

extension Dropbox {
    public enum FilesMetadata: Hashable, Sendable, JSON.Coded {
        indirect case file(Dropbox.FilesMetadataFile)
        indirect case folder(Dropbox.FilesMetadataFolder)
        indirect case deleted(Dropbox.FilesMetadataDeleted)
        case other(JSON)
    }
}

extension Dropbox.FilesMetadata {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("file") { return .file(try Dropbox.FilesMetadataFile.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("folder") { return .folder(try Dropbox.FilesMetadataFolder.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("deleted") { return .deleted(try Dropbox.FilesMetadataDeleted.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .file(let value): try Dropbox.FilesMetadataFile.coder.json(value)
                case .folder(let value): try Dropbox.FilesMetadataFolder.coder.json(value)
                case .deleted(let value): try Dropbox.FilesMetadataDeleted.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
