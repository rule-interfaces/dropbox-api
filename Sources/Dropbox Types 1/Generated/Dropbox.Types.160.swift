import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesHighlightSpan: Hashable, Sendable, JSON.Coded {
        public var highlightStr: String
        public var isHighlighted: Bool

        public init(highlightStr: String, isHighlighted: Bool) {
            self.highlightStr = highlightStr
            self.isHighlighted = isHighlighted
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesFileCategoryImage: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesFileCategoryImage.Tag

        public init() {
            self.tag = .image
        }

        private init(tag: Dropbox.FilesFileCategoryImage.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesFileCategoryImage.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesFileCategoryImage {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case image
    }
}
