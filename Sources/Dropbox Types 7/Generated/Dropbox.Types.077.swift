public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON

extension Dropbox {
    public enum TeamPoliciesSuggestMembersPolicy: Hashable, Sendable, JSON.Coded {
        indirect case disabled(Dropbox.TeamPoliciesSuggestMembersPolicyDisabled)
        indirect case enabled(Dropbox.TeamPoliciesSuggestMembersPolicyEnabled)
        case other(JSON)
    }
}

extension Dropbox.TeamPoliciesSuggestMembersPolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("disabled") { return .disabled(try Dropbox.TeamPoliciesSuggestMembersPolicyDisabled.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("enabled") { return .enabled(try Dropbox.TeamPoliciesSuggestMembersPolicyEnabled.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .disabled(let value): try Dropbox.TeamPoliciesSuggestMembersPolicyDisabled.coder.json(value)
                case .enabled(let value): try Dropbox.TeamPoliciesSuggestMembersPolicyEnabled.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
