import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsAppleLoginChangePolicyDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsAppleLoginChangePolicyDetails.Tag
        public var newValue: Dropbox.TeamLogAppleLoginPolicy
        public var previousValue: Dropbox.TeamLogAppleLoginPolicy?

        public init(newValue: Dropbox.TeamLogAppleLoginPolicy, previousValue: Dropbox.TeamLogAppleLoginPolicy? = nil) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .appleLoginChangePolicyDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsAppleLoginChangePolicyDetails.Tag, newValue: Dropbox.TeamLogAppleLoginPolicy, previousValue: Dropbox.TeamLogAppleLoginPolicy?) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsAppleLoginChangePolicyDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsAppleLoginChangePolicyDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appleLoginChangePolicyDetails = "apple_login_change_policy_details"
    }
}
