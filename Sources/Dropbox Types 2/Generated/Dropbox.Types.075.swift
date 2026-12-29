import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgDeviceChangeIpMobile: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgDeviceChangeIpMobile.Tag

        public init() {
            self.tag = .deviceChangeIpMobile
        }

        private init(tag: Dropbox.TeamLogEventTypeArgDeviceChangeIpMobile.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgDeviceChangeIpMobile.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgDeviceChangeIpMobile {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deviceChangeIpMobile = "device_change_ip_mobile"
    }
}
