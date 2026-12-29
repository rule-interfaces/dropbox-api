public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON

extension Dropbox {
    public enum TeamPoliciesSmartSyncPolicy: Hashable, Sendable, JSON.Coded {
        indirect case local(Dropbox.TeamPoliciesSmartSyncPolicyLocal)
        indirect case onDemand(Dropbox.TeamPoliciesSmartSyncPolicyOnDemand)
        case other(JSON)
    }
}

extension Dropbox.TeamPoliciesSmartSyncPolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("local") { return .local(try Dropbox.TeamPoliciesSmartSyncPolicyLocal.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("on_demand") { return .onDemand(try Dropbox.TeamPoliciesSmartSyncPolicyOnDemand.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .local(let value): try Dropbox.TeamPoliciesSmartSyncPolicyLocal.coder.json(value)
                case .onDemand(let value): try Dropbox.TeamPoliciesSmartSyncPolicyOnDemand.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
