import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_7
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogWebSessionsFixedLengthPolicyDefined: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogWebSessionsFixedLengthPolicyDefined.Tag
        public var amount: UInt64
        public var unit: Dropbox.TeamLogTimeUnit

        public init(amount: UInt64, unit: Dropbox.TeamLogTimeUnit) {
            self.amount = amount
            self.unit = unit
            self.tag = .defined
        }

        private init(tag: Dropbox.TeamLogWebSessionsFixedLengthPolicyDefined.Tag, amount: UInt64, unit: Dropbox.TeamLogTimeUnit) {
            self.tag = tag
            self.amount = amount
            self.unit = unit
        }
    }
}

extension Dropbox.TeamLogWebSessionsFixedLengthPolicyDefined.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogWebSessionsFixedLengthPolicyDefined {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case defined
    }
}
