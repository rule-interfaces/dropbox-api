public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum PaperListPaperDocsSortBy: Hashable, Sendable, JSON.Coded {
        indirect case accessed(Dropbox.PaperListPaperDocsSortByAccessed)
        indirect case modified(Dropbox.PaperListPaperDocsSortByModified)
        indirect case created(Dropbox.PaperListPaperDocsSortByCreated)
        case other(JSON)
    }
}

extension Dropbox.PaperListPaperDocsSortBy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("accessed") { return .accessed(try Dropbox.PaperListPaperDocsSortByAccessed.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("modified") { return .modified(try Dropbox.PaperListPaperDocsSortByModified.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("created") { return .created(try Dropbox.PaperListPaperDocsSortByCreated.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .accessed(let value): try Dropbox.PaperListPaperDocsSortByAccessed.coder.json(value)
                case .modified(let value): try Dropbox.PaperListPaperDocsSortByModified.coder.json(value)
                case .created(let value): try Dropbox.PaperListPaperDocsSortByCreated.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
