import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogSessionLogInfoMobile: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogSessionLogInfoMobile.Tag
        public var sessionId: String?

        public init(sessionId: String? = nil) {
            self.sessionId = sessionId
            self.tag = .mobile
        }

        private init(tag: Dropbox.TeamLogSessionLogInfoMobile.Tag, sessionId: String?) {
            self.tag = tag
            self.sessionId = sessionId
        }
    }
}

extension Dropbox.TeamLogSessionLogInfoMobile.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogSessionLogInfoMobile {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mobile
    }
}
