import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAccessMethodLogInfoEnterpriseConsole: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAccessMethodLogInfoEnterpriseConsole.Tag
        public var sessionId: String?

        public init(sessionId: String? = nil) {
            self.sessionId = sessionId
            self.tag = .enterpriseConsole
        }

        private init(tag: Dropbox.TeamLogAccessMethodLogInfoEnterpriseConsole.Tag, sessionId: String?) {
            self.tag = tag
            self.sessionId = sessionId
        }
    }
}

extension Dropbox.TeamLogAccessMethodLogInfoEnterpriseConsole.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAccessMethodLogInfoEnterpriseConsole {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case enterpriseConsole = "enterprise_console"
    }
}
