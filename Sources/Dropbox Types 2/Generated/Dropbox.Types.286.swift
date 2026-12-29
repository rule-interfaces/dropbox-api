import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsLegalHoldsReleaseAHoldDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsLegalHoldsReleaseAHoldDetails.Tag
        public var legalHoldId: String
        public var name: String

        public init(legalHoldId: String, name: String) {
            self.legalHoldId = legalHoldId
            self.name = name
            self.tag = .legalHoldsReleaseAHoldDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsLegalHoldsReleaseAHoldDetails.Tag, legalHoldId: String, name: String) {
            self.tag = tag
            self.legalHoldId = legalHoldId
            self.name = name
        }
    }
}

extension Dropbox.TeamLogEventDetailsLegalHoldsReleaseAHoldDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsLegalHoldsReleaseAHoldDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case legalHoldsReleaseAHoldDetails = "legal_holds_release_a_hold_details"
    }
}
