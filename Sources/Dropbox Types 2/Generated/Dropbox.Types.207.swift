import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgMediaHubSharedLinkRevoked: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgMediaHubSharedLinkRevoked.Tag

        public init() {
            self.tag = .mediaHubSharedLinkRevoked
        }

        private init(tag: Dropbox.TeamLogEventTypeArgMediaHubSharedLinkRevoked.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgMediaHubSharedLinkRevoked.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgMediaHubSharedLinkRevoked {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mediaHubSharedLinkRevoked = "media_hub_shared_link_revoked"
    }
}
