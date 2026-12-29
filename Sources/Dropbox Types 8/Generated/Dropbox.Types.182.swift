import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsDeviceLinkSuccessDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsDeviceLinkSuccessDetails.Tag
        public var deviceSessionInfo: Dropbox.TeamLogDeviceSessionLogInfo?

        public init(deviceSessionInfo: Dropbox.TeamLogDeviceSessionLogInfo? = nil) {
            self.deviceSessionInfo = deviceSessionInfo
            self.tag = .deviceLinkSuccessDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsDeviceLinkSuccessDetails.Tag, deviceSessionInfo: Dropbox.TeamLogDeviceSessionLogInfo?) {
            self.tag = tag
            self.deviceSessionInfo = deviceSessionInfo
        }
    }
}

extension Dropbox.TeamLogEventDetailsDeviceLinkSuccessDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsDeviceLinkSuccessDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deviceLinkSuccessDetails = "device_link_success_details"
    }
}
