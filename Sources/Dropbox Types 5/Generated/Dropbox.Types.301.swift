public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum TeamLogClassificationPolicyEnumWrapper: Hashable, Sendable, JSON.Coded {
        indirect case disabled(Dropbox.TeamLogClassificationPolicyEnumWrapperDisabled)
        indirect case enabled(Dropbox.TeamLogClassificationPolicyEnumWrapperEnabled)
        indirect case memberAndTeamFolders(Dropbox.TeamLogClassificationPolicyEnumWrapperMemberAndTeamFolders)
        indirect case teamFolders(Dropbox.TeamLogClassificationPolicyEnumWrapperTeamFolders)
        case other(JSON)
    }
}

extension Dropbox.TeamLogClassificationPolicyEnumWrapper {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("disabled") { return .disabled(try Dropbox.TeamLogClassificationPolicyEnumWrapperDisabled.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("enabled") { return .enabled(try Dropbox.TeamLogClassificationPolicyEnumWrapperEnabled.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("member_and_team_folders") {
                    return .memberAndTeamFolders(try Dropbox.TeamLogClassificationPolicyEnumWrapperMemberAndTeamFolders.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("team_folders") { return .teamFolders(try Dropbox.TeamLogClassificationPolicyEnumWrapperTeamFolders.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .disabled(let value): try Dropbox.TeamLogClassificationPolicyEnumWrapperDisabled.coder.json(value)
                case .enabled(let value): try Dropbox.TeamLogClassificationPolicyEnumWrapperEnabled.coder.json(value)
                case .memberAndTeamFolders(let value): try Dropbox.TeamLogClassificationPolicyEnumWrapperMemberAndTeamFolders.coder.json(value)
                case .teamFolders(let value): try Dropbox.TeamLogClassificationPolicyEnumWrapperTeamFolders.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
