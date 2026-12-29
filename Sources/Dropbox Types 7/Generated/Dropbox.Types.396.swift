public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogTeamMemberStorageRequestPolicy: Hashable, Sendable, JSON.Coded {
        indirect case `default`(Dropbox.TeamLogTeamMemberStorageRequestPolicyDefault)
        indirect case disabled(Dropbox.TeamLogTeamMemberStorageRequestPolicyDisabled)
        indirect case enabled(Dropbox.TeamLogTeamMemberStorageRequestPolicyEnabled)
        case other(JSON)
    }
}

extension Dropbox.TeamLogTeamMemberStorageRequestPolicy {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("default") { return .`default`(try Dropbox.TeamLogTeamMemberStorageRequestPolicyDefault.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("disabled") { return .disabled(try Dropbox.TeamLogTeamMemberStorageRequestPolicyDisabled.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("enabled") { return .enabled(try Dropbox.TeamLogTeamMemberStorageRequestPolicyEnabled.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .`default`(let value): try Dropbox.TeamLogTeamMemberStorageRequestPolicyDefault.coder.json(value)
                case .disabled(let value): try Dropbox.TeamLogTeamMemberStorageRequestPolicyDisabled.coder.json(value)
                case .enabled(let value): try Dropbox.TeamLogTeamMemberStorageRequestPolicyEnabled.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
