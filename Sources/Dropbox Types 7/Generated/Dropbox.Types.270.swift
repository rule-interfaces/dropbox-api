import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsNetworkControlChangePolicyDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsNetworkControlChangePolicyDetails.Tag
        public var newValue: Dropbox.TeamLogNetworkControlPolicy
        public var previousValue: Dropbox.TeamLogNetworkControlPolicy?

        public init(newValue: Dropbox.TeamLogNetworkControlPolicy, previousValue: Dropbox.TeamLogNetworkControlPolicy? = nil) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .networkControlChangePolicyDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsNetworkControlChangePolicyDetails.Tag, newValue: Dropbox.TeamLogNetworkControlPolicy, previousValue: Dropbox.TeamLogNetworkControlPolicy?) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsNetworkControlChangePolicyDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsNetworkControlChangePolicyDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case networkControlChangePolicyDetails = "network_control_change_policy_details"
    }
}
