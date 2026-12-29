import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import Dropbox_Types_7
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamUserAddResultSuccess: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamUserAddResultSuccess.Tag
        public var results: [Dropbox.TeamAddSecondaryEmailResult]
        public var user: Dropbox.TeamUserSelectorArg

        public init(results: [Dropbox.TeamAddSecondaryEmailResult], user: Dropbox.TeamUserSelectorArg) {
            self.results = results
            self.user = user
            self.tag = .success
        }

        private init(tag: Dropbox.TeamUserAddResultSuccess.Tag, results: [Dropbox.TeamAddSecondaryEmailResult], user: Dropbox.TeamUserSelectorArg) {
            self.tag = tag
            self.results = results
            self.user = user
        }
    }
}

extension Dropbox.TeamUserAddResultSuccess.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamUserAddResultSuccess {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case success
    }
}
