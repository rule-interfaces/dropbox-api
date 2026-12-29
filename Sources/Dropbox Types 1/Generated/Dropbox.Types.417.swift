import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake)
    public struct TeamDeleteSecondaryEmailResultNotFound: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamDeleteSecondaryEmailResultNotFound.Tag
        public var notFound: String?

        public init(notFound: String? = nil) {
            self.notFound = notFound
            self.tag = .notFound
        }

        private init(tag: Dropbox.TeamDeleteSecondaryEmailResultNotFound.Tag, notFound: String?) {
            self.tag = tag
            self.notFound = notFound
        }
    }
}

extension Dropbox.TeamDeleteSecondaryEmailResultNotFound.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamDeleteSecondaryEmailResultNotFound {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case notFound = "not_found"
    }
}
