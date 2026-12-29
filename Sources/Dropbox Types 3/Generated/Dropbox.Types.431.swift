import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeLegalHoldsReportAHold: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeLegalHoldsReportAHold.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .legalHoldsReportAHold
        }

        private init(tag: Dropbox.TeamLogEventTypeLegalHoldsReportAHold.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeLegalHoldsReportAHold.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeLegalHoldsReportAHold {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case legalHoldsReportAHold = "legal_holds_report_a_hold"
    }
}
