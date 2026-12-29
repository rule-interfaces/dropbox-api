public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON

extension Dropbox {
    public enum TeamLogTwoAccountPolicy: Hashable, Sendable, JSON.Coded {
        indirect case disabled(Dropbox.TeamLogTwoAccountPolicyDisabled)
        indirect case enabled(Dropbox.TeamLogTwoAccountPolicyEnabled)
        case other(JSON)
    }
}

extension Dropbox.TeamLogTwoAccountPolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("disabled") { return .disabled(try Dropbox.TeamLogTwoAccountPolicyDisabled.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("enabled") { return .enabled(try Dropbox.TeamLogTwoAccountPolicyEnabled.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .disabled(let value): try Dropbox.TeamLogTwoAccountPolicyDisabled.coder.json(value)
                case .enabled(let value): try Dropbox.TeamLogTwoAccountPolicyEnabled.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
