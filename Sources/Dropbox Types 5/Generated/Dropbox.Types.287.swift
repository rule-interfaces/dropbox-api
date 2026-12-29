public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum TeamLogAccountState: Hashable, Sendable, JSON.Coded {
        indirect case locked(Dropbox.TeamLogAccountStateLocked)
        indirect case unlocked(Dropbox.TeamLogAccountStateUnlocked)
        case other(JSON)
    }
}

extension Dropbox.TeamLogAccountState {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("locked") { return .locked(try Dropbox.TeamLogAccountStateLocked.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("unlocked") { return .unlocked(try Dropbox.TeamLogAccountStateUnlocked.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .locked(let value): try Dropbox.TeamLogAccountStateLocked.coder.json(value)
                case .unlocked(let value): try Dropbox.TeamLogAccountStateUnlocked.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
