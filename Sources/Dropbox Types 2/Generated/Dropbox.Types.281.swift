import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsLegalHoldsChangeHoldNameDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsLegalHoldsChangeHoldNameDetails.Tag
        public var legalHoldId: String
        public var newValue: String
        public var previousValue: String

        public init(legalHoldId: String, newValue: String, previousValue: String) {
            self.legalHoldId = legalHoldId
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .legalHoldsChangeHoldNameDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsLegalHoldsChangeHoldNameDetails.Tag, legalHoldId: String, newValue: String, previousValue: String) {
            self.tag = tag
            self.legalHoldId = legalHoldId
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsLegalHoldsChangeHoldNameDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsLegalHoldsChangeHoldNameDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case legalHoldsChangeHoldNameDetails = "legal_holds_change_hold_name_details"
    }
}
