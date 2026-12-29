import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_6
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsFileRequestChangeDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsFileRequestChangeDetails.Tag
        public var newDetails: Dropbox.TeamLogFileRequestDetails
        public var fileRequestId: String?
        public var previousDetails: Dropbox.TeamLogFileRequestDetails?

        public init(newDetails: Dropbox.TeamLogFileRequestDetails, fileRequestId: String? = nil, previousDetails: Dropbox.TeamLogFileRequestDetails? = nil) {
            self.newDetails = newDetails
            self.fileRequestId = fileRequestId
            self.previousDetails = previousDetails
            self.tag = .fileRequestChangeDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsFileRequestChangeDetails.Tag,
            newDetails: Dropbox.TeamLogFileRequestDetails,
            fileRequestId: String?,
            previousDetails: Dropbox.TeamLogFileRequestDetails?
        ) {
            self.tag = tag
            self.newDetails = newDetails
            self.fileRequestId = fileRequestId
            self.previousDetails = previousDetails
        }
    }
}

extension Dropbox.TeamLogEventDetailsFileRequestChangeDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsFileRequestChangeDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileRequestChangeDetails = "file_request_change_details"
    }
}
