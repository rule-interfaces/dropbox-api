import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamTeamMemberInfoV2: Hashable, Sendable, JSON.Coded {
        public var profile: Dropbox.TeamTeamMemberProfile
        public var roles: [Dropbox.TeamTeamMemberRole]?

        public init(profile: Dropbox.TeamTeamMemberProfile, roles: [Dropbox.TeamTeamMemberRole]? = nil) {
            self.profile = profile
            self.roles = roles
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamMembersGetInfoItemMemberInfo: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamMembersGetInfoItemMemberInfo.Tag
        public var profile: Dropbox.TeamTeamMemberProfile
        public var role: Dropbox.TeamAdminTier

        public init(profile: Dropbox.TeamTeamMemberProfile, role: Dropbox.TeamAdminTier) {
            self.profile = profile
            self.role = role
            self.tag = .memberInfo
        }

        private init(tag: Dropbox.TeamMembersGetInfoItemMemberInfo.Tag, profile: Dropbox.TeamTeamMemberProfile, role: Dropbox.TeamAdminTier) {
            self.tag = tag
            self.profile = profile
            self.role = role
        }
    }
}

extension Dropbox.TeamMembersGetInfoItemMemberInfo.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamMembersGetInfoItemMemberInfo {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberInfo = "member_info"
    }
}
