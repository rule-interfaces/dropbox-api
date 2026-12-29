import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogFederationStatusChangeAdditionalInfoConnectedTeamName: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogFederationStatusChangeAdditionalInfoConnectedTeamName.Tag
        public var team: String

        public init(team: String) {
            self.team = team
            self.tag = .connectedTeamName
        }

        private init(tag: Dropbox.TeamLogFederationStatusChangeAdditionalInfoConnectedTeamName.Tag, team: String) {
            self.tag = tag
            self.team = team
        }
    }
}

extension Dropbox.TeamLogFederationStatusChangeAdditionalInfoConnectedTeamName.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogFederationStatusChangeAdditionalInfoConnectedTeamName {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case connectedTeamName = "connected_team_name"
    }
}
