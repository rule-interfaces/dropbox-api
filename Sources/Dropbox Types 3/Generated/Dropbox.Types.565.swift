import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeDefaultTeamFolderSyncPolicyChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeDefaultTeamFolderSyncPolicyChanged.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .defaultTeamFolderSyncPolicyChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeDefaultTeamFolderSyncPolicyChanged.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeDefaultTeamFolderSyncPolicyChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeDefaultTeamFolderSyncPolicyChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case defaultTeamFolderSyncPolicyChanged = "default_team_folder_sync_policy_changed"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeDeviceApprovalsAddException: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeDeviceApprovalsAddException.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .deviceApprovalsAddException
        }

        private init(tag: Dropbox.TeamLogEventTypeDeviceApprovalsAddException.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeDeviceApprovalsAddException.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeDeviceApprovalsAddException {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deviceApprovalsAddException = "device_approvals_add_exception"
    }
}
