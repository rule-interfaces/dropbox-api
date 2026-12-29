import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsTeamMergeRequestCanceledDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsTeamMergeRequestCanceledDetails.Tag
        public var requestCanceledDetails: Dropbox.TeamLogTeamMergeRequestCanceledExtraDetails

        public init(requestCanceledDetails: Dropbox.TeamLogTeamMergeRequestCanceledExtraDetails) {
            self.requestCanceledDetails = requestCanceledDetails
            self.tag = .teamMergeRequestCanceledDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsTeamMergeRequestCanceledDetails.Tag, requestCanceledDetails: Dropbox.TeamLogTeamMergeRequestCanceledExtraDetails) {
            self.tag = tag
            self.requestCanceledDetails = requestCanceledDetails
        }
    }
}

extension Dropbox.TeamLogEventDetailsTeamMergeRequestCanceledDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsTeamMergeRequestCanceledDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamMergeRequestCanceledDetails = "team_merge_request_canceled_details"
    }
}
