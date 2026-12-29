import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsDeviceChangeIpDesktopDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsDeviceChangeIpDesktopDetails.Tag
        public var deviceSessionInfo: Dropbox.TeamLogDeviceSessionLogInfo

        public init(deviceSessionInfo: Dropbox.TeamLogDeviceSessionLogInfo) {
            self.deviceSessionInfo = deviceSessionInfo
            self.tag = .deviceChangeIpDesktopDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsDeviceChangeIpDesktopDetails.Tag, deviceSessionInfo: Dropbox.TeamLogDeviceSessionLogInfo) {
            self.tag = tag
            self.deviceSessionInfo = deviceSessionInfo
        }
    }
}

extension Dropbox.TeamLogEventDetailsDeviceChangeIpDesktopDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsDeviceChangeIpDesktopDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deviceChangeIpDesktopDetails = "device_change_ip_desktop_details"
    }
}
