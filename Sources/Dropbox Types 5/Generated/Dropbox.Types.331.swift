import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamReportsTeamReportFailureReasonTemporaryError: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamReportsTeamReportFailureReasonTemporaryError.Tag

        public init() {
            self.tag = .temporaryError
        }

        private init(tag: Dropbox.TeamReportsTeamReportFailureReasonTemporaryError.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamReportsTeamReportFailureReasonTemporaryError.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamReportsTeamReportFailureReasonTemporaryError {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case temporaryError = "temporary_error"
    }
}
