import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSsoChangeLogoutUrlDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSsoChangeLogoutUrlDetails.Tag
        public var newValue: String?
        public var previousValue: String?

        public init(newValue: String? = nil, previousValue: String? = nil) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .ssoChangeLogoutUrlDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSsoChangeLogoutUrlDetails.Tag, newValue: String?, previousValue: String?) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsSsoChangeLogoutUrlDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSsoChangeLogoutUrlDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ssoChangeLogoutUrlDetails = "sso_change_logout_url_details"
    }
}
