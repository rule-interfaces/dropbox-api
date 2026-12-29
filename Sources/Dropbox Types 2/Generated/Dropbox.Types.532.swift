import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSsoAddLoginUrlDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSsoAddLoginUrlDetails.Tag
        public var newValue: String

        public init(newValue: String) {
            self.newValue = newValue
            self.tag = .ssoAddLoginUrlDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSsoAddLoginUrlDetails.Tag, newValue: String) {
            self.tag = tag
            self.newValue = newValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsSsoAddLoginUrlDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSsoAddLoginUrlDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ssoAddLoginUrlDetails = "sso_add_login_url_details"
    }
}
