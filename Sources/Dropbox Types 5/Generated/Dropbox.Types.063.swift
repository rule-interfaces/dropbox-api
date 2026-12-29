public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum PaperListPaperDocsFilterBy: Hashable, Sendable, JSON.Coded {
        indirect case docsAccessed(Dropbox.PaperListPaperDocsFilterByDocsAccessed)
        indirect case docsCreated(Dropbox.PaperListPaperDocsFilterByDocsCreated)
        case other(JSON)
    }
}

extension Dropbox.PaperListPaperDocsFilterBy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("docs_accessed") { return .docsAccessed(try Dropbox.PaperListPaperDocsFilterByDocsAccessed.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("docs_created") { return .docsCreated(try Dropbox.PaperListPaperDocsFilterByDocsCreated.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .docsAccessed(let value): try Dropbox.PaperListPaperDocsFilterByDocsAccessed.coder.json(value)
                case .docsCreated(let value): try Dropbox.PaperListPaperDocsFilterByDocsCreated.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
