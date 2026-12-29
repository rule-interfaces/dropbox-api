import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypePasswordChange: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypePasswordChange.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .passwordChange
        }

        private init(tag: Dropbox.TeamLogEventTypePasswordChange.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypePasswordChange.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypePasswordChange {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case passwordChange = "password_change"
    }
}
