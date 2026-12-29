public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum FilesSearchOrderBy: Hashable, Sendable, JSON.Coded {
        indirect case relevance(Dropbox.FilesSearchOrderByRelevance)
        indirect case lastModifiedTime(Dropbox.FilesSearchOrderByLastModifiedTime)
        case other(JSON)
    }
}

extension Dropbox.FilesSearchOrderBy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("relevance") { return .relevance(try Dropbox.FilesSearchOrderByRelevance.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("last_modified_time") { return .lastModifiedTime(try Dropbox.FilesSearchOrderByLastModifiedTime.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .relevance(let value): try Dropbox.FilesSearchOrderByRelevance.coder.json(value)
                case .lastModifiedTime(let value): try Dropbox.FilesSearchOrderByLastModifiedTime.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
