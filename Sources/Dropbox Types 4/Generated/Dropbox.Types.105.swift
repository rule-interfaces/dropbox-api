import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeTeamStorageCreateReport: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeTeamStorageCreateReport.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .teamStorageCreateReport
        }

        private init(tag: Dropbox.TeamLogEventTypeTeamStorageCreateReport.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeTeamStorageCreateReport.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeTeamStorageCreateReport {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamStorageCreateReport = "team_storage_create_report"
    }
}
