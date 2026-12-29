public import Coder
public import Dropbox_Types_1
public import Dropbox_Types_7
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileRequestsFileRequest: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var fileCount: Int64
        public var id: String
        public var isOpen: Bool
        public var title: String
        public var url: String
        public var deadline: Dropbox.FileRequestsFileRequestDeadline?
        public var description: String?
        public var destination: String?
        public var videoProjectId: String?

        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            fileCount: Int64,
            id: String,
            isOpen: Bool,
            title: String,
            url: String,
            deadline: Dropbox.FileRequestsFileRequestDeadline? = nil,
            description: String? = nil,
            destination: String? = nil,
            videoProjectId: String? = nil
        ) {
            self.created = created
            self.fileCount = fileCount
            self.id = id
            self.isOpen = isOpen
            self.title = title
            self.url = url
            self.deadline = deadline
            self.description = description
            self.destination = destination
            self.videoProjectId = videoProjectId
        }
    }
}
