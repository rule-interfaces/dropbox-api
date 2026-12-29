import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsPaperDocDownloadDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsPaperDocDownloadDetails.Tag
        public var eventUuid: String
        public var exportFileFormat: Dropbox.TeamLogPaperDownloadFormat

        public init(eventUuid: String, exportFileFormat: Dropbox.TeamLogPaperDownloadFormat) {
            self.eventUuid = eventUuid
            self.exportFileFormat = exportFileFormat
            self.tag = .paperDocDownloadDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsPaperDocDownloadDetails.Tag, eventUuid: String, exportFileFormat: Dropbox.TeamLogPaperDownloadFormat) {
            self.tag = tag
            self.eventUuid = eventUuid
            self.exportFileFormat = exportFileFormat
        }
    }
}

extension Dropbox.TeamLogEventDetailsPaperDocDownloadDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsPaperDocDownloadDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperDocDownloadDetails = "paper_doc_download_details"
    }
}
