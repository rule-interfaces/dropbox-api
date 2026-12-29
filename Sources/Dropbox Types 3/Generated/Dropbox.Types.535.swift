import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeMemberAccessDetailsCreateReportFailed: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeMemberAccessDetailsCreateReportFailed.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .memberAccessDetailsCreateReportFailed
        }

        private init(tag: Dropbox.TeamLogEventTypeMemberAccessDetailsCreateReportFailed.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeMemberAccessDetailsCreateReportFailed.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeMemberAccessDetailsCreateReportFailed {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberAccessDetailsCreateReportFailed = "member_access_details_create_report_failed"
    }
}
