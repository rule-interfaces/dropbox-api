import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgDeviceSyncBackupStatusChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgDeviceSyncBackupStatusChanged.Tag

        public init() {
            self.tag = .deviceSyncBackupStatusChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeArgDeviceSyncBackupStatusChanged.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgDeviceSyncBackupStatusChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgDeviceSyncBackupStatusChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deviceSyncBackupStatusChanged = "device_sync_backup_status_changed"
    }
}
