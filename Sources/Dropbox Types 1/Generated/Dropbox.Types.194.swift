import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaperListPaperDocsSortByAccessed: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.PaperListPaperDocsSortByAccessed.Tag

        public init() {
            self.tag = .accessed
        }

        private init(tag: Dropbox.PaperListPaperDocsSortByAccessed.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.PaperListPaperDocsSortByAccessed.Tag {
    public var description: String { rawValue }
}

extension Dropbox.PaperListPaperDocsSortByAccessed {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case accessed
    }
}
