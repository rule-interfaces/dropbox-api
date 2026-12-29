import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgMediaHubLinkSharingPolicyChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgMediaHubLinkSharingPolicyChanged.Tag

        public init() {
            self.tag = .mediaHubLinkSharingPolicyChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeArgMediaHubLinkSharingPolicyChanged.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgMediaHubLinkSharingPolicyChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgMediaHubLinkSharingPolicyChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mediaHubLinkSharingPolicyChanged = "media_hub_link_sharing_policy_changed"
    }
}
