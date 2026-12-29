import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_6
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsGoogleSsoChangePolicyDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsGoogleSsoChangePolicyDetails.Tag
        public var newValue: Dropbox.TeamLogGoogleSsoPolicy
        public var previousValue: Dropbox.TeamLogGoogleSsoPolicy?

        public init(newValue: Dropbox.TeamLogGoogleSsoPolicy, previousValue: Dropbox.TeamLogGoogleSsoPolicy? = nil) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .googleSsoChangePolicyDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsGoogleSsoChangePolicyDetails.Tag, newValue: Dropbox.TeamLogGoogleSsoPolicy, previousValue: Dropbox.TeamLogGoogleSsoPolicy?) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsGoogleSsoChangePolicyDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsGoogleSsoChangePolicyDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case googleSsoChangePolicyDetails = "google_sso_change_policy_details"
    }
}
