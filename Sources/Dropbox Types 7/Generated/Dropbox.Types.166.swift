import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_4
public import Dropbox_Types_6
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsLoginFailDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsLoginFailDetails.Tag
        public var errorDetails: Dropbox.TeamLogFailureDetailsLogInfo
        public var loginMethod: Dropbox.TeamLogLoginMethod
        public var isEmmManaged: Bool?

        public init(errorDetails: Dropbox.TeamLogFailureDetailsLogInfo, loginMethod: Dropbox.TeamLogLoginMethod, isEmmManaged: Bool? = nil) {
            self.errorDetails = errorDetails
            self.loginMethod = loginMethod
            self.isEmmManaged = isEmmManaged
            self.tag = .loginFailDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsLoginFailDetails.Tag, errorDetails: Dropbox.TeamLogFailureDetailsLogInfo, loginMethod: Dropbox.TeamLogLoginMethod, isEmmManaged: Bool?) {
            self.tag = tag
            self.errorDetails = errorDetails
            self.loginMethod = loginMethod
            self.isEmmManaged = isEmmManaged
        }
    }
}

extension Dropbox.TeamLogEventDetailsLoginFailDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsLoginFailDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case loginFailDetails = "login_fail_details"
    }
}
