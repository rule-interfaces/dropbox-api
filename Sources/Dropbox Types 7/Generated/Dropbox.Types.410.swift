import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAccessMethodLogInfoEndUser: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAccessMethodLogInfoEndUser.Tag
        public var endUser: Dropbox.TeamLogSessionLogInfo

        public init(endUser: Dropbox.TeamLogSessionLogInfo) {
            self.endUser = endUser
            self.tag = .endUser
        }

        private init(tag: Dropbox.TeamLogAccessMethodLogInfoEndUser.Tag, endUser: Dropbox.TeamLogSessionLogInfo) {
            self.tag = tag
            self.endUser = endUser
        }
    }
}

extension Dropbox.TeamLogAccessMethodLogInfoEndUser.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAccessMethodLogInfoEndUser {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case endUser = "end_user"
    }
}
