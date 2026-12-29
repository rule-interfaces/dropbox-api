import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgPasswordReset: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgPasswordReset.Tag

        public init() {
            self.tag = .passwordReset
        }

        private init(tag: Dropbox.TeamLogEventTypeArgPasswordReset.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgPasswordReset.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgPasswordReset {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case passwordReset = "password_reset"
    }
}
