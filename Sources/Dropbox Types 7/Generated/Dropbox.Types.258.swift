import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_6
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsIntegrationPolicyChangedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsIntegrationPolicyChangedDetails.Tag
        public var integrationName: String
        public var newValue: Dropbox.TeamLogIntegrationPolicy
        public var previousValue: Dropbox.TeamLogIntegrationPolicy

        public init(integrationName: String, newValue: Dropbox.TeamLogIntegrationPolicy, previousValue: Dropbox.TeamLogIntegrationPolicy) {
            self.integrationName = integrationName
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .integrationPolicyChangedDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsIntegrationPolicyChangedDetails.Tag,
            integrationName: String,
            newValue: Dropbox.TeamLogIntegrationPolicy,
            previousValue: Dropbox.TeamLogIntegrationPolicy
        ) {
            self.tag = tag
            self.integrationName = integrationName
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsIntegrationPolicyChangedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsIntegrationPolicyChangedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integrationPolicyChangedDetails = "integration_policy_changed_details"
    }
}
