import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgExternalDriveBackupPolicyChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgExternalDriveBackupPolicyChanged.Tag

        public init() {
            self.tag = .externalDriveBackupPolicyChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeArgExternalDriveBackupPolicyChanged.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgExternalDriveBackupPolicyChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgExternalDriveBackupPolicyChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case externalDriveBackupPolicyChanged = "external_drive_backup_policy_changed"
    }
}
