import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaperUserOnPaperDocFilterShared: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.PaperUserOnPaperDocFilterShared.Tag

        public init() {
            self.tag = .shared
        }

        private init(tag: Dropbox.PaperUserOnPaperDocFilterShared.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.PaperUserOnPaperDocFilterShared.Tag {
    public var description: String { rawValue }
}

extension Dropbox.PaperUserOnPaperDocFilterShared {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case shared
    }
}
