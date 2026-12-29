import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsTeamStorageCreateReportDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsTeamStorageCreateReportDetails.Tag

        public init() {
            self.tag = .teamStorageCreateReportDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsTeamStorageCreateReportDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsTeamStorageCreateReportDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsTeamStorageCreateReportDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamStorageCreateReportDetails = "team_storage_create_report_details"
    }
}
