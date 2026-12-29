import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSfTeamInviteChangeRole: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSfTeamInviteChangeRole.Tag

        public init() {
            self.tag = .sfTeamInviteChangeRole
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSfTeamInviteChangeRole.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSfTeamInviteChangeRole.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSfTeamInviteChangeRole {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sfTeamInviteChangeRole = "sf_team_invite_change_role"
    }
}
