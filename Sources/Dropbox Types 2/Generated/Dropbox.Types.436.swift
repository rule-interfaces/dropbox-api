import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsMemberAccessDetailsCreateReportDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsMemberAccessDetailsCreateReportDetails.Tag

        public init() {
            self.tag = .memberAccessDetailsCreateReportDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsMemberAccessDetailsCreateReportDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsMemberAccessDetailsCreateReportDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsMemberAccessDetailsCreateReportDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberAccessDetailsCreateReportDetails = "member_access_details_create_report_details"
    }
}
