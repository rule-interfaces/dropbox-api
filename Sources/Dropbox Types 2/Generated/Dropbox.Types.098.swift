import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgDomainInvitesRequestToJoinTeam: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgDomainInvitesRequestToJoinTeam.Tag

        public init() {
            self.tag = .domainInvitesRequestToJoinTeam
        }

        private init(tag: Dropbox.TeamLogEventTypeArgDomainInvitesRequestToJoinTeam.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgDomainInvitesRequestToJoinTeam.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgDomainInvitesRequestToJoinTeam {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case domainInvitesRequestToJoinTeam = "domain_invites_request_to_join_team"
    }
}
