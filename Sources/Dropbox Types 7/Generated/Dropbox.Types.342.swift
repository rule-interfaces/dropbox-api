public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogPaperAccessType: Hashable, Sendable, JSON.Coded {
        indirect case commenter(Dropbox.TeamLogPaperAccessTypeCommenter)
        indirect case editor(Dropbox.TeamLogPaperAccessTypeEditor)
        indirect case viewer(Dropbox.TeamLogPaperAccessTypeViewer)
        case other(JSON)
    }
}

extension Dropbox.TeamLogPaperAccessType {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("commenter") { return .commenter(try Dropbox.TeamLogPaperAccessTypeCommenter.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("editor") { return .editor(try Dropbox.TeamLogPaperAccessTypeEditor.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("viewer") { return .viewer(try Dropbox.TeamLogPaperAccessTypeViewer.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .commenter(let value): try Dropbox.TeamLogPaperAccessTypeCommenter.coder.json(value)
                case .editor(let value): try Dropbox.TeamLogPaperAccessTypeEditor.coder.json(value)
                case .viewer(let value): try Dropbox.TeamLogPaperAccessTypeViewer.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
