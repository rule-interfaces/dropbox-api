import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_6
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsTeamExternalSharingControlsActivationStateChangedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsTeamExternalSharingControlsActivationStateChangedDetails.Tag
        public var newActivationState: Dropbox.TeamLogExternalSharingControlsActivationState
        public var previousActivationState: Dropbox.TeamLogExternalSharingControlsActivationState

        public init(newActivationState: Dropbox.TeamLogExternalSharingControlsActivationState, previousActivationState: Dropbox.TeamLogExternalSharingControlsActivationState) {
            self.newActivationState = newActivationState
            self.previousActivationState = previousActivationState
            self.tag = .teamExternalSharingControlsActivationStateChangedDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsTeamExternalSharingControlsActivationStateChangedDetails.Tag,
            newActivationState: Dropbox.TeamLogExternalSharingControlsActivationState,
            previousActivationState: Dropbox.TeamLogExternalSharingControlsActivationState
        ) {
            self.tag = tag
            self.newActivationState = newActivationState
            self.previousActivationState = previousActivationState
        }
    }
}

extension Dropbox.TeamLogEventDetailsTeamExternalSharingControlsActivationStateChangedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsTeamExternalSharingControlsActivationStateChangedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamExternalSharingControlsActivationStateChangedDetails = "team_external_sharing_controls_activation_state_changed_details"
    }
}
