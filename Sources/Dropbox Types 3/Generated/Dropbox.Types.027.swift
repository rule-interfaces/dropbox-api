import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSignInAsSessionStart: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSignInAsSessionStart.Tag

        public init() {
            self.tag = .signInAsSessionStart
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSignInAsSessionStart.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSignInAsSessionStart.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSignInAsSessionStart {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case signInAsSessionStart = "sign_in_as_session_start"
    }
}
