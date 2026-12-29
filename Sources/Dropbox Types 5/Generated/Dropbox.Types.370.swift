public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum TeamLogAlertRecipientsSettingType: Hashable, Sendable, JSON.Coded {
        indirect case customList(Dropbox.TeamLogAlertRecipientsSettingTypeCustomList)
        indirect case invalid(Dropbox.TeamLogAlertRecipientsSettingTypeInvalid)
        indirect case none(Dropbox.TeamLogAlertRecipientsSettingTypeNone)
        indirect case teamAdmins(Dropbox.TeamLogAlertRecipientsSettingTypeTeamAdmins)
        case other(JSON)
    }
}

extension Dropbox.TeamLogAlertRecipientsSettingType {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("custom_list") { return .customList(try Dropbox.TeamLogAlertRecipientsSettingTypeCustomList.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("invalid") { return .invalid(try Dropbox.TeamLogAlertRecipientsSettingTypeInvalid.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("none") { return .none(try Dropbox.TeamLogAlertRecipientsSettingTypeNone.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("team_admins") { return .teamAdmins(try Dropbox.TeamLogAlertRecipientsSettingTypeTeamAdmins.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .customList(let value): try Dropbox.TeamLogAlertRecipientsSettingTypeCustomList.coder.json(value)
                case .invalid(let value): try Dropbox.TeamLogAlertRecipientsSettingTypeInvalid.coder.json(value)
                case .none(let value): try Dropbox.TeamLogAlertRecipientsSettingTypeNone.coder.json(value)
                case .teamAdmins(let value): try Dropbox.TeamLogAlertRecipientsSettingTypeTeamAdmins.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
