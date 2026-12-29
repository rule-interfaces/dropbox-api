import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeLegalHoldsReleaseAHold: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeLegalHoldsReleaseAHold.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .legalHoldsReleaseAHold
        }

        private init(tag: Dropbox.TeamLogEventTypeLegalHoldsReleaseAHold.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeLegalHoldsReleaseAHold.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeLegalHoldsReleaseAHold {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case legalHoldsReleaseAHold = "legal_holds_release_a_hold"
    }
}
