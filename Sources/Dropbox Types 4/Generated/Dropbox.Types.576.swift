import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogFederationStatusChangeAdditionalInfoNonTrustedTeamDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogFederationStatusChangeAdditionalInfoNonTrustedTeamDetails.Tag
        public var team: String

        public init(team: String) {
            self.team = team
            self.tag = .nonTrustedTeamDetails
        }

        private init(tag: Dropbox.TeamLogFederationStatusChangeAdditionalInfoNonTrustedTeamDetails.Tag, team: String) {
            self.tag = tag
            self.team = team
        }
    }
}

extension Dropbox.TeamLogFederationStatusChangeAdditionalInfoNonTrustedTeamDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogFederationStatusChangeAdditionalInfoNonTrustedTeamDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case nonTrustedTeamDetails = "non_trusted_team_details"
    }
}
