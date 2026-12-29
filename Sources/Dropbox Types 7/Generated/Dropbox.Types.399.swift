public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogTopLevelContentPolicy: Hashable, Sendable, JSON.Coded {
        indirect case adminsOnly(Dropbox.TeamLogTopLevelContentPolicyAdminsOnly)
        indirect case everyone(Dropbox.TeamLogTopLevelContentPolicyEveryone)
        case other(JSON)
    }
}

extension Dropbox.TeamLogTopLevelContentPolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("admins_only") { return .adminsOnly(try Dropbox.TeamLogTopLevelContentPolicyAdminsOnly.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("everyone") { return .everyone(try Dropbox.TeamLogTopLevelContentPolicyEveryone.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .adminsOnly(let value): try Dropbox.TeamLogTopLevelContentPolicyAdminsOnly.coder.json(value)
                case .everyone(let value): try Dropbox.TeamLogTopLevelContentPolicyEveryone.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
