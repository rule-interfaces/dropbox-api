import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamMemberAddResultSuccess: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamMemberAddResultSuccess.Tag
        public var profile: Dropbox.TeamTeamMemberProfile
        public var role: Dropbox.TeamAdminTier

        public init(profile: Dropbox.TeamTeamMemberProfile, role: Dropbox.TeamAdminTier) {
            self.profile = profile
            self.role = role
            self.tag = .success
        }

        private init(tag: Dropbox.TeamMemberAddResultSuccess.Tag, profile: Dropbox.TeamTeamMemberProfile, role: Dropbox.TeamAdminTier) {
            self.tag = tag
            self.profile = profile
            self.role = role
        }
    }
}

extension Dropbox.TeamMemberAddResultSuccess.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamMemberAddResultSuccess {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case success
    }
}
