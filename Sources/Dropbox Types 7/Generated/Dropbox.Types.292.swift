import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSharingChangeLinkDefaultExpirationPolicyDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSharingChangeLinkDefaultExpirationPolicyDetails.Tag
        public var newValue: Dropbox.TeamLogDefaultLinkExpirationDaysPolicy
        public var previousValue: Dropbox.TeamLogDefaultLinkExpirationDaysPolicy?

        public init(newValue: Dropbox.TeamLogDefaultLinkExpirationDaysPolicy, previousValue: Dropbox.TeamLogDefaultLinkExpirationDaysPolicy? = nil) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .sharingChangeLinkDefaultExpirationPolicyDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsSharingChangeLinkDefaultExpirationPolicyDetails.Tag,
            newValue: Dropbox.TeamLogDefaultLinkExpirationDaysPolicy,
            previousValue: Dropbox.TeamLogDefaultLinkExpirationDaysPolicy?
        ) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsSharingChangeLinkDefaultExpirationPolicyDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSharingChangeLinkDefaultExpirationPolicyDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharingChangeLinkDefaultExpirationPolicyDetails = "sharing_change_link_default_expiration_policy_details"
    }
}
