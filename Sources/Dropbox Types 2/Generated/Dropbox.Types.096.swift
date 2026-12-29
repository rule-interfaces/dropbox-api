import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgDomainInvitesDeclineRequestToJoinTeam: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgDomainInvitesDeclineRequestToJoinTeam.Tag

        public init() {
            self.tag = .domainInvitesDeclineRequestToJoinTeam
        }

        private init(tag: Dropbox.TeamLogEventTypeArgDomainInvitesDeclineRequestToJoinTeam.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgDomainInvitesDeclineRequestToJoinTeam.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgDomainInvitesDeclineRequestToJoinTeam {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case domainInvitesDeclineRequestToJoinTeam = "domain_invites_decline_request_to_join_team"
    }
}
