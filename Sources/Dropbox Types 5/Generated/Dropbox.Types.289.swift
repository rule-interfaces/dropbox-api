public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum TeamLogAdminRole: Hashable, Sendable, JSON.Coded {
        indirect case billingAdmin(Dropbox.TeamLogAdminRoleBillingAdmin)
        indirect case complianceAdmin(Dropbox.TeamLogAdminRoleComplianceAdmin)
        indirect case contentAdmin(Dropbox.TeamLogAdminRoleContentAdmin)
        indirect case deprecatedFreemiumTeamMember(Dropbox.TeamLogAdminRoleDeprecatedFreemiumTeamMember)
        indirect case freemiumTeamCreator(Dropbox.TeamLogAdminRoleFreemiumTeamCreator)
        indirect case limitedAdmin(Dropbox.TeamLogAdminRoleLimitedAdmin)
        indirect case memberOnly(Dropbox.TeamLogAdminRoleMemberOnly)
        indirect case reportingAdmin(Dropbox.TeamLogAdminRoleReportingAdmin)
        indirect case securityAdmin(Dropbox.TeamLogAdminRoleSecurityAdmin)
        indirect case supportAdmin(Dropbox.TeamLogAdminRoleSupportAdmin)
        indirect case teamAdmin(Dropbox.TeamLogAdminRoleTeamAdmin)
        indirect case userManagementAdmin(Dropbox.TeamLogAdminRoleUserManagementAdmin)
        case other(JSON)
    }
}

extension Dropbox.TeamLogAdminRole {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("billing_admin") { return .billingAdmin(try Dropbox.TeamLogAdminRoleBillingAdmin.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("compliance_admin") { return .complianceAdmin(try Dropbox.TeamLogAdminRoleComplianceAdmin.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("content_admin") { return .contentAdmin(try Dropbox.TeamLogAdminRoleContentAdmin.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("deprecated_freemium_team_member") {
                    return .deprecatedFreemiumTeamMember(try Dropbox.TeamLogAdminRoleDeprecatedFreemiumTeamMember.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("freemium_team_creator") { return .freemiumTeamCreator(try Dropbox.TeamLogAdminRoleFreemiumTeamCreator.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("limited_admin") { return .limitedAdmin(try Dropbox.TeamLogAdminRoleLimitedAdmin.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("member_only") { return .memberOnly(try Dropbox.TeamLogAdminRoleMemberOnly.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("reporting_admin") { return .reportingAdmin(try Dropbox.TeamLogAdminRoleReportingAdmin.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("security_admin") { return .securityAdmin(try Dropbox.TeamLogAdminRoleSecurityAdmin.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("support_admin") { return .supportAdmin(try Dropbox.TeamLogAdminRoleSupportAdmin.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("team_admin") { return .teamAdmin(try Dropbox.TeamLogAdminRoleTeamAdmin.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("user_management_admin") { return .userManagementAdmin(try Dropbox.TeamLogAdminRoleUserManagementAdmin.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .billingAdmin(let value): try Dropbox.TeamLogAdminRoleBillingAdmin.coder.json(value)
                case .complianceAdmin(let value): try Dropbox.TeamLogAdminRoleComplianceAdmin.coder.json(value)
                case .contentAdmin(let value): try Dropbox.TeamLogAdminRoleContentAdmin.coder.json(value)
                case .deprecatedFreemiumTeamMember(let value): try Dropbox.TeamLogAdminRoleDeprecatedFreemiumTeamMember.coder.json(value)
                case .freemiumTeamCreator(let value): try Dropbox.TeamLogAdminRoleFreemiumTeamCreator.coder.json(value)
                case .limitedAdmin(let value): try Dropbox.TeamLogAdminRoleLimitedAdmin.coder.json(value)
                case .memberOnly(let value): try Dropbox.TeamLogAdminRoleMemberOnly.coder.json(value)
                case .reportingAdmin(let value): try Dropbox.TeamLogAdminRoleReportingAdmin.coder.json(value)
                case .securityAdmin(let value): try Dropbox.TeamLogAdminRoleSecurityAdmin.coder.json(value)
                case .supportAdmin(let value): try Dropbox.TeamLogAdminRoleSupportAdmin.coder.json(value)
                case .teamAdmin(let value): try Dropbox.TeamLogAdminRoleTeamAdmin.coder.json(value)
                case .userManagementAdmin(let value): try Dropbox.TeamLogAdminRoleUserManagementAdmin.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
