import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeExternalSharingCreateReport: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeExternalSharingCreateReport.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .externalSharingCreateReport
        }

        private init(tag: Dropbox.TeamLogEventTypeExternalSharingCreateReport.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeExternalSharingCreateReport.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeExternalSharingCreateReport {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case externalSharingCreateReport = "external_sharing_create_report"
    }
}
