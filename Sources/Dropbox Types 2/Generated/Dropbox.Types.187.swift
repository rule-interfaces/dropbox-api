import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgEmmCreateExceptionsReport: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgEmmCreateExceptionsReport.Tag

        public init() {
            self.tag = .emmCreateExceptionsReport
        }

        private init(tag: Dropbox.TeamLogEventTypeArgEmmCreateExceptionsReport.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgEmmCreateExceptionsReport.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgEmmCreateExceptionsReport {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case emmCreateExceptionsReport = "emm_create_exceptions_report"
    }
}
