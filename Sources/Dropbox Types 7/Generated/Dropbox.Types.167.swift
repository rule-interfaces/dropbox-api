import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_6
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsLoginSuccessDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsLoginSuccessDetails.Tag
        public var loginMethod: Dropbox.TeamLogLoginMethod
        public var isEmmManaged: Bool?

        public init(loginMethod: Dropbox.TeamLogLoginMethod, isEmmManaged: Bool? = nil) {
            self.loginMethod = loginMethod
            self.isEmmManaged = isEmmManaged
            self.tag = .loginSuccessDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsLoginSuccessDetails.Tag, loginMethod: Dropbox.TeamLogLoginMethod, isEmmManaged: Bool?) {
            self.tag = tag
            self.loginMethod = loginMethod
            self.isEmmManaged = isEmmManaged
        }
    }
}

extension Dropbox.TeamLogEventDetailsLoginSuccessDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsLoginSuccessDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case loginSuccessDetails = "login_success_details"
    }
}
