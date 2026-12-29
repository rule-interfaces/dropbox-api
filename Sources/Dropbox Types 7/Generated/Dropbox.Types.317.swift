import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsTeamMergeRequestAcceptedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsTeamMergeRequestAcceptedDetails.Tag
        public var requestAcceptedDetails: Dropbox.TeamLogTeamMergeRequestAcceptedExtraDetails

        public init(requestAcceptedDetails: Dropbox.TeamLogTeamMergeRequestAcceptedExtraDetails) {
            self.requestAcceptedDetails = requestAcceptedDetails
            self.tag = .teamMergeRequestAcceptedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsTeamMergeRequestAcceptedDetails.Tag, requestAcceptedDetails: Dropbox.TeamLogTeamMergeRequestAcceptedExtraDetails) {
            self.tag = tag
            self.requestAcceptedDetails = requestAcceptedDetails
        }
    }
}

extension Dropbox.TeamLogEventDetailsTeamMergeRequestAcceptedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsTeamMergeRequestAcceptedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamMergeRequestAcceptedDetails = "team_merge_request_accepted_details"
    }
}
