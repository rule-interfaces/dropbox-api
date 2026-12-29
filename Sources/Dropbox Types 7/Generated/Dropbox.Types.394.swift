public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogTeamBrandingPolicy: Hashable, Sendable, JSON.Coded {
        indirect case disabled(Dropbox.TeamLogTeamBrandingPolicyDisabled)
        indirect case enabled(Dropbox.TeamLogTeamBrandingPolicyEnabled)
        case other(JSON)
    }
}

extension Dropbox.TeamLogTeamBrandingPolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("disabled") { return .disabled(try Dropbox.TeamLogTeamBrandingPolicyDisabled.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("enabled") { return .enabled(try Dropbox.TeamLogTeamBrandingPolicyEnabled.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .disabled(let value): try Dropbox.TeamLogTeamBrandingPolicyDisabled.coder.json(value)
                case .enabled(let value): try Dropbox.TeamLogTeamBrandingPolicyEnabled.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
