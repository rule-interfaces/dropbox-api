import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamMemberAddV2ResultSuccess: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamMemberAddV2ResultSuccess.Tag
        public var profile: Dropbox.TeamTeamMemberProfile
        public var roles: [Dropbox.TeamTeamMemberRole]?

        public init(profile: Dropbox.TeamTeamMemberProfile, roles: [Dropbox.TeamTeamMemberRole]? = nil) {
            self.profile = profile
            self.roles = roles
            self.tag = .success
        }

        private init(tag: Dropbox.TeamMemberAddV2ResultSuccess.Tag, profile: Dropbox.TeamTeamMemberProfile, roles: [Dropbox.TeamTeamMemberRole]?) {
            self.tag = tag
            self.profile = profile
            self.roles = roles
        }
    }
}

extension Dropbox.TeamMemberAddV2ResultSuccess.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamMemberAddV2ResultSuccess {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case success
    }
}
