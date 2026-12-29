import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgEnterpriseManagedAuthPolicyChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgEnterpriseManagedAuthPolicyChanged.Tag

        public init() {
            self.tag = .enterpriseManagedAuthPolicyChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeArgEnterpriseManagedAuthPolicyChanged.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgEnterpriseManagedAuthPolicyChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgEnterpriseManagedAuthPolicyChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case enterpriseManagedAuthPolicyChanged = "enterprise_managed_auth_policy_changed"
    }
}
