import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeDeviceApprovalsChangeMobilePolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeDeviceApprovalsChangeMobilePolicy.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .deviceApprovalsChangeMobilePolicy
        }

        private init(tag: Dropbox.TeamLogEventTypeDeviceApprovalsChangeMobilePolicy.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeDeviceApprovalsChangeMobilePolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeDeviceApprovalsChangeMobilePolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deviceApprovalsChangeMobilePolicy = "device_approvals_change_mobile_policy"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeDeviceApprovalsChangeOverageAction: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeDeviceApprovalsChangeOverageAction.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .deviceApprovalsChangeOverageAction
        }

        private init(tag: Dropbox.TeamLogEventTypeDeviceApprovalsChangeOverageAction.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeDeviceApprovalsChangeOverageAction.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeDeviceApprovalsChangeOverageAction {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deviceApprovalsChangeOverageAction = "device_approvals_change_overage_action"
    }
}
