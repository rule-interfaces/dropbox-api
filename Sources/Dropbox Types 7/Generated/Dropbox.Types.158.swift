import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_6
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsFileRequestCreateDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsFileRequestCreateDetails.Tag
        public var fileRequestId: String?
        public var requestDetails: Dropbox.TeamLogFileRequestDetails?

        public init(fileRequestId: String? = nil, requestDetails: Dropbox.TeamLogFileRequestDetails? = nil) {
            self.fileRequestId = fileRequestId
            self.requestDetails = requestDetails
            self.tag = .fileRequestCreateDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsFileRequestCreateDetails.Tag, fileRequestId: String?, requestDetails: Dropbox.TeamLogFileRequestDetails?) {
            self.tag = tag
            self.fileRequestId = fileRequestId
            self.requestDetails = requestDetails
        }
    }
}

extension Dropbox.TeamLogEventDetailsFileRequestCreateDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsFileRequestCreateDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileRequestCreateDetails = "file_request_create_details"
    }
}
