import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeDeviceSyncBackupStatusChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeDeviceSyncBackupStatusChanged.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .deviceSyncBackupStatusChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeDeviceSyncBackupStatusChanged.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeDeviceSyncBackupStatusChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeDeviceSyncBackupStatusChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deviceSyncBackupStatusChanged = "device_sync_backup_status_changed"
    }
}
