import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgDeviceDeleteOnUnlinkSuccess: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgDeviceDeleteOnUnlinkSuccess.Tag

        public init() {
            self.tag = .deviceDeleteOnUnlinkSuccess
        }

        private init(tag: Dropbox.TeamLogEventTypeArgDeviceDeleteOnUnlinkSuccess.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgDeviceDeleteOnUnlinkSuccess.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgDeviceDeleteOnUnlinkSuccess {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deviceDeleteOnUnlinkSuccess = "device_delete_on_unlink_success"
    }
}
