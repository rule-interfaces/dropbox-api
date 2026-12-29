import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_7
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsTopLevelContentPolicyChangedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsTopLevelContentPolicyChangedDetails.Tag
        public var newValue: Dropbox.TeamLogTopLevelContentPolicy
        public var previousValue: Dropbox.TeamLogTopLevelContentPolicy

        public init(newValue: Dropbox.TeamLogTopLevelContentPolicy, previousValue: Dropbox.TeamLogTopLevelContentPolicy) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .topLevelContentPolicyChangedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsTopLevelContentPolicyChangedDetails.Tag, newValue: Dropbox.TeamLogTopLevelContentPolicy, previousValue: Dropbox.TeamLogTopLevelContentPolicy) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsTopLevelContentPolicyChangedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsTopLevelContentPolicyChangedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case topLevelContentPolicyChangedDetails = "top_level_content_policy_changed_details"
    }
}
