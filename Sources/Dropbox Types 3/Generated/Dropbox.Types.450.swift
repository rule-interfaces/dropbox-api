import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeDomainInvitesDeclineRequestToJoinTeam: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeDomainInvitesDeclineRequestToJoinTeam.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .domainInvitesDeclineRequestToJoinTeam
        }

        private init(tag: Dropbox.TeamLogEventTypeDomainInvitesDeclineRequestToJoinTeam.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeDomainInvitesDeclineRequestToJoinTeam.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeDomainInvitesDeclineRequestToJoinTeam {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case domainInvitesDeclineRequestToJoinTeam = "domain_invites_decline_request_to_join_team"
    }
}
