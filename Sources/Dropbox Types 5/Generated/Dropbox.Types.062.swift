public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum PaperPaperDocStatus: Hashable, Sendable, JSON.Coded {
        indirect case active(Dropbox.PaperPaperDocStatusActive)
        indirect case deleted(Dropbox.PaperPaperDocStatusDeleted)
        case other(JSON)
    }
}

extension Dropbox.PaperPaperDocStatus {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("active") { return .active(try Dropbox.PaperPaperDocStatusActive.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("deleted") { return .deleted(try Dropbox.PaperPaperDocStatusDeleted.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .active(let value): try Dropbox.PaperPaperDocStatusActive.coder.json(value)
                case .deleted(let value): try Dropbox.PaperPaperDocStatusDeleted.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
