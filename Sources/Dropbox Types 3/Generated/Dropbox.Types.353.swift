import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgTeamMergeRequestCanceled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgTeamMergeRequestCanceled.Tag

        public init() {
            self.tag = .teamMergeRequestCanceled
        }

        private init(tag: Dropbox.TeamLogEventTypeArgTeamMergeRequestCanceled.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgTeamMergeRequestCanceled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgTeamMergeRequestCanceled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamMergeRequestCanceled = "team_merge_request_canceled"
    }
}
