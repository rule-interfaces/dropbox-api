public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogMemberSuggestionsPolicy: Hashable, Sendable, JSON.Coded {
        indirect case disabled(Dropbox.TeamLogMemberSuggestionsPolicyDisabled)
        indirect case enabled(Dropbox.TeamLogMemberSuggestionsPolicyEnabled)
        case other(JSON)
    }
}

extension Dropbox.TeamLogMemberSuggestionsPolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("disabled") { return .disabled(try Dropbox.TeamLogMemberSuggestionsPolicyDisabled.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("enabled") { return .enabled(try Dropbox.TeamLogMemberSuggestionsPolicyEnabled.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .disabled(let value): try Dropbox.TeamLogMemberSuggestionsPolicyDisabled.coder.json(value)
                case .enabled(let value): try Dropbox.TeamLogMemberSuggestionsPolicyEnabled.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
