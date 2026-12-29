import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgDeviceApprovalsChangeMobilePolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgDeviceApprovalsChangeMobilePolicy.Tag

        public init() {
            self.tag = .deviceApprovalsChangeMobilePolicy
        }

        private init(tag: Dropbox.TeamLogEventTypeArgDeviceApprovalsChangeMobilePolicy.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgDeviceApprovalsChangeMobilePolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgDeviceApprovalsChangeMobilePolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deviceApprovalsChangeMobilePolicy = "device_approvals_change_mobile_policy"
    }
}
