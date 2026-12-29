import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsDeviceChangeIpWebDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsDeviceChangeIpWebDetails.Tag
        public var userAgent: String

        public init(userAgent: String) {
            self.userAgent = userAgent
            self.tag = .deviceChangeIpWebDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsDeviceChangeIpWebDetails.Tag, userAgent: String) {
            self.tag = tag
            self.userAgent = userAgent
        }
    }
}

extension Dropbox.TeamLogEventDetailsDeviceChangeIpWebDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsDeviceChangeIpWebDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deviceChangeIpWebDetails = "device_change_ip_web_details"
    }
}
