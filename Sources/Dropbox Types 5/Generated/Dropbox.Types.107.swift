public import Dropbox_Types_1
public import JSON

extension Dropbox {
    public enum TeamLogEventCategoryRequest: Hashable, Sendable, JSON.Coded {
        indirect case adminAlerting(Dropbox.TeamLogEventCategoryAdminAlerting)
        indirect case apps(Dropbox.TeamLogEventCategoryApps)
        indirect case comments(Dropbox.TeamLogEventCategoryComments)
        indirect case dash(Dropbox.TeamLogEventCategoryDash)
        indirect case dataGovernance(Dropbox.TeamLogEventCategoryDataGovernance)
        indirect case devices(Dropbox.TeamLogEventCategoryDevices)
        indirect case domains(Dropbox.TeamLogEventCategoryDomains)
        indirect case encryption(Dropbox.TeamLogEventCategoryEncryption)
        indirect case fileOperations(Dropbox.TeamLogEventCategoryFileOperations)
        indirect case fileRequests(Dropbox.TeamLogEventCategoryFileRequests)
        indirect case groups(Dropbox.TeamLogEventCategoryGroups)
        indirect case logins(Dropbox.TeamLogEventCategoryLogins)
        indirect case members(Dropbox.TeamLogEventCategoryMembers)
        indirect case paper(Dropbox.TeamLogEventCategoryPaper)
        indirect case passwords(Dropbox.TeamLogEventCategoryPasswords)
        indirect case protect(Dropbox.TeamLogEventCategoryProtect)
        indirect case reports(Dropbox.TeamLogEventCategoryReports)
        indirect case sharing(Dropbox.TeamLogEventCategorySharing)
        indirect case showcase(Dropbox.TeamLogEventCategoryShowcase)
        indirect case signatures(Dropbox.TeamLogEventCategorySignatures)
        indirect case sso(Dropbox.TeamLogEventCategorySso)
        indirect case teamFolders(Dropbox.TeamLogEventCategoryTeamFolders)
        indirect case teamPolicies(Dropbox.TeamLogEventCategoryTeamPolicies)
        indirect case teamProfile(Dropbox.TeamLogEventCategoryTeamProfile)
        indirect case tfa(Dropbox.TeamLogEventCategoryTfa)
        indirect case trustedTeams(Dropbox.TeamLogEventCategoryTrustedTeams)
        case other(JSON)
    }
}

extension Dropbox.TeamLogEventCategoryRequest {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("admin_alerting") { return .adminAlerting(try Dropbox.TeamLogEventCategoryAdminAlerting.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("apps") { return .apps(try Dropbox.TeamLogEventCategoryApps.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("comments") { return .comments(try Dropbox.TeamLogEventCategoryComments.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("dash") { return .dash(try Dropbox.TeamLogEventCategoryDash.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("data_governance") { return .dataGovernance(try Dropbox.TeamLogEventCategoryDataGovernance.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("devices") { return .devices(try Dropbox.TeamLogEventCategoryDevices.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("domains") { return .domains(try Dropbox.TeamLogEventCategoryDomains.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("encryption") { return .encryption(try Dropbox.TeamLogEventCategoryEncryption.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_operations") { return .fileOperations(try Dropbox.TeamLogEventCategoryFileOperations.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("file_requests") { return .fileRequests(try Dropbox.TeamLogEventCategoryFileRequests.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("groups") { return .groups(try Dropbox.TeamLogEventCategoryGroups.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("logins") { return .logins(try Dropbox.TeamLogEventCategoryLogins.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("members") { return .members(try Dropbox.TeamLogEventCategoryMembers.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("paper") { return .paper(try Dropbox.TeamLogEventCategoryPaper.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("passwords") { return .passwords(try Dropbox.TeamLogEventCategoryPasswords.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("protect") { return .protect(try Dropbox.TeamLogEventCategoryProtect.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("reports") { return .reports(try Dropbox.TeamLogEventCategoryReports.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("sharing") { return .sharing(try Dropbox.TeamLogEventCategorySharing.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("showcase") { return .showcase(try Dropbox.TeamLogEventCategoryShowcase.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("signatures") { return .signatures(try Dropbox.TeamLogEventCategorySignatures.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("sso") { return .sso(try Dropbox.TeamLogEventCategorySso.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("team_folders") { return .teamFolders(try Dropbox.TeamLogEventCategoryTeamFolders.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("team_policies") { return .teamPolicies(try Dropbox.TeamLogEventCategoryTeamPolicies.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("team_profile") { return .teamProfile(try Dropbox.TeamLogEventCategoryTeamProfile.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("tfa") { return .tfa(try Dropbox.TeamLogEventCategoryTfa.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("trusted_teams") { return .trustedTeams(try Dropbox.TeamLogEventCategoryTrustedTeams.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .adminAlerting(let value): try Dropbox.TeamLogEventCategoryAdminAlerting.coder.json(value)
                case .apps(let value): try Dropbox.TeamLogEventCategoryApps.coder.json(value)
                case .comments(let value): try Dropbox.TeamLogEventCategoryComments.coder.json(value)
                case .dash(let value): try Dropbox.TeamLogEventCategoryDash.coder.json(value)
                case .dataGovernance(let value): try Dropbox.TeamLogEventCategoryDataGovernance.coder.json(value)
                case .devices(let value): try Dropbox.TeamLogEventCategoryDevices.coder.json(value)
                case .domains(let value): try Dropbox.TeamLogEventCategoryDomains.coder.json(value)
                case .encryption(let value): try Dropbox.TeamLogEventCategoryEncryption.coder.json(value)
                case .fileOperations(let value): try Dropbox.TeamLogEventCategoryFileOperations.coder.json(value)
                case .fileRequests(let value): try Dropbox.TeamLogEventCategoryFileRequests.coder.json(value)
                case .groups(let value): try Dropbox.TeamLogEventCategoryGroups.coder.json(value)
                case .logins(let value): try Dropbox.TeamLogEventCategoryLogins.coder.json(value)
                case .members(let value): try Dropbox.TeamLogEventCategoryMembers.coder.json(value)
                case .paper(let value): try Dropbox.TeamLogEventCategoryPaper.coder.json(value)
                case .passwords(let value): try Dropbox.TeamLogEventCategoryPasswords.coder.json(value)
                case .protect(let value): try Dropbox.TeamLogEventCategoryProtect.coder.json(value)
                case .reports(let value): try Dropbox.TeamLogEventCategoryReports.coder.json(value)
                case .sharing(let value): try Dropbox.TeamLogEventCategorySharing.coder.json(value)
                case .showcase(let value): try Dropbox.TeamLogEventCategoryShowcase.coder.json(value)
                case .signatures(let value): try Dropbox.TeamLogEventCategorySignatures.coder.json(value)
                case .sso(let value): try Dropbox.TeamLogEventCategorySso.coder.json(value)
                case .teamFolders(let value): try Dropbox.TeamLogEventCategoryTeamFolders.coder.json(value)
                case .teamPolicies(let value): try Dropbox.TeamLogEventCategoryTeamPolicies.coder.json(value)
                case .teamProfile(let value): try Dropbox.TeamLogEventCategoryTeamProfile.coder.json(value)
                case .tfa(let value): try Dropbox.TeamLogEventCategoryTfa.coder.json(value)
                case .trustedTeams(let value): try Dropbox.TeamLogEventCategoryTrustedTeams.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
