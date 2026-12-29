import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaperListPaperDocsSortByModified: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.PaperListPaperDocsSortByModified.Tag

        public init() {
            self.tag = .modified
        }

        private init(tag: Dropbox.PaperListPaperDocsSortByModified.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.PaperListPaperDocsSortByModified.Tag {
    public var description: String { rawValue }
}

extension Dropbox.PaperListPaperDocsSortByModified {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case modified
    }
}
