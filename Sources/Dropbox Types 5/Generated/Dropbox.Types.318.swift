import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsersDistinctMemberHomeValueEnabled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.UsersDistinctMemberHomeValueEnabled.Tag
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
            self.tag = .enabled
        }

        private init(tag: Dropbox.UsersDistinctMemberHomeValueEnabled.Tag, enabled: Bool) {
            self.tag = tag
            self.enabled = enabled
        }
    }
}

extension Dropbox.UsersDistinctMemberHomeValueEnabled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.UsersDistinctMemberHomeValueEnabled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case enabled
    }
}
