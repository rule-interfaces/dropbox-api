import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsDashPreviewOptOutStatusChangedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsDashPreviewOptOutStatusChangedDetails.Tag
        public var optOutStatus: Dropbox.TeamLogDashPreviewOptOutStatus

        public init(optOutStatus: Dropbox.TeamLogDashPreviewOptOutStatus) {
            self.optOutStatus = optOutStatus
            self.tag = .dashPreviewOptOutStatusChangedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsDashPreviewOptOutStatusChangedDetails.Tag, optOutStatus: Dropbox.TeamLogDashPreviewOptOutStatus) {
            self.tag = tag
            self.optOutStatus = optOutStatus
        }
    }
}

extension Dropbox.TeamLogEventDetailsDashPreviewOptOutStatusChangedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsDashPreviewOptOutStatusChangedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dashPreviewOptOutStatusChangedDetails = "dash_preview_opt_out_status_changed_details"
    }
}
