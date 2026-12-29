public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogFedAdminRole: Hashable, Sendable, JSON.Coded {
        indirect case enterpriseAdmin(Dropbox.TeamLogFedAdminRoleEnterpriseAdmin)
        indirect case notEnterpriseAdmin(Dropbox.TeamLogFedAdminRoleNotEnterpriseAdmin)
        case other(JSON)
    }
}

extension Dropbox.TeamLogFedAdminRole {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("enterprise_admin") { return .enterpriseAdmin(try Dropbox.TeamLogFedAdminRoleEnterpriseAdmin.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("not_enterprise_admin") { return .notEnterpriseAdmin(try Dropbox.TeamLogFedAdminRoleNotEnterpriseAdmin.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .enterpriseAdmin(let value): try Dropbox.TeamLogFedAdminRoleEnterpriseAdmin.coder.json(value)
                case .notEnterpriseAdmin(let value): try Dropbox.TeamLogFedAdminRoleNotEnterpriseAdmin.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
