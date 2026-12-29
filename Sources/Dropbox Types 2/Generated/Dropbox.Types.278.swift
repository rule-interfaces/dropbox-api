public import Coder
import Coder_Macros
public import Dropbox_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsLegalHoldsActivateAHoldDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsLegalHoldsActivateAHoldDetails.Tag
        public var legalHoldId: String
        public var name: String
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(legalHoldId: String, name: String, startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.legalHoldId = legalHoldId
            self.name = name
            self.startDate = startDate
            self.endDate = endDate
            self.tag = .legalHoldsActivateAHoldDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsLegalHoldsActivateAHoldDetails.Tag,
            legalHoldId: String,
            name: String,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.tag = tag
            self.legalHoldId = legalHoldId
            self.name = name
            self.startDate = startDate
            self.endDate = endDate
        }
    }
}

extension Dropbox.TeamLogEventDetailsLegalHoldsActivateAHoldDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsLegalHoldsActivateAHoldDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case legalHoldsActivateAHoldDetails = "legal_holds_activate_a_hold_details"
    }
}
