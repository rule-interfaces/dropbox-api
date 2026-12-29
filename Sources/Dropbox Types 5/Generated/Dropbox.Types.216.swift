import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSsoErrorDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSsoErrorDetails.Tag
        public var errorDetails: Dropbox.TeamLogFailureDetailsLogInfo

        public init(errorDetails: Dropbox.TeamLogFailureDetailsLogInfo) {
            self.errorDetails = errorDetails
            self.tag = .ssoErrorDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsSsoErrorDetails.Tag, errorDetails: Dropbox.TeamLogFailureDetailsLogInfo) {
            self.tag = tag
            self.errorDetails = errorDetails
        }
    }
}

extension Dropbox.TeamLogEventDetailsSsoErrorDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSsoErrorDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ssoErrorDetails = "sso_error_details"
    }
}
