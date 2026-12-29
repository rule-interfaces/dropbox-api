public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogRewindPolicy: Hashable, Sendable, JSON.Coded {
        indirect case adminsOnly(Dropbox.TeamLogRewindPolicyAdminsOnly)
        indirect case everyone(Dropbox.TeamLogRewindPolicyEveryone)
        case other(JSON)
    }
}

extension Dropbox.TeamLogRewindPolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("admins_only") { return .adminsOnly(try Dropbox.TeamLogRewindPolicyAdminsOnly.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("everyone") { return .everyone(try Dropbox.TeamLogRewindPolicyEveryone.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .adminsOnly(let value): try Dropbox.TeamLogRewindPolicyAdminsOnly.coder.json(value)
                case .everyone(let value): try Dropbox.TeamLogRewindPolicyEveryone.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
