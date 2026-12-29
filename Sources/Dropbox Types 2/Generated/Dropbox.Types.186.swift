import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgClassificationCreateReportFail: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgClassificationCreateReportFail.Tag

        public init() {
            self.tag = .classificationCreateReportFail
        }

        private init(tag: Dropbox.TeamLogEventTypeArgClassificationCreateReportFail.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgClassificationCreateReportFail.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgClassificationCreateReportFail {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case classificationCreateReportFail = "classification_create_report_fail"
    }
}
