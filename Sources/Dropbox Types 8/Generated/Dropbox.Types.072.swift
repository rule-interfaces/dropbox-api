public import Dropbox_Types_1
public import Dropbox_Types_7
public import JSON

extension Dropbox {
    public enum SharingGetFileMetadataIndividualResult: Hashable, Sendable, JSON.Coded {
        indirect case metadata(Dropbox.SharingGetFileMetadataIndividualResultMetadata)
        indirect case accessError(Dropbox.SharingGetFileMetadataIndividualResultAccessError)
        case other(JSON)
    }
}

extension Dropbox.SharingGetFileMetadataIndividualResult {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("metadata") { return .metadata(try Dropbox.SharingGetFileMetadataIndividualResultMetadata.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("access_error") { return .accessError(try Dropbox.SharingGetFileMetadataIndividualResultAccessError.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .metadata(let value): try Dropbox.SharingGetFileMetadataIndividualResultMetadata.coder.json(value)
                case .accessError(let value): try Dropbox.SharingGetFileMetadataIndividualResultAccessError.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
