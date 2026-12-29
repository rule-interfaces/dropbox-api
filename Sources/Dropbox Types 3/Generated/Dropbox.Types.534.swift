import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeMemberAccessDetailsCreateReport: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeMemberAccessDetailsCreateReport.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .memberAccessDetailsCreateReport
        }

        private init(tag: Dropbox.TeamLogEventTypeMemberAccessDetailsCreateReport.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeMemberAccessDetailsCreateReport.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeMemberAccessDetailsCreateReport {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberAccessDetailsCreateReport = "member_access_details_create_report"
    }
}
