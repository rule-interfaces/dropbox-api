import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSignInAsSessionStart: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSignInAsSessionStart.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .signInAsSessionStart
        }

        private init(tag: Dropbox.TeamLogEventTypeSignInAsSessionStart.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSignInAsSessionStart.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSignInAsSessionStart {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case signInAsSessionStart = "sign_in_as_session_start"
    }
}
