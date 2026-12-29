import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsRansomwareRestoreProcessCompletedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsRansomwareRestoreProcessCompletedDetails.Tag
        public var restoredFilesCount: Int64
        public var restoredFilesFailedCount: Int64
        public var status: String

        public init(restoredFilesCount: Int64, restoredFilesFailedCount: Int64, status: String) {
            self.restoredFilesCount = restoredFilesCount
            self.restoredFilesFailedCount = restoredFilesFailedCount
            self.status = status
            self.tag = .ransomwareRestoreProcessCompletedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsRansomwareRestoreProcessCompletedDetails.Tag, restoredFilesCount: Int64, restoredFilesFailedCount: Int64, status: String) {
            self.tag = tag
            self.restoredFilesCount = restoredFilesCount
            self.restoredFilesFailedCount = restoredFilesFailedCount
            self.status = status
        }
    }
}

extension Dropbox.TeamLogEventDetailsRansomwareRestoreProcessCompletedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsRansomwareRestoreProcessCompletedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ransomwareRestoreProcessCompletedDetails = "ransomware_restore_process_completed_details"
    }
}
