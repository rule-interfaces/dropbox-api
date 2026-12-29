import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgPasswordResetAll: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgPasswordResetAll.Tag

        public init() {
            self.tag = .passwordResetAll
        }

        private init(tag: Dropbox.TeamLogEventTypeArgPasswordResetAll.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgPasswordResetAll.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgPasswordResetAll {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case passwordResetAll = "password_reset_all"
    }
}
