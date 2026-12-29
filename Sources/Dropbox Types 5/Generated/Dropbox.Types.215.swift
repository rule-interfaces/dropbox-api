import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsEmmErrorDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsEmmErrorDetails.Tag
        public var errorDetails: Dropbox.TeamLogFailureDetailsLogInfo

        public init(errorDetails: Dropbox.TeamLogFailureDetailsLogInfo) {
            self.errorDetails = errorDetails
            self.tag = .emmErrorDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsEmmErrorDetails.Tag, errorDetails: Dropbox.TeamLogFailureDetailsLogInfo) {
            self.tag = tag
            self.errorDetails = errorDetails
        }
    }
}

extension Dropbox.TeamLogEventDetailsEmmErrorDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsEmmErrorDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case emmErrorDetails = "emm_error_details"
    }
}
