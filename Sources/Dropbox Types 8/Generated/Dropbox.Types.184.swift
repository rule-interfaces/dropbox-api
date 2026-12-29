import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_6
public import Dropbox_Types_7
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsExternalDriveBackupEligibilityStatusCheckedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsExternalDriveBackupEligibilityStatusCheckedDetails.Tag
        public var desktopDeviceSessionInfo: Dropbox.TeamLogDesktopDeviceSessionLogInfo
        public var numberOfExternalDriveBackup: UInt64
        public var status: Dropbox.TeamLogExternalDriveBackupEligibilityStatus

        public init(desktopDeviceSessionInfo: Dropbox.TeamLogDesktopDeviceSessionLogInfo, numberOfExternalDriveBackup: UInt64, status: Dropbox.TeamLogExternalDriveBackupEligibilityStatus) {
            self.desktopDeviceSessionInfo = desktopDeviceSessionInfo
            self.numberOfExternalDriveBackup = numberOfExternalDriveBackup
            self.status = status
            self.tag = .externalDriveBackupEligibilityStatusCheckedDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsExternalDriveBackupEligibilityStatusCheckedDetails.Tag,
            desktopDeviceSessionInfo: Dropbox.TeamLogDesktopDeviceSessionLogInfo,
            numberOfExternalDriveBackup: UInt64,
            status: Dropbox.TeamLogExternalDriveBackupEligibilityStatus
        ) {
            self.tag = tag
            self.desktopDeviceSessionInfo = desktopDeviceSessionInfo
            self.numberOfExternalDriveBackup = numberOfExternalDriveBackup
            self.status = status
        }
    }
}

extension Dropbox.TeamLogEventDetailsExternalDriveBackupEligibilityStatusCheckedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsExternalDriveBackupEligibilityStatusCheckedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case externalDriveBackupEligibilityStatusCheckedDetails = "external_drive_backup_eligibility_status_checked_details"
    }
}
