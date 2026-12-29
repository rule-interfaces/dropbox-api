import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_6
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsFileRequestDeleteDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsFileRequestDeleteDetails.Tag
        public var fileRequestId: String?
        public var previousDetails: Dropbox.TeamLogFileRequestDetails?

        public init(fileRequestId: String? = nil, previousDetails: Dropbox.TeamLogFileRequestDetails? = nil) {
            self.fileRequestId = fileRequestId
            self.previousDetails = previousDetails
            self.tag = .fileRequestDeleteDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsFileRequestDeleteDetails.Tag, fileRequestId: String?, previousDetails: Dropbox.TeamLogFileRequestDetails?) {
            self.tag = tag
            self.fileRequestId = fileRequestId
            self.previousDetails = previousDetails
        }
    }
}

extension Dropbox.TeamLogEventDetailsFileRequestDeleteDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsFileRequestDeleteDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileRequestDeleteDetails = "file_request_delete_details"
    }
}
