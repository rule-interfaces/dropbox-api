import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsDomainInvitesDeclineRequestToJoinTeamDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsDomainInvitesDeclineRequestToJoinTeamDetails.Tag

        public init() {
            self.tag = .domainInvitesDeclineRequestToJoinTeamDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsDomainInvitesDeclineRequestToJoinTeamDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsDomainInvitesDeclineRequestToJoinTeamDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsDomainInvitesDeclineRequestToJoinTeamDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case domainInvitesDeclineRequestToJoinTeamDetails = "domain_invites_decline_request_to_join_team_details"
    }
}
