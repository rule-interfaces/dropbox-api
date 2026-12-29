import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsEnterpriseManagedAuthPolicyChangedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsEnterpriseManagedAuthPolicyChangedDetails.Tag
        public var newValue: Dropbox.TeamLogEnterpriseManagedAuthPolicy
        public var previousValue: Dropbox.TeamLogEnterpriseManagedAuthPolicy?

        public init(newValue: Dropbox.TeamLogEnterpriseManagedAuthPolicy, previousValue: Dropbox.TeamLogEnterpriseManagedAuthPolicy? = nil) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .enterpriseManagedAuthPolicyChangedDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsEnterpriseManagedAuthPolicyChangedDetails.Tag,
            newValue: Dropbox.TeamLogEnterpriseManagedAuthPolicy,
            previousValue: Dropbox.TeamLogEnterpriseManagedAuthPolicy?
        ) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsEnterpriseManagedAuthPolicyChangedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsEnterpriseManagedAuthPolicyChangedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case enterpriseManagedAuthPolicyChangedDetails = "enterprise_managed_auth_policy_changed_details"
    }
}
