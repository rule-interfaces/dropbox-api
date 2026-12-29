public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum TeamAdminTier: Hashable, Sendable, JSON.Coded {
        indirect case teamAdmin(Dropbox.TeamAdminTierTeamAdmin)
        indirect case userManagementAdmin(Dropbox.TeamAdminTierUserManagementAdmin)
        indirect case supportAdmin(Dropbox.TeamAdminTierSupportAdmin)
        indirect case memberOnly(Dropbox.TeamAdminTierMemberOnly)
        case other(JSON)
    }
}

extension Dropbox.TeamAdminTier {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("team_admin") { return .teamAdmin(try Dropbox.TeamAdminTierTeamAdmin.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("user_management_admin") { return .userManagementAdmin(try Dropbox.TeamAdminTierUserManagementAdmin.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("support_admin") { return .supportAdmin(try Dropbox.TeamAdminTierSupportAdmin.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("member_only") { return .memberOnly(try Dropbox.TeamAdminTierMemberOnly.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .teamAdmin(let value): try Dropbox.TeamAdminTierTeamAdmin.coder.json(value)
                case .userManagementAdmin(let value): try Dropbox.TeamAdminTierUserManagementAdmin.coder.json(value)
                case .supportAdmin(let value): try Dropbox.TeamAdminTierSupportAdmin.coder.json(value)
                case .memberOnly(let value): try Dropbox.TeamAdminTierMemberOnly.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
