public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum SharingSharedLinkMetadata: Hashable, Sendable, JSON.Coded {
        indirect case file(Dropbox.SharingSharedLinkMetadataFile)
        indirect case folder(Dropbox.SharingSharedLinkMetadataFolder)
        indirect case otherValue(Dropbox.SharingSharedLinkMetadataOther)
        case other(JSON)
    }
}

extension Dropbox.SharingSharedLinkMetadata {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("file") { return .file(try Dropbox.SharingSharedLinkMetadataFile.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("folder") { return .folder(try Dropbox.SharingSharedLinkMetadataFolder.coder.parse(json: json)) }
                if json.isObject && Dropbox.has(json, ["link_permissions", "name", "url", ".tag"]) { return .otherValue(try Dropbox.SharingSharedLinkMetadataOther.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .file(let value): try Dropbox.SharingSharedLinkMetadataFile.coder.json(value)
                case .folder(let value): try Dropbox.SharingSharedLinkMetadataFolder.coder.json(value)
                case .otherValue(let value): try Dropbox.SharingSharedLinkMetadataOther.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
