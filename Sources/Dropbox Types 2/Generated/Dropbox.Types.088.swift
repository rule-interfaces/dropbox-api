import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgExternalDriveBackupEligibilityStatusChecked: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgExternalDriveBackupEligibilityStatusChecked.Tag

        public init() {
            self.tag = .externalDriveBackupEligibilityStatusChecked
        }

        private init(tag: Dropbox.TeamLogEventTypeArgExternalDriveBackupEligibilityStatusChecked.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgExternalDriveBackupEligibilityStatusChecked.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgExternalDriveBackupEligibilityStatusChecked {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case externalDriveBackupEligibilityStatusChecked = "external_drive_backup_eligibility_status_checked"
    }
}
