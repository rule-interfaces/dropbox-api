public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum TeamDeleteSecondaryEmailResult: Hashable, Sendable, JSON.Coded {
        indirect case success(Dropbox.TeamDeleteSecondaryEmailResultSuccess)
        indirect case notFound(Dropbox.TeamDeleteSecondaryEmailResultNotFound)
        indirect case cannotRemovePrimary(Dropbox.TeamDeleteSecondaryEmailResultCannotRemovePrimary)
        case other(JSON)
    }
}

extension Dropbox.TeamDeleteSecondaryEmailResult {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("success") { return .success(try Dropbox.TeamDeleteSecondaryEmailResultSuccess.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("not_found") { return .notFound(try Dropbox.TeamDeleteSecondaryEmailResultNotFound.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("cannot_remove_primary") {
                    return .cannotRemovePrimary(try Dropbox.TeamDeleteSecondaryEmailResultCannotRemovePrimary.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .success(let value): try Dropbox.TeamDeleteSecondaryEmailResultSuccess.coder.json(value)
                case .notFound(let value): try Dropbox.TeamDeleteSecondaryEmailResultNotFound.coder.json(value)
                case .cannotRemovePrimary(let value): try Dropbox.TeamDeleteSecondaryEmailResultCannotRemovePrimary.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
