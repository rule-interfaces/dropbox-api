import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaperListPaperDocsFilterByDocsCreated: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.PaperListPaperDocsFilterByDocsCreated.Tag

        public init() {
            self.tag = .docsCreated
        }

        private init(tag: Dropbox.PaperListPaperDocsFilterByDocsCreated.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.PaperListPaperDocsFilterByDocsCreated.Tag {
    public var description: String { rawValue }
}

extension Dropbox.PaperListPaperDocsFilterByDocsCreated {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case docsCreated = "docs_created"
    }
}
