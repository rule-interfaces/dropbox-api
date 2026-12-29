import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeDomainInvitesRequestToJoinTeam: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeDomainInvitesRequestToJoinTeam.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .domainInvitesRequestToJoinTeam
        }

        private init(tag: Dropbox.TeamLogEventTypeDomainInvitesRequestToJoinTeam.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeDomainInvitesRequestToJoinTeam.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeDomainInvitesRequestToJoinTeam {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case domainInvitesRequestToJoinTeam = "domain_invites_request_to_join_team"
    }
}
