import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgPasswordChange: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgPasswordChange.Tag

        public init() {
            self.tag = .passwordChange
        }

        private init(tag: Dropbox.TeamLogEventTypeArgPasswordChange.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgPasswordChange.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgPasswordChange {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case passwordChange = "password_change"
    }
}
