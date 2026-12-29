import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeTeamStorageCreateReportFailed: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeTeamStorageCreateReportFailed.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .teamStorageCreateReportFailed
        }

        private init(tag: Dropbox.TeamLogEventTypeTeamStorageCreateReportFailed.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeTeamStorageCreateReportFailed.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeTeamStorageCreateReportFailed {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamStorageCreateReportFailed = "team_storage_create_report_failed"
    }
}
