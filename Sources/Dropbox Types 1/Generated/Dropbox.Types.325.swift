import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsDomainInvitesApproveRequestToJoinTeamDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsDomainInvitesApproveRequestToJoinTeamDetails.Tag

        public init() {
            self.tag = .domainInvitesApproveRequestToJoinTeamDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsDomainInvitesApproveRequestToJoinTeamDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsDomainInvitesApproveRequestToJoinTeamDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsDomainInvitesApproveRequestToJoinTeamDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case domainInvitesApproveRequestToJoinTeamDetails = "domain_invites_approve_request_to_join_team_details"
    }
}
