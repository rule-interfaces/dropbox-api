import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsLegalHoldsChangeHoldDetailsDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsLegalHoldsChangeHoldDetailsDetails.Tag
        public var legalHoldId: String
        public var name: String
        public var newValue: String
        public var previousValue: String

        public init(legalHoldId: String, name: String, newValue: String, previousValue: String) {
            self.legalHoldId = legalHoldId
            self.name = name
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .legalHoldsChangeHoldDetailsDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsLegalHoldsChangeHoldDetailsDetails.Tag, legalHoldId: String, name: String, newValue: String, previousValue: String) {
            self.tag = tag
            self.legalHoldId = legalHoldId
            self.name = name
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsLegalHoldsChangeHoldDetailsDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsLegalHoldsChangeHoldDetailsDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case legalHoldsChangeHoldDetailsDetails = "legal_holds_change_hold_details_details"
    }
}
