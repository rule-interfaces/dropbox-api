import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgMemberAccessDetailsCreateReportFailed: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgMemberAccessDetailsCreateReportFailed.Tag

        public init() {
            self.tag = .memberAccessDetailsCreateReportFailed
        }

        private init(tag: Dropbox.TeamLogEventTypeArgMemberAccessDetailsCreateReportFailed.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgMemberAccessDetailsCreateReportFailed.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgMemberAccessDetailsCreateReportFailed {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberAccessDetailsCreateReportFailed = "member_access_details_create_report_failed"
    }
}
