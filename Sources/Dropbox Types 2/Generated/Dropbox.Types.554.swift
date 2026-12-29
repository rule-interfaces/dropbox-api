import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsTeamExternalSharingControlsRecipientListsChangedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsTeamExternalSharingControlsRecipientListsChangedDetails.Tag
        public var addedApprovedEntries: [String]?
        public var addedBlockedEntries: [String]?
        public var removedApprovedEntries: [String]?
        public var removedBlockedEntries: [String]?

        public init(addedApprovedEntries: [String]? = nil, addedBlockedEntries: [String]? = nil, removedApprovedEntries: [String]? = nil, removedBlockedEntries: [String]? = nil) {
            self.addedApprovedEntries = addedApprovedEntries
            self.addedBlockedEntries = addedBlockedEntries
            self.removedApprovedEntries = removedApprovedEntries
            self.removedBlockedEntries = removedBlockedEntries
            self.tag = .teamExternalSharingControlsRecipientListsChangedDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsTeamExternalSharingControlsRecipientListsChangedDetails.Tag,
            addedApprovedEntries: [String]?,
            addedBlockedEntries: [String]?,
            removedApprovedEntries: [String]?,
            removedBlockedEntries: [String]?
        ) {
            self.tag = tag
            self.addedApprovedEntries = addedApprovedEntries
            self.addedBlockedEntries = addedBlockedEntries
            self.removedApprovedEntries = removedApprovedEntries
            self.removedBlockedEntries = removedBlockedEntries
        }
    }
}

extension Dropbox.TeamLogEventDetailsTeamExternalSharingControlsRecipientListsChangedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsTeamExternalSharingControlsRecipientListsChangedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamExternalSharingControlsRecipientListsChangedDetails = "team_external_sharing_controls_recipient_lists_changed_details"
    }
}
