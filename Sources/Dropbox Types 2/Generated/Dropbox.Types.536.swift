import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSsoChangeSamlIdentityModeDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSsoChangeSamlIdentityModeDetails.Tag
        public var newValue: Int64
        public var previousValue: Int64

        public init(newValue: Int64, previousValue: Int64) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .ssoChangeSamlIdentityModeDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSsoChangeSamlIdentityModeDetails.Tag, newValue: Int64, previousValue: Int64) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsSsoChangeSamlIdentityModeDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSsoChangeSamlIdentityModeDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ssoChangeSamlIdentityModeDetails = "sso_change_saml_identity_mode_details"
    }
}
