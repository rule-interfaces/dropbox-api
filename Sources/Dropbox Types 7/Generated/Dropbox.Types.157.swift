import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_6
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsFileRequestCloseDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsFileRequestCloseDetails.Tag
        public var fileRequestId: String?
        public var previousDetails: Dropbox.TeamLogFileRequestDetails?

        public init(fileRequestId: String? = nil, previousDetails: Dropbox.TeamLogFileRequestDetails? = nil) {
            self.fileRequestId = fileRequestId
            self.previousDetails = previousDetails
            self.tag = .fileRequestCloseDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsFileRequestCloseDetails.Tag, fileRequestId: String?, previousDetails: Dropbox.TeamLogFileRequestDetails?) {
            self.tag = tag
            self.fileRequestId = fileRequestId
            self.previousDetails = previousDetails
        }
    }
}

extension Dropbox.TeamLogEventDetailsFileRequestCloseDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsFileRequestCloseDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileRequestCloseDetails = "file_request_close_details"
    }
}
