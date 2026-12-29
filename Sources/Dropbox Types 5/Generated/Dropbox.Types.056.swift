public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum PaperPaperDocPermissionLevelRequest: Hashable, Sendable, JSON.Coded {
        indirect case edit(Dropbox.PaperPaperDocPermissionLevelEdit)
        indirect case viewAndComment(Dropbox.PaperPaperDocPermissionLevelViewAndComment)
        case other(JSON)
    }
}

extension Dropbox.PaperPaperDocPermissionLevelRequest {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("edit") { return .edit(try Dropbox.PaperPaperDocPermissionLevelEdit.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("view_and_comment") { return .viewAndComment(try Dropbox.PaperPaperDocPermissionLevelViewAndComment.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .edit(let value): try Dropbox.PaperPaperDocPermissionLevelEdit.coder.json(value)
                case .viewAndComment(let value): try Dropbox.PaperPaperDocPermissionLevelViewAndComment.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
