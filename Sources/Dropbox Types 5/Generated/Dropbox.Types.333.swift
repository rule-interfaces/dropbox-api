import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamReportsTeamReportFailureReasonTooMuchData: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamReportsTeamReportFailureReasonTooMuchData.Tag

        public init() {
            self.tag = .tooMuchData
        }

        private init(tag: Dropbox.TeamReportsTeamReportFailureReasonTooMuchData.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamReportsTeamReportFailureReasonTooMuchData.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamReportsTeamReportFailureReasonTooMuchData {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tooMuchData = "too_much_data"
    }
}
