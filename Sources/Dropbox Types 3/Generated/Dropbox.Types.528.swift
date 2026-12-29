import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeClassificationCreateReport: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeClassificationCreateReport.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .classificationCreateReport
        }

        private init(tag: Dropbox.TeamLogEventTypeClassificationCreateReport.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeClassificationCreateReport.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeClassificationCreateReport {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case classificationCreateReport = "classification_create_report"
    }
}
