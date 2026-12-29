import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeEmmCreateExceptionsReport: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeEmmCreateExceptionsReport.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .emmCreateExceptionsReport
        }

        private init(tag: Dropbox.TeamLogEventTypeEmmCreateExceptionsReport.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeEmmCreateExceptionsReport.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeEmmCreateExceptionsReport {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case emmCreateExceptionsReport = "emm_create_exceptions_report"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeEmmCreateUsageReport: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeEmmCreateUsageReport.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .emmCreateUsageReport
        }

        private init(tag: Dropbox.TeamLogEventTypeEmmCreateUsageReport.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeEmmCreateUsageReport.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeEmmCreateUsageReport {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case emmCreateUsageReport = "emm_create_usage_report"
    }
}
