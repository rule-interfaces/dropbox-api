public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON

extension Dropbox {
    public enum FilesMediaMetadata: Hashable, Sendable, JSON.Coded {
        indirect case photo(Dropbox.FilesMediaMetadataPhoto)
        indirect case video(Dropbox.FilesMediaMetadataVideo)
        case other(JSON)
    }
}

extension Dropbox.FilesMediaMetadata {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("photo") { return .photo(try Dropbox.FilesMediaMetadataPhoto.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("video") { return .video(try Dropbox.FilesMediaMetadataVideo.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .photo(let value): try Dropbox.FilesMediaMetadataPhoto.coder.json(value)
                case .video(let value): try Dropbox.FilesMediaMetadataVideo.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
