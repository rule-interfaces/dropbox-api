public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON

extension Dropbox {
    public enum TeamPoliciesSmarterSmartSyncPolicyState: Hashable, Sendable, JSON.Coded {
        indirect case disabled(Dropbox.TeamPoliciesSmarterSmartSyncPolicyStateDisabled)
        indirect case enabled(Dropbox.TeamPoliciesSmarterSmartSyncPolicyStateEnabled)
        case other(JSON)
    }
}

extension Dropbox.TeamPoliciesSmarterSmartSyncPolicyState {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("disabled") { return .disabled(try Dropbox.TeamPoliciesSmarterSmartSyncPolicyStateDisabled.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("enabled") { return .enabled(try Dropbox.TeamPoliciesSmarterSmartSyncPolicyStateEnabled.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .disabled(let value): try Dropbox.TeamPoliciesSmarterSmartSyncPolicyStateDisabled.coder.json(value)
                case .enabled(let value): try Dropbox.TeamPoliciesSmarterSmartSyncPolicyStateEnabled.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
