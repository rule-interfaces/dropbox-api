import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaperUserOnPaperDocFilterVisited: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.PaperUserOnPaperDocFilterVisited.Tag

        public init() {
            self.tag = .visited
        }

        private init(tag: Dropbox.PaperUserOnPaperDocFilterVisited.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.PaperUserOnPaperDocFilterVisited.Tag {
    public var description: String { rawValue }
}

extension Dropbox.PaperUserOnPaperDocFilterVisited {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case visited
    }
}
