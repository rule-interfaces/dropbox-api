import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogWebSessionsIdleLengthPolicyUndefined: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogWebSessionsIdleLengthPolicyUndefined.Tag

        public init() {
            self.tag = .undefined
        }

        private init(tag: Dropbox.TeamLogWebSessionsIdleLengthPolicyUndefined.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogWebSessionsIdleLengthPolicyUndefined.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogWebSessionsIdleLengthPolicyUndefined {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case undefined
    }
}
