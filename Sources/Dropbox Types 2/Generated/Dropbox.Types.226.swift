import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgDefaultTeamFolderSyncPolicyChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgDefaultTeamFolderSyncPolicyChanged.Tag

        public init() {
            self.tag = .defaultTeamFolderSyncPolicyChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeArgDefaultTeamFolderSyncPolicyChanged.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgDefaultTeamFolderSyncPolicyChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgDefaultTeamFolderSyncPolicyChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case defaultTeamFolderSyncPolicyChanged = "default_team_folder_sync_policy_changed"
    }
}
