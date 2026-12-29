public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogLockStatus: Hashable, Sendable, JSON.Coded {
        indirect case locked(Dropbox.TeamLogLockStatusLocked)
        indirect case unlocked(Dropbox.TeamLogLockStatusUnlocked)
        case other(JSON)
    }
}

extension Dropbox.TeamLogLockStatus {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("locked") { return .locked(try Dropbox.TeamLogLockStatusLocked.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("unlocked") { return .unlocked(try Dropbox.TeamLogLockStatusUnlocked.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .locked(let value): try Dropbox.TeamLogLockStatusLocked.coder.json(value)
                case .unlocked(let value): try Dropbox.TeamLogLockStatusUnlocked.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
