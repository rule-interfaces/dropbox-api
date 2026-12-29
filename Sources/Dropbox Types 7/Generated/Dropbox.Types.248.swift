import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_6
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsExternalDriveBackupPolicyChangedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsExternalDriveBackupPolicyChangedDetails.Tag
        public var newValue: Dropbox.TeamLogExternalDriveBackupPolicy
        public var previousValue: Dropbox.TeamLogExternalDriveBackupPolicy

        public init(newValue: Dropbox.TeamLogExternalDriveBackupPolicy, previousValue: Dropbox.TeamLogExternalDriveBackupPolicy) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .externalDriveBackupPolicyChangedDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsExternalDriveBackupPolicyChangedDetails.Tag,
            newValue: Dropbox.TeamLogExternalDriveBackupPolicy,
            previousValue: Dropbox.TeamLogExternalDriveBackupPolicy
        ) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsExternalDriveBackupPolicyChangedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsExternalDriveBackupPolicyChangedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case externalDriveBackupPolicyChangedDetails = "external_drive_backup_policy_changed_details"
    }
}
