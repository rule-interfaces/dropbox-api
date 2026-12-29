import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import Dropbox_Types_7
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamUserDeleteResultSuccess: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamUserDeleteResultSuccess.Tag
        public var results: [Dropbox.TeamDeleteSecondaryEmailResult]
        public var user: Dropbox.TeamUserSelectorArg

        public init(results: [Dropbox.TeamDeleteSecondaryEmailResult], user: Dropbox.TeamUserSelectorArg) {
            self.results = results
            self.user = user
            self.tag = .success
        }

        private init(tag: Dropbox.TeamUserDeleteResultSuccess.Tag, results: [Dropbox.TeamDeleteSecondaryEmailResult], user: Dropbox.TeamUserSelectorArg) {
            self.tag = tag
            self.results = results
            self.user = user
        }
    }
}

extension Dropbox.TeamUserDeleteResultSuccess.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamUserDeleteResultSuccess {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case success
    }
}
