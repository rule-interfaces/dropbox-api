import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesSearchOrderByRelevance: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesSearchOrderByRelevance.Tag

        public init() {
            self.tag = .relevance
        }

        private init(tag: Dropbox.FilesSearchOrderByRelevance.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesSearchOrderByRelevance.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesSearchOrderByRelevance {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case relevance
    }
}
