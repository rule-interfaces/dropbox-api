import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaperListPaperDocsSortOrderAscending: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.PaperListPaperDocsSortOrderAscending.Tag

        public init() {
            self.tag = .ascending
        }

        private init(tag: Dropbox.PaperListPaperDocsSortOrderAscending.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.PaperListPaperDocsSortOrderAscending.Tag {
    public var description: String { rawValue }
}

extension Dropbox.PaperListPaperDocsSortOrderAscending {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ascending
    }
}
