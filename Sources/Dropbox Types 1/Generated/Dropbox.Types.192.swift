import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaperListPaperDocsFilterByDocsAccessed: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.PaperListPaperDocsFilterByDocsAccessed.Tag

        public init() {
            self.tag = .docsAccessed
        }

        private init(tag: Dropbox.PaperListPaperDocsFilterByDocsAccessed.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.PaperListPaperDocsFilterByDocsAccessed.Tag {
    public var description: String { rawValue }
}

extension Dropbox.PaperListPaperDocsFilterByDocsAccessed {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case docsAccessed = "docs_accessed"
    }
}
