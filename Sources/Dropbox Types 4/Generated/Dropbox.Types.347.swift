import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogSessionLogInfoWeb: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogSessionLogInfoWeb.Tag
        public var sessionId: String?

        public init(sessionId: String? = nil) {
            self.sessionId = sessionId
            self.tag = .web
        }

        private init(tag: Dropbox.TeamLogSessionLogInfoWeb.Tag, sessionId: String?) {
            self.tag = tag
            self.sessionId = sessionId
        }
    }
}

extension Dropbox.TeamLogSessionLogInfoWeb.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogSessionLogInfoWeb {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case web
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogSessionLogInfoOther: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public var tag: String
        public var sessionId: String?

        public init(tag: String, sessionId: String? = nil) {
            self.tag = tag
            self.sessionId = sessionId
        }
    }
}
