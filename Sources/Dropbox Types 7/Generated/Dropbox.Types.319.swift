import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsTeamMergeRequestExpiredDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsTeamMergeRequestExpiredDetails.Tag
        public var requestExpiredDetails: Dropbox.TeamLogTeamMergeRequestExpiredExtraDetails

        public init(requestExpiredDetails: Dropbox.TeamLogTeamMergeRequestExpiredExtraDetails) {
            self.requestExpiredDetails = requestExpiredDetails
            self.tag = .teamMergeRequestExpiredDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsTeamMergeRequestExpiredDetails.Tag, requestExpiredDetails: Dropbox.TeamLogTeamMergeRequestExpiredExtraDetails) {
            self.tag = tag
            self.requestExpiredDetails = requestExpiredDetails
        }
    }
}

extension Dropbox.TeamLogEventDetailsTeamMergeRequestExpiredDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsTeamMergeRequestExpiredDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamMergeRequestExpiredDetails = "team_merge_request_expired_details"
    }
}
