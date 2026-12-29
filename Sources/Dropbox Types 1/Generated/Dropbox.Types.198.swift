import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaperListPaperDocsSortOrderDescending: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.PaperListPaperDocsSortOrderDescending.Tag

        public init() {
            self.tag = .descending
        }

        private init(tag: Dropbox.PaperListPaperDocsSortOrderDescending.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.PaperListPaperDocsSortOrderDescending.Tag {
    public var description: String { rawValue }
}

extension Dropbox.PaperListPaperDocsSortOrderDescending {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case descending
    }
}
