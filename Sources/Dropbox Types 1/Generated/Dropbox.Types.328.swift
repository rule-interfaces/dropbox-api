import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsDomainInvitesRequestToJoinTeamDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsDomainInvitesRequestToJoinTeamDetails.Tag

        public init() {
            self.tag = .domainInvitesRequestToJoinTeamDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsDomainInvitesRequestToJoinTeamDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsDomainInvitesRequestToJoinTeamDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsDomainInvitesRequestToJoinTeamDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case domainInvitesRequestToJoinTeamDetails = "domain_invites_request_to_join_team_details"
    }
}
