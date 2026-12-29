import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgTeamExternalSharingControlsActivationStateChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgTeamExternalSharingControlsActivationStateChanged.Tag

        public init() {
            self.tag = .teamExternalSharingControlsActivationStateChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeArgTeamExternalSharingControlsActivationStateChanged.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgTeamExternalSharingControlsActivationStateChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgTeamExternalSharingControlsActivationStateChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamExternalSharingControlsActivationStateChanged = "team_external_sharing_controls_activation_state_changed"
    }
}
