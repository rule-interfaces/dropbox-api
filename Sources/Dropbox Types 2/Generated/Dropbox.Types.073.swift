import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgLegalHoldsReportAHold: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgLegalHoldsReportAHold.Tag

        public init() {
            self.tag = .legalHoldsReportAHold
        }

        private init(tag: Dropbox.TeamLogEventTypeArgLegalHoldsReportAHold.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgLegalHoldsReportAHold.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgLegalHoldsReportAHold {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case legalHoldsReportAHold = "legal_holds_report_a_hold"
    }
}
