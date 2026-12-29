import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeExternalDriveBackupEligibilityStatusChecked: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeExternalDriveBackupEligibilityStatusChecked.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .externalDriveBackupEligibilityStatusChecked
        }

        private init(tag: Dropbox.TeamLogEventTypeExternalDriveBackupEligibilityStatusChecked.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeExternalDriveBackupEligibilityStatusChecked.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeExternalDriveBackupEligibilityStatusChecked {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case externalDriveBackupEligibilityStatusChecked = "external_drive_backup_eligibility_status_checked"
    }
}
