public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON

extension Dropbox {
    public enum TeamUserSelectorArg: Hashable, Sendable, JSON.Coded {
        indirect case teamMemberId(Dropbox.TeamUserSelectorArgTeamMemberId)
        indirect case externalId(Dropbox.TeamUserSelectorArgExternalId)
        indirect case email(Dropbox.TeamUserSelectorArgEmail)
        case other(JSON)
    }
}

extension Dropbox.TeamUserSelectorArg {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("team_member_id") { return .teamMemberId(try Dropbox.TeamUserSelectorArgTeamMemberId.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("external_id") { return .externalId(try Dropbox.TeamUserSelectorArgExternalId.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("email") { return .email(try Dropbox.TeamUserSelectorArgEmail.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .teamMemberId(let value): try Dropbox.TeamUserSelectorArgTeamMemberId.coder.json(value)
                case .externalId(let value): try Dropbox.TeamUserSelectorArgExternalId.coder.json(value)
                case .email(let value): try Dropbox.TeamUserSelectorArgEmail.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
