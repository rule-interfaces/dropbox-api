import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsExternalSharingCreateReportDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsExternalSharingCreateReportDetails.Tag

        public init() {
            self.tag = .externalSharingCreateReportDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsExternalSharingCreateReportDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsExternalSharingCreateReportDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsExternalSharingCreateReportDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case externalSharingCreateReportDetails = "external_sharing_create_report_details"
    }
}
