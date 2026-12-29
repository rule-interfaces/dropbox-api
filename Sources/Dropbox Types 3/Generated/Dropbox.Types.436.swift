import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeDeviceDeleteOnUnlinkSuccess: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeDeviceDeleteOnUnlinkSuccess.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .deviceDeleteOnUnlinkSuccess
        }

        private init(tag: Dropbox.TeamLogEventTypeDeviceDeleteOnUnlinkSuccess.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeDeviceDeleteOnUnlinkSuccess.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeDeviceDeleteOnUnlinkSuccess {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deviceDeleteOnUnlinkSuccess = "device_delete_on_unlink_success"
    }
}
