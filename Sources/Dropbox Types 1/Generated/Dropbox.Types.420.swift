import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAccessMethodLogInfoAdminConsole: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAccessMethodLogInfoAdminConsole.Tag
        public var sessionId: String?

        public init(sessionId: String? = nil) {
            self.sessionId = sessionId
            self.tag = .adminConsole
        }

        private init(tag: Dropbox.TeamLogAccessMethodLogInfoAdminConsole.Tag, sessionId: String?) {
            self.tag = tag
            self.sessionId = sessionId
        }
    }
}

extension Dropbox.TeamLogAccessMethodLogInfoAdminConsole.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAccessMethodLogInfoAdminConsole {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case adminConsole = "admin_console"
    }
}
