import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSharingChangeLinkEnforcePasswordPolicyDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSharingChangeLinkEnforcePasswordPolicyDetails.Tag
        public var newValue: Dropbox.TeamLogChangeLinkExpirationPolicy
        public var previousValue: Dropbox.TeamLogChangeLinkExpirationPolicy?

        public init(newValue: Dropbox.TeamLogChangeLinkExpirationPolicy, previousValue: Dropbox.TeamLogChangeLinkExpirationPolicy? = nil) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .sharingChangeLinkEnforcePasswordPolicyDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsSharingChangeLinkEnforcePasswordPolicyDetails.Tag,
            newValue: Dropbox.TeamLogChangeLinkExpirationPolicy,
            previousValue: Dropbox.TeamLogChangeLinkExpirationPolicy?
        ) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsSharingChangeLinkEnforcePasswordPolicyDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSharingChangeLinkEnforcePasswordPolicyDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharingChangeLinkEnforcePasswordPolicyDetails = "sharing_change_link_enforce_password_policy_details"
    }
}
