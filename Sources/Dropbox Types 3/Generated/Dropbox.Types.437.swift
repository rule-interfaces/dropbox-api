import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeDeviceLinkFail: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeDeviceLinkFail.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .deviceLinkFail
        }

        private init(tag: Dropbox.TeamLogEventTypeDeviceLinkFail.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeDeviceLinkFail.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeDeviceLinkFail {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deviceLinkFail = "device_link_fail"
    }
}
