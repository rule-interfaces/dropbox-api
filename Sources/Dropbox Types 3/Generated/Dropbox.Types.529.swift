import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeClassificationCreateReportFail: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeClassificationCreateReportFail.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .classificationCreateReportFail
        }

        private init(tag: Dropbox.TeamLogEventTypeClassificationCreateReportFail.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeClassificationCreateReportFail.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeClassificationCreateReportFail {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case classificationCreateReportFail = "classification_create_report_fail"
    }
}
