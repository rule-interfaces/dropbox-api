import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgMemberAccessDetailsCreateReport: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgMemberAccessDetailsCreateReport.Tag

        public init() {
            self.tag = .memberAccessDetailsCreateReport
        }

        private init(tag: Dropbox.TeamLogEventTypeArgMemberAccessDetailsCreateReport.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgMemberAccessDetailsCreateReport.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgMemberAccessDetailsCreateReport {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberAccessDetailsCreateReport = "member_access_details_create_report"
    }
}
