import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_6
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsMediaHubLinkSharingPolicyChangedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsMediaHubLinkSharingPolicyChangedDetails.Tag
        public var newValue: Dropbox.TeamLogMediaHubLinkSharingPolicy
        public var previousValue: Dropbox.TeamLogMediaHubLinkSharingPolicy

        public init(newValue: Dropbox.TeamLogMediaHubLinkSharingPolicy, previousValue: Dropbox.TeamLogMediaHubLinkSharingPolicy) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .mediaHubLinkSharingPolicyChangedDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsMediaHubLinkSharingPolicyChangedDetails.Tag,
            newValue: Dropbox.TeamLogMediaHubLinkSharingPolicy,
            previousValue: Dropbox.TeamLogMediaHubLinkSharingPolicy
        ) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsMediaHubLinkSharingPolicyChangedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsMediaHubLinkSharingPolicyChangedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mediaHubLinkSharingPolicyChangedDetails = "media_hub_link_sharing_policy_changed_details"
    }
}
