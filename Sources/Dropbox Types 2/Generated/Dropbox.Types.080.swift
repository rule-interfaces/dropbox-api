import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgDeviceLinkSuccess: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgDeviceLinkSuccess.Tag

        public init() {
            self.tag = .deviceLinkSuccess
        }

        private init(tag: Dropbox.TeamLogEventTypeArgDeviceLinkSuccess.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgDeviceLinkSuccess.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgDeviceLinkSuccess {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deviceLinkSuccess = "device_link_success"
    }
}
