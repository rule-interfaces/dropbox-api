import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSfTeamInviteChangeRole: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSfTeamInviteChangeRole.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .sfTeamInviteChangeRole
        }

        private init(tag: Dropbox.TeamLogEventTypeSfTeamInviteChangeRole.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSfTeamInviteChangeRole.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSfTeamInviteChangeRole {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sfTeamInviteChangeRole = "sf_team_invite_change_role"
    }
}
