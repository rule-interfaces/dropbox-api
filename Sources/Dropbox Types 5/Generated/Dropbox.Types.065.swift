public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum PaperListPaperDocsSortOrder: Hashable, Sendable, JSON.Coded {
        indirect case ascending(Dropbox.PaperListPaperDocsSortOrderAscending)
        indirect case descending(Dropbox.PaperListPaperDocsSortOrderDescending)
        case other(JSON)
    }
}

extension Dropbox.PaperListPaperDocsSortOrder {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("ascending") { return .ascending(try Dropbox.PaperListPaperDocsSortOrderAscending.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("descending") { return .descending(try Dropbox.PaperListPaperDocsSortOrderDescending.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .ascending(let value): try Dropbox.PaperListPaperDocsSortOrderAscending.coder.json(value)
                case .descending(let value): try Dropbox.PaperListPaperDocsSortOrderDescending.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
