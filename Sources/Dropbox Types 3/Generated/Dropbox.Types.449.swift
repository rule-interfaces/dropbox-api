import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeDomainInvitesApproveRequestToJoinTeam: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeDomainInvitesApproveRequestToJoinTeam.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .domainInvitesApproveRequestToJoinTeam
        }

        private init(tag: Dropbox.TeamLogEventTypeDomainInvitesApproveRequestToJoinTeam.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeDomainInvitesApproveRequestToJoinTeam.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeDomainInvitesApproveRequestToJoinTeam {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case domainInvitesApproveRequestToJoinTeam = "domain_invites_approve_request_to_join_team"
    }
}
