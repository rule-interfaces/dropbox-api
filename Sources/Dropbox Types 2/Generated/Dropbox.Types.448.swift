import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsFileTransfersFileAddDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsFileTransfersFileAddDetails.Tag
        public var fileTransferId: String

        public init(fileTransferId: String) {
            self.fileTransferId = fileTransferId
            self.tag = .fileTransfersFileAddDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsFileTransfersFileAddDetails.Tag, fileTransferId: String) {
            self.tag = tag
            self.fileTransferId = fileTransferId
        }
    }
}

extension Dropbox.TeamLogEventDetailsFileTransfersFileAddDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsFileTransfersFileAddDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileTransfersFileAddDetails = "file_transfers_file_add_details"
    }
}
