import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommonRootInfoUnlisted: Hashable, Sendable, JSON.Coded {
        public var homeNamespaceId: String
        public var rootNamespaceId: String
        @Named(".tag")
        public var tag: String

        public init(homeNamespaceId: String, rootNamespaceId: String, tag: String) {
            self.homeNamespaceId = homeNamespaceId
            self.rootNamespaceId = rootNamespaceId
            self.tag = tag
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileTaggingTagUserGeneratedTag: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FileTaggingTagUserGeneratedTag.Tag
        public var tagText: String

        public init(tagText: String) {
            self.tagText = tagText
            self.tag = .userGeneratedTag
        }

        private init(tag: Dropbox.FileTaggingTagUserGeneratedTag.Tag, tagText: String) {
            self.tag = tag
            self.tagText = tagText
        }
    }
}

extension Dropbox.FileTaggingTagUserGeneratedTag.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FileTaggingTagUserGeneratedTag {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case userGeneratedTag = "user_generated_tag"
    }
}
