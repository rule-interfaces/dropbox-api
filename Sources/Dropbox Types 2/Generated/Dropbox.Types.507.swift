import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsShowcaseFileDownloadDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsShowcaseFileDownloadDetails.Tag
        public var downloadType: String
        public var eventUuid: String

        public init(downloadType: String, eventUuid: String) {
            self.downloadType = downloadType
            self.eventUuid = eventUuid
            self.tag = .showcaseFileDownloadDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsShowcaseFileDownloadDetails.Tag, downloadType: String, eventUuid: String) {
            self.tag = tag
            self.downloadType = downloadType
            self.eventUuid = eventUuid
        }
    }
}

extension Dropbox.TeamLogEventDetailsShowcaseFileDownloadDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsShowcaseFileDownloadDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case showcaseFileDownloadDetails = "showcase_file_download_details"
    }
}
