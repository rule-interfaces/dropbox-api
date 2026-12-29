import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgExternalDriveBackupStatusChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgExternalDriveBackupStatusChanged.Tag

        public init() {
            self.tag = .externalDriveBackupStatusChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeArgExternalDriveBackupStatusChanged.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgExternalDriveBackupStatusChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgExternalDriveBackupStatusChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case externalDriveBackupStatusChanged = "external_drive_backup_status_changed"
    }
}
