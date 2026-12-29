import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaperAddPaperDocUserResultSuccess: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.PaperAddPaperDocUserResultSuccess.Tag

        public init() {
            self.tag = .success
        }

        private init(tag: Dropbox.PaperAddPaperDocUserResultSuccess.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.PaperAddPaperDocUserResultSuccess.Tag {
    public var description: String { rawValue }
}

extension Dropbox.PaperAddPaperDocUserResultSuccess {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case success
    }
}
