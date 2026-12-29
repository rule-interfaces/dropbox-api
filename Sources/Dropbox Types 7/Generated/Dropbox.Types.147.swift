import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsDeviceLinkFailDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsDeviceLinkFailDetails.Tag
        public var deviceType: Dropbox.TeamLogDeviceType
        public var ipAddress: String?

        public init(deviceType: Dropbox.TeamLogDeviceType, ipAddress: String? = nil) {
            self.deviceType = deviceType
            self.ipAddress = ipAddress
            self.tag = .deviceLinkFailDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsDeviceLinkFailDetails.Tag, deviceType: Dropbox.TeamLogDeviceType, ipAddress: String?) {
            self.tag = tag
            self.deviceType = deviceType
            self.ipAddress = ipAddress
        }
    }
}

extension Dropbox.TeamLogEventDetailsDeviceLinkFailDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsDeviceLinkFailDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deviceLinkFailDetails = "device_link_fail_details"
    }
}
