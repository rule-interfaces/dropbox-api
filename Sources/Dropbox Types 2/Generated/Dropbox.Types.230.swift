import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgDeviceApprovalsChangeOverageAction: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgDeviceApprovalsChangeOverageAction.Tag

        public init() {
            self.tag = .deviceApprovalsChangeOverageAction
        }

        private init(tag: Dropbox.TeamLogEventTypeArgDeviceApprovalsChangeOverageAction.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgDeviceApprovalsChangeOverageAction.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgDeviceApprovalsChangeOverageAction {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deviceApprovalsChangeOverageAction = "device_approvals_change_overage_action"
    }
}
