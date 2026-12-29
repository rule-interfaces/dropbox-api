import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgChangedEnterpriseConnectedTeamStatus: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgChangedEnterpriseConnectedTeamStatus.Tag

        public init() {
            self.tag = .changedEnterpriseConnectedTeamStatus
        }

        private init(tag: Dropbox.TeamLogEventTypeArgChangedEnterpriseConnectedTeamStatus.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgChangedEnterpriseConnectedTeamStatus.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgChangedEnterpriseConnectedTeamStatus {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case changedEnterpriseConnectedTeamStatus = "changed_enterprise_connected_team_status"
    }
}
