import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSignInAsSessionEnd: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSignInAsSessionEnd.Tag

        public init() {
            self.tag = .signInAsSessionEnd
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSignInAsSessionEnd.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSignInAsSessionEnd.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSignInAsSessionEnd {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case signInAsSessionEnd = "sign_in_as_session_end"
    }
}
