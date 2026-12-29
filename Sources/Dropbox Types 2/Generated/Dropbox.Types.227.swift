import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgDeviceApprovalsAddException: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgDeviceApprovalsAddException.Tag

        public init() {
            self.tag = .deviceApprovalsAddException
        }

        private init(tag: Dropbox.TeamLogEventTypeArgDeviceApprovalsAddException.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgDeviceApprovalsAddException.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgDeviceApprovalsAddException {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deviceApprovalsAddException = "device_approvals_add_exception"
    }
}
