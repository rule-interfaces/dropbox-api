import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSignInAsSessionEnd: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSignInAsSessionEnd.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .signInAsSessionEnd
        }

        private init(tag: Dropbox.TeamLogEventTypeSignInAsSessionEnd.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSignInAsSessionEnd.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSignInAsSessionEnd {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case signInAsSessionEnd = "sign_in_as_session_end"
    }
}
