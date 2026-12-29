import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesSearchMatchTypeV2ImageContent: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesSearchMatchTypeV2ImageContent.Tag

        public init() {
            self.tag = .imageContent
        }

        private init(tag: Dropbox.FilesSearchMatchTypeV2ImageContent.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesSearchMatchTypeV2ImageContent.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesSearchMatchTypeV2ImageContent {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case imageContent = "image_content"
    }
}
