import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake)
    public struct TeamResendSecondaryEmailResultSuccess: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamResendSecondaryEmailResultSuccess.Tag
        public var success: String?

        public init(success: String? = nil) {
            self.success = success
            self.tag = .success
        }

        private init(tag: Dropbox.TeamResendSecondaryEmailResultSuccess.Tag, success: String?) {
            self.tag = tag
            self.success = success
        }
    }
}

extension Dropbox.TeamResendSecondaryEmailResultSuccess.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamResendSecondaryEmailResultSuccess {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case success
    }
}
