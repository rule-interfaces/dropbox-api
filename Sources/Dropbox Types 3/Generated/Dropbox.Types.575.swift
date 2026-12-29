import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeExternalDriveBackupPolicyChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeExternalDriveBackupPolicyChanged.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .externalDriveBackupPolicyChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeExternalDriveBackupPolicyChanged.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeExternalDriveBackupPolicyChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeExternalDriveBackupPolicyChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case externalDriveBackupPolicyChanged = "external_drive_backup_policy_changed"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeFileCommentsChangePolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeFileCommentsChangePolicy.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .fileCommentsChangePolicy
        }

        private init(tag: Dropbox.TeamLogEventTypeFileCommentsChangePolicy.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeFileCommentsChangePolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeFileCommentsChangePolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileCommentsChangePolicy = "file_comments_change_policy"
    }
}
