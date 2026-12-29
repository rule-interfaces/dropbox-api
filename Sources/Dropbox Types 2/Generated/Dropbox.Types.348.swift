import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsLogoutDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsLogoutDetails.Tag
        public var loginId: String?

        public init(loginId: String? = nil) {
            self.loginId = loginId
            self.tag = .logoutDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsLogoutDetails.Tag, loginId: String?) {
            self.tag = tag
            self.loginId = loginId
        }
    }
}

extension Dropbox.TeamLogEventDetailsLogoutDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsLogoutDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case logoutDetails = "logout_details"
    }
}
