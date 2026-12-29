import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_6
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsFileRequestReceiveFileDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsFileRequestReceiveFileDetails.Tag
        public var submittedFileNames: [String]
        public var fileRequestDetails: Dropbox.TeamLogFileRequestDetails?
        public var fileRequestId: String?
        public var submitterEmail: String?
        public var submitterName: String?

        public init(
            submittedFileNames: [String],
            fileRequestDetails: Dropbox.TeamLogFileRequestDetails? = nil,
            fileRequestId: String? = nil,
            submitterEmail: String? = nil,
            submitterName: String? = nil
        ) {
            self.submittedFileNames = submittedFileNames
            self.fileRequestDetails = fileRequestDetails
            self.fileRequestId = fileRequestId
            self.submitterEmail = submitterEmail
            self.submitterName = submitterName
            self.tag = .fileRequestReceiveFileDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsFileRequestReceiveFileDetails.Tag,
            submittedFileNames: [String],
            fileRequestDetails: Dropbox.TeamLogFileRequestDetails?,
            fileRequestId: String?,
            submitterEmail: String?,
            submitterName: String?
        ) {
            self.tag = tag
            self.submittedFileNames = submittedFileNames
            self.fileRequestDetails = fileRequestDetails
            self.fileRequestId = fileRequestId
            self.submitterEmail = submitterEmail
            self.submitterName = submitterName
        }
    }
}

extension Dropbox.TeamLogEventDetailsFileRequestReceiveFileDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsFileRequestReceiveFileDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileRequestReceiveFileDetails = "file_request_receive_file_details"
    }
}
