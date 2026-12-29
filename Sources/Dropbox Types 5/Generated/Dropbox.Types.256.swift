import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake)
    public struct TeamResendSecondaryEmailResultNotPending: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamResendSecondaryEmailResultNotPending.Tag
        public var notPending: String?

        public init(notPending: String? = nil) {
            self.notPending = notPending
            self.tag = .notPending
        }

        private init(tag: Dropbox.TeamResendSecondaryEmailResultNotPending.Tag, notPending: String?) {
            self.tag = tag
            self.notPending = notPending
        }
    }
}

extension Dropbox.TeamResendSecondaryEmailResultNotPending.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamResendSecondaryEmailResultNotPending {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case notPending = "not_pending"
    }
}
