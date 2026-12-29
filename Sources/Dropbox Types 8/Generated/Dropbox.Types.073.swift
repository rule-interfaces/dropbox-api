public import Dropbox_Types_1
public import Dropbox_Types_7
public import JSON

extension Dropbox {
    public enum SharingLinkMetadata: Hashable, Sendable, JSON.Coded {
        indirect case path(Dropbox.SharingLinkMetadataPath)
        indirect case collection(Dropbox.SharingLinkMetadataCollection)
        indirect case otherValue(Dropbox.SharingLinkMetadataOther)
        case other(JSON)
    }
}

extension Dropbox.SharingLinkMetadata {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("path") { return .path(try Dropbox.SharingLinkMetadataPath.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("collection") { return .collection(try Dropbox.SharingLinkMetadataCollection.coder.parse(json: json)) }
                if json.isObject && Dropbox.has(json, ["url", "visibility", ".tag"]) { return .otherValue(try Dropbox.SharingLinkMetadataOther.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .path(let value): try Dropbox.SharingLinkMetadataPath.coder.json(value)
                case .collection(let value): try Dropbox.SharingLinkMetadataCollection.coder.json(value)
                case .otherValue(let value): try Dropbox.SharingLinkMetadataOther.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
