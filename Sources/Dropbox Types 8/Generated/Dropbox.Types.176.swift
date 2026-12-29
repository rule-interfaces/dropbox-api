import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogActorLogInfoUser: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogActorLogInfoUser.Tag
        public var user: Dropbox.TeamLogUserLogInfo

        public init(user: Dropbox.TeamLogUserLogInfo) {
            self.user = user
            self.tag = .user
        }

        private init(tag: Dropbox.TeamLogActorLogInfoUser.Tag, user: Dropbox.TeamLogUserLogInfo) {
            self.tag = tag
            self.user = user
        }
    }
}

extension Dropbox.TeamLogActorLogInfoUser.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogActorLogInfoUser {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}
