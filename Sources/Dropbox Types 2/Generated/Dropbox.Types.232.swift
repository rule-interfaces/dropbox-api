import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgDeviceApprovalsRemoveException: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgDeviceApprovalsRemoveException.Tag

        public init() {
            self.tag = .deviceApprovalsRemoveException
        }

        private init(tag: Dropbox.TeamLogEventTypeArgDeviceApprovalsRemoveException.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgDeviceApprovalsRemoveException.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgDeviceApprovalsRemoveException {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deviceApprovalsRemoveException = "device_approvals_remove_exception"
    }
}
