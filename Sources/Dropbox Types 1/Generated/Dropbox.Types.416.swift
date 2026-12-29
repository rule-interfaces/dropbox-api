import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake)
    public struct TeamDeleteSecondaryEmailResultSuccess: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamDeleteSecondaryEmailResultSuccess.Tag
        public var success: String?

        public init(success: String? = nil) {
            self.success = success
            self.tag = .success
        }

        private init(tag: Dropbox.TeamDeleteSecondaryEmailResultSuccess.Tag, success: String?) {
            self.tag = tag
            self.success = success
        }
    }
}

extension Dropbox.TeamDeleteSecondaryEmailResultSuccess.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamDeleteSecondaryEmailResultSuccess {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case success
    }
}
