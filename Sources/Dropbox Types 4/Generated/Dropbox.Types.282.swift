import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeTeamExternalSharingControlsRecipientListsChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeTeamExternalSharingControlsRecipientListsChanged.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .teamExternalSharingControlsRecipientListsChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeTeamExternalSharingControlsRecipientListsChanged.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeTeamExternalSharingControlsRecipientListsChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeTeamExternalSharingControlsRecipientListsChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamExternalSharingControlsRecipientListsChanged = "team_external_sharing_controls_recipient_lists_changed"
    }
}
