import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgGovernancePolicyEditDuration: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgGovernancePolicyEditDuration.Tag

        public init() {
            self.tag = .governancePolicyEditDuration
        }

        private init(tag: Dropbox.TeamLogEventTypeArgGovernancePolicyEditDuration.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgGovernancePolicyEditDuration.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgGovernancePolicyEditDuration {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case governancePolicyEditDuration = "governance_policy_edit_duration"
    }
}
