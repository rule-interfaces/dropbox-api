import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeEnterpriseManagedAuthPolicyChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeEnterpriseManagedAuthPolicyChanged.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .enterpriseManagedAuthPolicyChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeEnterpriseManagedAuthPolicyChanged.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeEnterpriseManagedAuthPolicyChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeEnterpriseManagedAuthPolicyChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case enterpriseManagedAuthPolicyChanged = "enterprise_managed_auth_policy_changed"
    }
}
