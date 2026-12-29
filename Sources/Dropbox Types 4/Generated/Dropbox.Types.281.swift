import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeTeamExternalSharingControlsActivationStateChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeTeamExternalSharingControlsActivationStateChanged.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .teamExternalSharingControlsActivationStateChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeTeamExternalSharingControlsActivationStateChanged.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeTeamExternalSharingControlsActivationStateChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeTeamExternalSharingControlsActivationStateChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamExternalSharingControlsActivationStateChanged = "team_external_sharing_controls_activation_state_changed"
    }
}
