import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgClassificationCreateReport: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgClassificationCreateReport.Tag

        public init() {
            self.tag = .classificationCreateReport
        }

        private init(tag: Dropbox.TeamLogEventTypeArgClassificationCreateReport.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgClassificationCreateReport.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgClassificationCreateReport {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case classificationCreateReport = "classification_create_report"
    }
}
