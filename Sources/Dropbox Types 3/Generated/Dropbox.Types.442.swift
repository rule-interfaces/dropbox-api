import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeDeviceUnlink: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeDeviceUnlink.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .deviceUnlink
        }

        private init(tag: Dropbox.TeamLogEventTypeDeviceUnlink.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeDeviceUnlink.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeDeviceUnlink {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deviceUnlink = "device_unlink"
    }
}
