import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake)
    public struct TeamAddSecondaryEmailResultUnknownError: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamAddSecondaryEmailResultUnknownError.Tag
        public var unknownError: String?

        public init(unknownError: String? = nil) {
            self.unknownError = unknownError
            self.tag = .unknownError
        }

        private init(tag: Dropbox.TeamAddSecondaryEmailResultUnknownError.Tag, unknownError: String?) {
            self.tag = tag
            self.unknownError = unknownError
        }
    }
}

extension Dropbox.TeamAddSecondaryEmailResultUnknownError.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamAddSecondaryEmailResultUnknownError {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case unknownError = "unknown_error"
    }
}
