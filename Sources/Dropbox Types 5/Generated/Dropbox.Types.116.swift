public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum FileTaggingTag: Hashable, Sendable, JSON.Coded {
        indirect case userGeneratedTag(Dropbox.FileTaggingTagUserGeneratedTag)
        case other(JSON)
    }
}

extension Dropbox.FileTaggingTag {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("user_generated_tag") { return .userGeneratedTag(try Dropbox.FileTaggingTagUserGeneratedTag.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .userGeneratedTag(let value): try Dropbox.FileTaggingTagUserGeneratedTag.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
