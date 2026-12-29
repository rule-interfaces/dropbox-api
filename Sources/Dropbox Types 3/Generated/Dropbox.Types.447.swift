import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeExternalDriveBackupStatusChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeExternalDriveBackupStatusChanged.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .externalDriveBackupStatusChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeExternalDriveBackupStatusChanged.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeExternalDriveBackupStatusChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeExternalDriveBackupStatusChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case externalDriveBackupStatusChanged = "external_drive_backup_status_changed"
    }
}
