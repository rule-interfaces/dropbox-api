public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum TeamLogDispositionActionType: Hashable, Sendable, JSON.Coded {
        indirect case automaticDelete(Dropbox.TeamLogDispositionActionTypeAutomaticDelete)
        indirect case automaticPermanentlyDelete(Dropbox.TeamLogDispositionActionTypeAutomaticPermanentlyDelete)
        case other(JSON)
    }
}

extension Dropbox.TeamLogDispositionActionType {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("automatic_delete") { return .automaticDelete(try Dropbox.TeamLogDispositionActionTypeAutomaticDelete.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("automatic_permanently_delete") {
                    return .automaticPermanentlyDelete(try Dropbox.TeamLogDispositionActionTypeAutomaticPermanentlyDelete.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .automaticDelete(let value): try Dropbox.TeamLogDispositionActionTypeAutomaticDelete.coder.json(value)
                case .automaticPermanentlyDelete(let value): try Dropbox.TeamLogDispositionActionTypeAutomaticPermanentlyDelete.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
