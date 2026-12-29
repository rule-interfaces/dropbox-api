import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogWebSessionsFixedLengthPolicyUndefined: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogWebSessionsFixedLengthPolicyUndefined.Tag

        public init() {
            self.tag = .undefined
        }

        private init(tag: Dropbox.TeamLogWebSessionsFixedLengthPolicyUndefined.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogWebSessionsFixedLengthPolicyUndefined.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogWebSessionsFixedLengthPolicyUndefined {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case undefined
    }
}
