import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsDeviceChangeIpMobileDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsDeviceChangeIpMobileDetails.Tag
        public var deviceSessionInfo: Dropbox.TeamLogDeviceSessionLogInfo?

        public init(deviceSessionInfo: Dropbox.TeamLogDeviceSessionLogInfo? = nil) {
            self.deviceSessionInfo = deviceSessionInfo
            self.tag = .deviceChangeIpMobileDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsDeviceChangeIpMobileDetails.Tag, deviceSessionInfo: Dropbox.TeamLogDeviceSessionLogInfo?) {
            self.tag = tag
            self.deviceSessionInfo = deviceSessionInfo
        }
    }
}

extension Dropbox.TeamLogEventDetailsDeviceChangeIpMobileDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsDeviceChangeIpMobileDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deviceChangeIpMobileDetails = "device_change_ip_mobile_details"
    }
}
