public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum FilesSearchMatchType: Hashable, Sendable, JSON.Coded {
        indirect case filename(Dropbox.FilesSearchMatchTypeFilename)
        indirect case content(Dropbox.FilesSearchMatchTypeContent)
        indirect case both(Dropbox.FilesSearchMatchTypeBoth)
        case other(JSON)
    }
}

extension Dropbox.FilesSearchMatchType {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("filename") { return .filename(try Dropbox.FilesSearchMatchTypeFilename.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("content") { return .content(try Dropbox.FilesSearchMatchTypeContent.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("both") { return .both(try Dropbox.FilesSearchMatchTypeBoth.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .filename(let value): try Dropbox.FilesSearchMatchTypeFilename.coder.json(value)
                case .content(let value): try Dropbox.FilesSearchMatchTypeContent.coder.json(value)
                case .both(let value): try Dropbox.FilesSearchMatchTypeBoth.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
