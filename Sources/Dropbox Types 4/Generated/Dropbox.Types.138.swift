import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSharedContentChangeLinkAudience: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSharedContentChangeLinkAudience.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .sharedContentChangeLinkAudience
        }

        private init(tag: Dropbox.TeamLogEventTypeSharedContentChangeLinkAudience.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSharedContentChangeLinkAudience.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSharedContentChangeLinkAudience {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sharedContentChangeLinkAudience = "shared_content_change_link_audience"
    }
}
