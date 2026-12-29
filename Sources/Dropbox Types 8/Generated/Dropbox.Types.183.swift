import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import Dropbox_Types_7
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsDeviceSyncBackupStatusChangedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsDeviceSyncBackupStatusChangedDetails.Tag
        public var desktopDeviceSessionInfo: Dropbox.TeamLogDesktopDeviceSessionLogInfo
        public var newValue: Dropbox.TeamLogBackupStatus
        public var previousValue: Dropbox.TeamLogBackupStatus

        public init(desktopDeviceSessionInfo: Dropbox.TeamLogDesktopDeviceSessionLogInfo, newValue: Dropbox.TeamLogBackupStatus, previousValue: Dropbox.TeamLogBackupStatus) {
            self.desktopDeviceSessionInfo = desktopDeviceSessionInfo
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .deviceSyncBackupStatusChangedDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsDeviceSyncBackupStatusChangedDetails.Tag,
            desktopDeviceSessionInfo: Dropbox.TeamLogDesktopDeviceSessionLogInfo,
            newValue: Dropbox.TeamLogBackupStatus,
            previousValue: Dropbox.TeamLogBackupStatus
        ) {
            self.tag = tag
            self.desktopDeviceSessionInfo = desktopDeviceSessionInfo
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsDeviceSyncBackupStatusChangedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsDeviceSyncBackupStatusChangedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deviceSyncBackupStatusChangedDetails = "device_sync_backup_status_changed_details"
    }
}
