import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake)
    public struct TeamMemberAddResultTeamLicenseLimit: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamMemberAddResultTeamLicenseLimit.Tag
        public var teamLicenseLimit: String?

        public init(teamLicenseLimit: String? = nil) {
            self.teamLicenseLimit = teamLicenseLimit
            self.tag = .teamLicenseLimit
        }

        private init(tag: Dropbox.TeamMemberAddResultTeamLicenseLimit.Tag, teamLicenseLimit: String?) {
            self.tag = tag
            self.teamLicenseLimit = teamLicenseLimit
        }
    }
}

extension Dropbox.TeamMemberAddResultTeamLicenseLimit.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamMemberAddResultTeamLicenseLimit {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamLicenseLimit = "team_license_limit"
    }
}
