import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaperAddPaperDocUserResultUnknownError: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.PaperAddPaperDocUserResultUnknownError.Tag

        public init() {
            self.tag = .unknownError
        }

        private init(tag: Dropbox.PaperAddPaperDocUserResultUnknownError.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.PaperAddPaperDocUserResultUnknownError.Tag {
    public var description: String { rawValue }
}

extension Dropbox.PaperAddPaperDocUserResultUnknownError {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case unknownError = "unknown_error"
    }
}
