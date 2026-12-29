import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeMediaHubLinkSharingPolicyChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeMediaHubLinkSharingPolicyChanged.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .mediaHubLinkSharingPolicyChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeMediaHubLinkSharingPolicyChanged.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeMediaHubLinkSharingPolicyChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeMediaHubLinkSharingPolicyChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mediaHubLinkSharingPolicyChanged = "media_hub_link_sharing_policy_changed"
    }
}
