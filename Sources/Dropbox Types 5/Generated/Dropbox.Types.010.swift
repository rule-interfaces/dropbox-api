public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum PaperUserOnPaperDocFilter: Hashable, Sendable, JSON.Coded {
        indirect case visited(Dropbox.PaperUserOnPaperDocFilterVisited)
        indirect case shared(Dropbox.PaperUserOnPaperDocFilterShared)
        case other(JSON)
    }
}

extension Dropbox.PaperUserOnPaperDocFilter {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("visited") { return .visited(try Dropbox.PaperUserOnPaperDocFilterVisited.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("shared") { return .shared(try Dropbox.PaperUserOnPaperDocFilterShared.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .visited(let value): try Dropbox.PaperUserOnPaperDocFilterVisited.coder.json(value)
                case .shared(let value): try Dropbox.PaperUserOnPaperDocFilterShared.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
