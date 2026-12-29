import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgTeamExternalSharingControlsRecipientListsChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgTeamExternalSharingControlsRecipientListsChanged.Tag

        public init() {
            self.tag = .teamExternalSharingControlsRecipientListsChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeArgTeamExternalSharingControlsRecipientListsChanged.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgTeamExternalSharingControlsRecipientListsChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgTeamExternalSharingControlsRecipientListsChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamExternalSharingControlsRecipientListsChanged = "team_external_sharing_controls_recipient_lists_changed"
    }
}
