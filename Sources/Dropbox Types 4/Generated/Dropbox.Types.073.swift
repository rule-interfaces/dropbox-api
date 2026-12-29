import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypePasswordResetAll: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypePasswordResetAll.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .passwordResetAll
        }

        private init(tag: Dropbox.TeamLogEventTypePasswordResetAll.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypePasswordResetAll.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypePasswordResetAll {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case passwordResetAll = "password_reset_all"
    }
}
