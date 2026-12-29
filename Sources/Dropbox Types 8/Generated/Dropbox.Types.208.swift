import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogParticipantLogInfoUser: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogParticipantLogInfoUser.Tag
        public var user: Dropbox.TeamLogUserLogInfo

        public init(user: Dropbox.TeamLogUserLogInfo) {
            self.user = user
            self.tag = .user
        }

        private init(tag: Dropbox.TeamLogParticipantLogInfoUser.Tag, user: Dropbox.TeamLogUserLogInfo) {
            self.tag = tag
            self.user = user
        }
    }
}

extension Dropbox.TeamLogParticipantLogInfoUser.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogParticipantLogInfoUser {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}
