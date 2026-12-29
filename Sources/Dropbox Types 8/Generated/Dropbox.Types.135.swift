import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_7
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamUserResendResultSuccess: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamUserResendResultSuccess.Tag
        public var results: [Dropbox.TeamResendSecondaryEmailResult]
        public var user: Dropbox.TeamUserSelectorArg

        public init(results: [Dropbox.TeamResendSecondaryEmailResult], user: Dropbox.TeamUserSelectorArg) {
            self.results = results
            self.user = user
            self.tag = .success
        }

        private init(tag: Dropbox.TeamUserResendResultSuccess.Tag, results: [Dropbox.TeamResendSecondaryEmailResult], user: Dropbox.TeamUserSelectorArg) {
            self.tag = tag
            self.results = results
            self.user = user
        }
    }
}

extension Dropbox.TeamUserResendResultSuccess.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamUserResendResultSuccess {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case success
    }
}
