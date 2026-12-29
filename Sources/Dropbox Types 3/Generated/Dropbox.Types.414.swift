import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeGovernancePolicyEditDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeGovernancePolicyEditDetails.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .governancePolicyEditDetails
        }

        private init(tag: Dropbox.TeamLogEventTypeGovernancePolicyEditDetails.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeGovernancePolicyEditDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeGovernancePolicyEditDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case governancePolicyEditDetails = "governance_policy_edit_details"
    }
}
