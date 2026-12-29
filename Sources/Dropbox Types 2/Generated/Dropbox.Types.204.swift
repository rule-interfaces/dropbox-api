import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgMediaHubSharedLinkAudienceChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgMediaHubSharedLinkAudienceChanged.Tag

        public init() {
            self.tag = .mediaHubSharedLinkAudienceChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeArgMediaHubSharedLinkAudienceChanged.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgMediaHubSharedLinkAudienceChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgMediaHubSharedLinkAudienceChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mediaHubSharedLinkAudienceChanged = "media_hub_shared_link_audience_changed"
    }
}
