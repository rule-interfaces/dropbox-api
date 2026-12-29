import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeDeviceChangeIpDesktop: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeDeviceChangeIpDesktop.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .deviceChangeIpDesktop
        }

        private init(tag: Dropbox.TeamLogEventTypeDeviceChangeIpDesktop.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeDeviceChangeIpDesktop.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeDeviceChangeIpDesktop {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deviceChangeIpDesktop = "device_change_ip_desktop"
    }
}
