import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgUserTagsAdded: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgUserTagsAdded.Tag

        public init() {
            self.tag = .userTagsAdded
        }

        private init(tag: Dropbox.TeamLogEventTypeArgUserTagsAdded.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgUserTagsAdded.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgUserTagsAdded {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case userTagsAdded = "user_tags_added"
    }
}
