import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogMobileSessionLogInfo: Hashable, Sendable, JSON.Coded {
        public var sessionId: String?

        public init(sessionId: String? = nil) {
            self.sessionId = sessionId
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogIdentifierTypeEmail: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogIdentifierTypeEmail.Tag

        public init() {
            self.tag = .email
        }

        private init(tag: Dropbox.TeamLogIdentifierTypeEmail.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogIdentifierTypeEmail.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogIdentifierTypeEmail {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case email
    }
}
