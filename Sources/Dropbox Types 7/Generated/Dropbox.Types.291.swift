import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSharingChangeLinkAllowChangeExpirationPolicyDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSharingChangeLinkAllowChangeExpirationPolicyDetails.Tag
        public var newValue: Dropbox.TeamLogEnforceLinkPasswordPolicy
        public var previousValue: Dropbox.TeamLogEnforceLinkPasswordPolicy?

        public init(newValue: Dropbox.TeamLogEnforceLinkPasswordPolicy, previousValue: Dropbox.TeamLogEnforceLinkPasswordPolicy? = nil) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .sharingChangeLinkAllowChangeExpirationPolicyDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsSharingChangeLinkAllowChangeExpirationPolicyDetails.Tag,
            newValue: Dropbox.TeamLogEnforceLinkPasswordPolicy,
            previousValue: Dropbox.TeamLogEnforceLinkPasswordPolicy?
        ) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsSharingChangeLinkAllowChangeExpirationPolicyDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSharingChangeLinkAllowChangeExpirationPolicyDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharingChangeLinkAllowChangeExpirationPolicyDetails = "sharing_change_link_allow_change_expiration_policy_details"
    }
}
