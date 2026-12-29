import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsCreateTeamInviteLinkDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsCreateTeamInviteLinkDetails.Tag
        public var expiryDate: String
        public var linkUrl: String

        public init(expiryDate: String, linkUrl: String) {
            self.expiryDate = expiryDate
            self.linkUrl = linkUrl
            self.tag = .createTeamInviteLinkDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsCreateTeamInviteLinkDetails.Tag, expiryDate: String, linkUrl: String) {
            self.tag = tag
            self.expiryDate = expiryDate
            self.linkUrl = linkUrl
        }
    }
}

extension Dropbox.TeamLogEventDetailsCreateTeamInviteLinkDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsCreateTeamInviteLinkDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case createTeamInviteLinkDetails = "create_team_invite_link_details"
    }
}
