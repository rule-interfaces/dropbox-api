import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsTeamMergeRequestAutoCanceledDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsTeamMergeRequestAutoCanceledDetails.Tag
        public var details: String?

        public init(details: String? = nil) {
            self.details = details
            self.tag = .teamMergeRequestAutoCanceledDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsTeamMergeRequestAutoCanceledDetails.Tag, details: String?) {
            self.tag = tag
            self.details = details
        }
    }
}

extension Dropbox.TeamLogEventDetailsTeamMergeRequestAutoCanceledDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsTeamMergeRequestAutoCanceledDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamMergeRequestAutoCanceledDetails = "team_merge_request_auto_canceled_details"
    }
}
