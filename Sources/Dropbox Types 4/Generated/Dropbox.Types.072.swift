import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypePasswordReset: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypePasswordReset.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .passwordReset
        }

        private init(tag: Dropbox.TeamLogEventTypePasswordReset.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypePasswordReset.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypePasswordReset {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case passwordReset = "password_reset"
    }
}
