public import Dropbox_Types_1
public import Dropbox_Types_5
public import Dropbox_Types_7
public import JSON

extension Dropbox {
    public enum TeamLogUserLogInfo: Hashable, Sendable, JSON.Coded {
        indirect case nonTeamMember(Dropbox.TeamLogUserLogInfoNonTeamMember)
        indirect case teamMember(Dropbox.TeamLogUserLogInfoTeamMember)
        indirect case trustedNonTeamMember(Dropbox.TeamLogUserLogInfoTrustedNonTeamMember)
        indirect case otherValue(Dropbox.TeamLogUserLogInfoOther)
        case other(JSON)
    }
}

extension Dropbox.TeamLogUserLogInfo {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("trusted_non_team_member") { return .trustedNonTeamMember(try Dropbox.TeamLogUserLogInfoTrustedNonTeamMember.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("non_team_member") { return .nonTeamMember(try Dropbox.TeamLogUserLogInfoNonTeamMember.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("team_member") { return .teamMember(try Dropbox.TeamLogUserLogInfoTeamMember.coder.parse(json: json)) }
                if json.isObject && Dropbox.has(json, [".tag"]) { return .otherValue(try Dropbox.TeamLogUserLogInfoOther.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .nonTeamMember(let value): try Dropbox.TeamLogUserLogInfoNonTeamMember.coder.json(value)
                case .teamMember(let value): try Dropbox.TeamLogUserLogInfoTeamMember.coder.json(value)
                case .trustedNonTeamMember(let value): try Dropbox.TeamLogUserLogInfoTrustedNonTeamMember.coder.json(value)
                case .otherValue(let value): try Dropbox.TeamLogUserLogInfoOther.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
