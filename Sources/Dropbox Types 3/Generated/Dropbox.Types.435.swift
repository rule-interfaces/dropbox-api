import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeDeviceDeleteOnUnlinkFail: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeDeviceDeleteOnUnlinkFail.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .deviceDeleteOnUnlinkFail
        }

        private init(tag: Dropbox.TeamLogEventTypeDeviceDeleteOnUnlinkFail.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeDeviceDeleteOnUnlinkFail.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeDeviceDeleteOnUnlinkFail {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deviceDeleteOnUnlinkFail = "device_delete_on_unlink_fail"
    }
}
