import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgGovernancePolicyEditDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgGovernancePolicyEditDetails.Tag

        public init() {
            self.tag = .governancePolicyEditDetails
        }

        private init(tag: Dropbox.TeamLogEventTypeArgGovernancePolicyEditDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgGovernancePolicyEditDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgGovernancePolicyEditDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case governancePolicyEditDetails = "governance_policy_edit_details"
    }
}
