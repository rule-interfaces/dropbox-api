import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake)
    public struct TeamMemberAddV2ResultTeamLicenseLimit: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamMemberAddV2ResultTeamLicenseLimit.Tag
        public var teamLicenseLimit: String?

        public init(teamLicenseLimit: String? = nil) {
            self.teamLicenseLimit = teamLicenseLimit
            self.tag = .teamLicenseLimit
        }

        private init(tag: Dropbox.TeamMemberAddV2ResultTeamLicenseLimit.Tag, teamLicenseLimit: String?) {
            self.tag = tag
            self.teamLicenseLimit = teamLicenseLimit
        }
    }
}

extension Dropbox.TeamMemberAddV2ResultTeamLicenseLimit.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamMemberAddV2ResultTeamLicenseLimit {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamLicenseLimit = "team_license_limit"
    }
}
