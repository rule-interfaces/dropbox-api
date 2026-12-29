import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsDefaultTeamFolderSyncPolicyChangedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsDefaultTeamFolderSyncPolicyChangedDetails.Tag
        public var newValue: Dropbox.TeamLogDefaultTeamFolderSyncPolicy
        public var previousValue: Dropbox.TeamLogDefaultTeamFolderSyncPolicy

        public init(newValue: Dropbox.TeamLogDefaultTeamFolderSyncPolicy, previousValue: Dropbox.TeamLogDefaultTeamFolderSyncPolicy) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .defaultTeamFolderSyncPolicyChangedDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsDefaultTeamFolderSyncPolicyChangedDetails.Tag,
            newValue: Dropbox.TeamLogDefaultTeamFolderSyncPolicy,
            previousValue: Dropbox.TeamLogDefaultTeamFolderSyncPolicy
        ) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsDefaultTeamFolderSyncPolicyChangedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsDefaultTeamFolderSyncPolicyChangedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case defaultTeamFolderSyncPolicyChangedDetails = "default_team_folder_sync_policy_changed_details"
    }
}
