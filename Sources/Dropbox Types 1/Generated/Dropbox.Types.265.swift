import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesSearchMatchTypeV2FileContent: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesSearchMatchTypeV2FileContent.Tag

        public init() {
            self.tag = .fileContent
        }

        private init(tag: Dropbox.FilesSearchMatchTypeV2FileContent.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesSearchMatchTypeV2FileContent.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesSearchMatchTypeV2FileContent {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileContent = "file_content"
    }
}
