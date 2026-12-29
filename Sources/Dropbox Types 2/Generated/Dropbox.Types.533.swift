import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSsoAddLogoutUrlDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSsoAddLogoutUrlDetails.Tag
        public var newValue: String?

        public init(newValue: String? = nil) {
            self.newValue = newValue
            self.tag = .ssoAddLogoutUrlDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSsoAddLogoutUrlDetails.Tag, newValue: String?) {
            self.tag = tag
            self.newValue = newValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsSsoAddLogoutUrlDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSsoAddLogoutUrlDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ssoAddLogoutUrlDetails = "sso_add_logout_url_details"
    }
}
