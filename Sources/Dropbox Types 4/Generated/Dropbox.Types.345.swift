import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogSessionLogInfoDesktop: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogSessionLogInfoDesktop.Tag
        public var sessionId: String?

        public init(sessionId: String? = nil) {
            self.sessionId = sessionId
            self.tag = .desktop
        }

        private init(tag: Dropbox.TeamLogSessionLogInfoDesktop.Tag, sessionId: String?) {
            self.tag = tag
            self.sessionId = sessionId
        }
    }
}

extension Dropbox.TeamLogSessionLogInfoDesktop.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogSessionLogInfoDesktop {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case desktop
    }
}
