import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_6
public import Dropbox_Types_7
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsExternalDriveBackupStatusChangedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsExternalDriveBackupStatusChangedDetails.Tag
        public var desktopDeviceSessionInfo: Dropbox.TeamLogDesktopDeviceSessionLogInfo
        public var newValue: Dropbox.TeamLogExternalDriveBackupStatus
        public var previousValue: Dropbox.TeamLogExternalDriveBackupStatus

        public init(desktopDeviceSessionInfo: Dropbox.TeamLogDesktopDeviceSessionLogInfo, newValue: Dropbox.TeamLogExternalDriveBackupStatus, previousValue: Dropbox.TeamLogExternalDriveBackupStatus) {
            self.desktopDeviceSessionInfo = desktopDeviceSessionInfo
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .externalDriveBackupStatusChangedDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsExternalDriveBackupStatusChangedDetails.Tag,
            desktopDeviceSessionInfo: Dropbox.TeamLogDesktopDeviceSessionLogInfo,
            newValue: Dropbox.TeamLogExternalDriveBackupStatus,
            previousValue: Dropbox.TeamLogExternalDriveBackupStatus
        ) {
            self.tag = tag
            self.desktopDeviceSessionInfo = desktopDeviceSessionInfo
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsExternalDriveBackupStatusChangedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsExternalDriveBackupStatusChangedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case externalDriveBackupStatusChangedDetails = "external_drive_backup_status_changed_details"
    }
}
