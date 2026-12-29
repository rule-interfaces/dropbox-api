import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsLegalHoldsReportAHoldDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsLegalHoldsReportAHoldDetails.Tag
        public var legalHoldId: String
        public var name: String

        public init(legalHoldId: String, name: String) {
            self.legalHoldId = legalHoldId
            self.name = name
            self.tag = .legalHoldsReportAHoldDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsLegalHoldsReportAHoldDetails.Tag, legalHoldId: String, name: String) {
            self.tag = tag
            self.legalHoldId = legalHoldId
            self.name = name
        }
    }
}

extension Dropbox.TeamLogEventDetailsLegalHoldsReportAHoldDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsLegalHoldsReportAHoldDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case legalHoldsReportAHoldDetails = "legal_holds_report_a_hold_details"
    }
}
