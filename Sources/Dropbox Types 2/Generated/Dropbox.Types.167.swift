import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgDeleteTeamInviteLink: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgDeleteTeamInviteLink.Tag

        public init() {
            self.tag = .deleteTeamInviteLink
        }

        private init(tag: Dropbox.TeamLogEventTypeArgDeleteTeamInviteLink.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgDeleteTeamInviteLink.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgDeleteTeamInviteLink {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deleteTeamInviteLink = "delete_team_invite_link"
    }
}
