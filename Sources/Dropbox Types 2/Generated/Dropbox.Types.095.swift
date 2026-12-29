import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgDomainInvitesApproveRequestToJoinTeam: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgDomainInvitesApproveRequestToJoinTeam.Tag

        public init() {
            self.tag = .domainInvitesApproveRequestToJoinTeam
        }

        private init(tag: Dropbox.TeamLogEventTypeArgDomainInvitesApproveRequestToJoinTeam.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgDomainInvitesApproveRequestToJoinTeam.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgDomainInvitesApproveRequestToJoinTeam {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case domainInvitesApproveRequestToJoinTeam = "domain_invites_approve_request_to_join_team"
    }
}
