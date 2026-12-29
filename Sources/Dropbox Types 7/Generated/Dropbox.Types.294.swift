import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSharingChangeLinkPolicyDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSharingChangeLinkPolicyDetails.Tag
        public var newValue: Dropbox.TeamLogSharingLinkPolicy
        public var previousValue: Dropbox.TeamLogSharingLinkPolicy?

        public init(newValue: Dropbox.TeamLogSharingLinkPolicy, previousValue: Dropbox.TeamLogSharingLinkPolicy? = nil) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .sharingChangeLinkPolicyDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSharingChangeLinkPolicyDetails.Tag, newValue: Dropbox.TeamLogSharingLinkPolicy, previousValue: Dropbox.TeamLogSharingLinkPolicy?) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsSharingChangeLinkPolicyDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSharingChangeLinkPolicyDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharingChangeLinkPolicyDetails = "sharing_change_link_policy_details"
    }
}
