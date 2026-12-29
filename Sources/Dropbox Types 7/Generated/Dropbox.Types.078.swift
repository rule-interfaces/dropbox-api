public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON

extension Dropbox {
    public enum TeamPoliciesTopLevelContentPolicy: Hashable, Sendable, JSON.Coded {
        indirect case adminOnly(Dropbox.TeamPoliciesTopLevelContentPolicyAdminOnly)
        indirect case everyone(Dropbox.TeamPoliciesTopLevelContentPolicyEveryone)
        case other(JSON)
    }
}

extension Dropbox.TeamPoliciesTopLevelContentPolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("admin_only") { return .adminOnly(try Dropbox.TeamPoliciesTopLevelContentPolicyAdminOnly.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("everyone") { return .everyone(try Dropbox.TeamPoliciesTopLevelContentPolicyEveryone.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .adminOnly(let value): try Dropbox.TeamPoliciesTopLevelContentPolicyAdminOnly.coder.json(value)
                case .everyone(let value): try Dropbox.TeamPoliciesTopLevelContentPolicyEveryone.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
