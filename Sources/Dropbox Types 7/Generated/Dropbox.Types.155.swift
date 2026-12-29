import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_6
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsFileRequestAutoCloseDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsFileRequestAutoCloseDetails.Tag
        public var fileRequestId: String?
        public var previousDetails: Dropbox.TeamLogFileRequestDetails?
        public var reason: String?

        public init(fileRequestId: String? = nil, previousDetails: Dropbox.TeamLogFileRequestDetails? = nil, reason: String? = nil) {
            self.fileRequestId = fileRequestId
            self.previousDetails = previousDetails
            self.reason = reason
            self.tag = .fileRequestAutoCloseDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsFileRequestAutoCloseDetails.Tag, fileRequestId: String?, previousDetails: Dropbox.TeamLogFileRequestDetails?, reason: String?) {
            self.tag = tag
            self.fileRequestId = fileRequestId
            self.previousDetails = previousDetails
            self.reason = reason
        }
    }
}

extension Dropbox.TeamLogEventDetailsFileRequestAutoCloseDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsFileRequestAutoCloseDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileRequestAutoCloseDetails = "file_request_auto_close_details"
    }
}
