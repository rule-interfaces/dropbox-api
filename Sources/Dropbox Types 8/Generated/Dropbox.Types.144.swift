public import Dropbox_Types_1
public import Dropbox_Types_5
public import Dropbox_Types_7
public import JSON

extension Dropbox {
    public enum TeamLogContextLogInfo: Hashable, Sendable, JSON.Coded {
        indirect case anonymous(Dropbox.TeamLogContextLogInfoAnonymous)
        indirect case nonTeamMember(Dropbox.TeamLogContextLogInfoNonTeamMember)
        indirect case organizationTeam(Dropbox.TeamLogContextLogInfoOrganizationTeam)
        indirect case team(Dropbox.TeamLogContextLogInfoTeam)
        indirect case teamMember(Dropbox.TeamLogContextLogInfoTeamMember)
        indirect case trustedNonTeamMember(Dropbox.TeamLogContextLogInfoTrustedNonTeamMember)
        case other(JSON)
    }
}

extension Dropbox.TeamLogContextLogInfo {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("organization_team") { return .organizationTeam(try Dropbox.TeamLogContextLogInfoOrganizationTeam.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("trusted_non_team_member") { return .trustedNonTeamMember(try Dropbox.TeamLogContextLogInfoTrustedNonTeamMember.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("anonymous") { return .anonymous(try Dropbox.TeamLogContextLogInfoAnonymous.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("non_team_member") { return .nonTeamMember(try Dropbox.TeamLogContextLogInfoNonTeamMember.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("team") { return .team(try Dropbox.TeamLogContextLogInfoTeam.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("team_member") { return .teamMember(try Dropbox.TeamLogContextLogInfoTeamMember.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .anonymous(let value): try Dropbox.TeamLogContextLogInfoAnonymous.coder.json(value)
                case .nonTeamMember(let value): try Dropbox.TeamLogContextLogInfoNonTeamMember.coder.json(value)
                case .organizationTeam(let value): try Dropbox.TeamLogContextLogInfoOrganizationTeam.coder.json(value)
                case .team(let value): try Dropbox.TeamLogContextLogInfoTeam.coder.json(value)
                case .teamMember(let value): try Dropbox.TeamLogContextLogInfoTeamMember.coder.json(value)
                case .trustedNonTeamMember(let value): try Dropbox.TeamLogContextLogInfoTrustedNonTeamMember.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
