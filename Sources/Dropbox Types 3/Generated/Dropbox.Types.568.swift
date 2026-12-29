import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeDeviceApprovalsChangeUnlinkAction: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeDeviceApprovalsChangeUnlinkAction.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .deviceApprovalsChangeUnlinkAction
        }

        private init(tag: Dropbox.TeamLogEventTypeDeviceApprovalsChangeUnlinkAction.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeDeviceApprovalsChangeUnlinkAction.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeDeviceApprovalsChangeUnlinkAction {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deviceApprovalsChangeUnlinkAction = "device_approvals_change_unlink_action"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeDeviceApprovalsRemoveException: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeDeviceApprovalsRemoveException.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .deviceApprovalsRemoveException
        }

        private init(tag: Dropbox.TeamLogEventTypeDeviceApprovalsRemoveException.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeDeviceApprovalsRemoveException.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeDeviceApprovalsRemoveException {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deviceApprovalsRemoveException = "device_approvals_remove_exception"
    }
}
