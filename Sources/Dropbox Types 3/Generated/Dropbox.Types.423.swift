import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeLegalHoldsChangeHoldDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeLegalHoldsChangeHoldDetails.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .legalHoldsChangeHoldDetails
        }

        private init(tag: Dropbox.TeamLogEventTypeLegalHoldsChangeHoldDetails.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeLegalHoldsChangeHoldDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeLegalHoldsChangeHoldDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case legalHoldsChangeHoldDetails = "legal_holds_change_hold_details"
    }
}
