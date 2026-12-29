import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgDeviceApprovalsChangeUnlinkAction: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgDeviceApprovalsChangeUnlinkAction.Tag

        public init() {
            self.tag = .deviceApprovalsChangeUnlinkAction
        }

        private init(tag: Dropbox.TeamLogEventTypeArgDeviceApprovalsChangeUnlinkAction.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgDeviceApprovalsChangeUnlinkAction.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgDeviceApprovalsChangeUnlinkAction {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deviceApprovalsChangeUnlinkAction = "device_approvals_change_unlink_action"
    }
}
