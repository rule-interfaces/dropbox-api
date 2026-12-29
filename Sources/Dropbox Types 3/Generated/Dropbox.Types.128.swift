import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgTeamActivityCreateReportFail: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgTeamActivityCreateReportFail.Tag

        public init() {
            self.tag = .teamActivityCreateReportFail
        }

        private init(tag: Dropbox.TeamLogEventTypeArgTeamActivityCreateReportFail.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgTeamActivityCreateReportFail.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgTeamActivityCreateReportFail {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamActivityCreateReportFail = "team_activity_create_report_fail"
    }
}
