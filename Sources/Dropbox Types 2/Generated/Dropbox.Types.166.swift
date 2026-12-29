import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgCreateTeamInviteLink: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgCreateTeamInviteLink.Tag

        public init() {
            self.tag = .createTeamInviteLink
        }

        private init(tag: Dropbox.TeamLogEventTypeArgCreateTeamInviteLink.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgCreateTeamInviteLink.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgCreateTeamInviteLink {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case createTeamInviteLink = "create_team_invite_link"
    }
}
