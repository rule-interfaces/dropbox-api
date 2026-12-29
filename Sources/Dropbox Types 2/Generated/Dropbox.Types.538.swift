import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSsoRemoveLogoutUrlDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSsoRemoveLogoutUrlDetails.Tag
        public var previousValue: String

        public init(previousValue: String) {
            self.previousValue = previousValue
            self.tag = .ssoRemoveLogoutUrlDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSsoRemoveLogoutUrlDetails.Tag, previousValue: String) {
            self.tag = tag
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsSsoRemoveLogoutUrlDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSsoRemoveLogoutUrlDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ssoRemoveLogoutUrlDetails = "sso_remove_logout_url_details"
    }
}
