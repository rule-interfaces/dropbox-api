import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeTeamActivityCreateReportFail: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeTeamActivityCreateReportFail.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .teamActivityCreateReportFail
        }

        private init(tag: Dropbox.TeamLogEventTypeTeamActivityCreateReportFail.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeTeamActivityCreateReportFail.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeTeamActivityCreateReportFail {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamActivityCreateReportFail = "team_activity_create_report_fail"
    }
}
