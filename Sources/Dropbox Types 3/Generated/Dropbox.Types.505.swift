import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeDeleteTeamInviteLink: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeDeleteTeamInviteLink.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .deleteTeamInviteLink
        }

        private init(tag: Dropbox.TeamLogEventTypeDeleteTeamInviteLink.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeDeleteTeamInviteLink.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeDeleteTeamInviteLink {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deleteTeamInviteLink = "delete_team_invite_link"
    }
}
