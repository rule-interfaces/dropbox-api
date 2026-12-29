import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSharedContentChangeLinkAudience: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSharedContentChangeLinkAudience.Tag

        public init() {
            self.tag = .sharedContentChangeLinkAudience
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSharedContentChangeLinkAudience.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSharedContentChangeLinkAudience.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSharedContentChangeLinkAudience {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedContentChangeLinkAudience = "shared_content_change_link_audience"
    }
}
