import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgMediaHubSharedLinkCreated: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgMediaHubSharedLinkCreated.Tag

        public init() {
            self.tag = .mediaHubSharedLinkCreated
        }

        private init(tag: Dropbox.TeamLogEventTypeArgMediaHubSharedLinkCreated.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgMediaHubSharedLinkCreated.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgMediaHubSharedLinkCreated {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mediaHubSharedLinkCreated = "media_hub_shared_link_created"
    }
}
