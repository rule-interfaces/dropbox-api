import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeLegalHoldsActivateAHold: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeLegalHoldsActivateAHold.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .legalHoldsActivateAHold
        }

        private init(tag: Dropbox.TeamLogEventTypeLegalHoldsActivateAHold.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeLegalHoldsActivateAHold.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeLegalHoldsActivateAHold {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case legalHoldsActivateAHold = "legal_holds_activate_a_hold"
    }
}
