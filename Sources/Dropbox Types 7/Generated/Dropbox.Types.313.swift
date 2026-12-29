import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_6
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsChangedEnterpriseConnectedTeamStatusDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsChangedEnterpriseConnectedTeamStatusDetails.Tag
        public var action: Dropbox.TeamLogFedHandshakeAction
        public var additionalInfo: Dropbox.TeamLogFederationStatusChangeAdditionalInfo
        public var newValue: Dropbox.TeamLogTrustedTeamsRequestState
        public var previousValue: Dropbox.TeamLogTrustedTeamsRequestState

        public init(
            action: Dropbox.TeamLogFedHandshakeAction,
            additionalInfo: Dropbox.TeamLogFederationStatusChangeAdditionalInfo,
            newValue: Dropbox.TeamLogTrustedTeamsRequestState,
            previousValue: Dropbox.TeamLogTrustedTeamsRequestState
        ) {
            self.action = action
            self.additionalInfo = additionalInfo
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .changedEnterpriseConnectedTeamStatusDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsChangedEnterpriseConnectedTeamStatusDetails.Tag,
            action: Dropbox.TeamLogFedHandshakeAction,
            additionalInfo: Dropbox.TeamLogFederationStatusChangeAdditionalInfo,
            newValue: Dropbox.TeamLogTrustedTeamsRequestState,
            previousValue: Dropbox.TeamLogTrustedTeamsRequestState
        ) {
            self.tag = tag
            self.action = action
            self.additionalInfo = additionalInfo
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsChangedEnterpriseConnectedTeamStatusDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsChangedEnterpriseConnectedTeamStatusDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case changedEnterpriseConnectedTeamStatusDetails = "changed_enterprise_connected_team_status_details"
    }
}
