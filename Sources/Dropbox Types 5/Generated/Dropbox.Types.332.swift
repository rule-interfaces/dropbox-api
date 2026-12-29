import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamReportsTeamReportFailureReasonManyReportsAtOnce: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamReportsTeamReportFailureReasonManyReportsAtOnce.Tag

        public init() {
            self.tag = .manyReportsAtOnce
        }

        private init(tag: Dropbox.TeamReportsTeamReportFailureReasonManyReportsAtOnce.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamReportsTeamReportFailureReasonManyReportsAtOnce.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamReportsTeamReportFailureReasonManyReportsAtOnce {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case manyReportsAtOnce = "many_reports_at_once"
    }
}
