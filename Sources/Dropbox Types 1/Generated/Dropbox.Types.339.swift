import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsDeleteTeamInviteLinkDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsDeleteTeamInviteLinkDetails.Tag
        public var linkUrl: String

        public init(linkUrl: String) {
            self.linkUrl = linkUrl
            self.tag = .deleteTeamInviteLinkDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsDeleteTeamInviteLinkDetails.Tag, linkUrl: String) {
            self.tag = tag
            self.linkUrl = linkUrl
        }
    }
}

extension Dropbox.TeamLogEventDetailsDeleteTeamInviteLinkDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsDeleteTeamInviteLinkDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deleteTeamInviteLinkDetails = "delete_team_invite_link_details"
    }
}
