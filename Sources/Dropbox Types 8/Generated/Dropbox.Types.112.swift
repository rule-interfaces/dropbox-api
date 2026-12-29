public import Coder
import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesUploadSessionFinishBatchResultEntrySuccess: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesUploadSessionFinishBatchResultEntrySuccess.Tag
        public var name: String
        public var clientModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var rev: String
        public var serverModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var size: UInt64
        public var parentSharedFolderId: String?
        public var pathDisplay: String?
        public var pathLower: String?
        public var previewUrl: String?
        public var contentHash: String?
        public var exportInfo: Dropbox.FilesExportInfo?
        public var fileLockInfo: Dropbox.FilesFileLockMetadata?
        public var hasExplicitSharedMembers: Bool?
        public var isDownloadable: Bool?
        public var isRestorable: Bool?
        public var mediaInfo: Dropbox.FilesMediaInfo?
        public var propertyGroups: [Dropbox.FilePropertiesPropertyGroup]?
        public var sharingInfo: Dropbox.FilesFileSharingInfo?
        public var symlinkInfo: Dropbox.FilesSymlinkInfo?

        public init(
            name: String,
            clientModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            rev: String,
            serverModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            size: UInt64,
            parentSharedFolderId: String? = nil,
            pathDisplay: String? = nil,
            pathLower: String? = nil,
            previewUrl: String? = nil,
            contentHash: String? = nil,
            exportInfo: Dropbox.FilesExportInfo? = nil,
            fileLockInfo: Dropbox.FilesFileLockMetadata? = nil,
            hasExplicitSharedMembers: Bool? = nil,
            isDownloadable: Bool? = nil,
            isRestorable: Bool? = nil,
            mediaInfo: Dropbox.FilesMediaInfo? = nil,
            propertyGroups: [Dropbox.FilePropertiesPropertyGroup]? = nil,
            sharingInfo: Dropbox.FilesFileSharingInfo? = nil,
            symlinkInfo: Dropbox.FilesSymlinkInfo? = nil
        ) {
            self.name = name
            self.clientModified = clientModified
            self.id = id
            self.rev = rev
            self.serverModified = serverModified
            self.size = size
            self.parentSharedFolderId = parentSharedFolderId
            self.pathDisplay = pathDisplay
            self.pathLower = pathLower
            self.previewUrl = previewUrl
            self.contentHash = contentHash
            self.exportInfo = exportInfo
            self.fileLockInfo = fileLockInfo
            self.hasExplicitSharedMembers = hasExplicitSharedMembers
            self.isDownloadable = isDownloadable
            self.isRestorable = isRestorable
            self.mediaInfo = mediaInfo
            self.propertyGroups = propertyGroups
            self.sharingInfo = sharingInfo
            self.symlinkInfo = symlinkInfo
            self.tag = .success
        }

        private init(
            tag: Dropbox.FilesUploadSessionFinishBatchResultEntrySuccess.Tag,
            name: String,
            clientModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            rev: String,
            serverModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            size: UInt64,
            parentSharedFolderId: String?,
            pathDisplay: String?,
            pathLower: String?,
            previewUrl: String?,
            contentHash: String?,
            exportInfo: Dropbox.FilesExportInfo?,
            fileLockInfo: Dropbox.FilesFileLockMetadata?,
            hasExplicitSharedMembers: Bool?,
            isDownloadable: Bool?,
            isRestorable: Bool?,
            mediaInfo: Dropbox.FilesMediaInfo?,
            propertyGroups: [Dropbox.FilePropertiesPropertyGroup]?,
            sharingInfo: Dropbox.FilesFileSharingInfo?,
            symlinkInfo: Dropbox.FilesSymlinkInfo?
        ) {
            self.tag = tag
            self.name = name
            self.clientModified = clientModified
            self.id = id
            self.rev = rev
            self.serverModified = serverModified
            self.size = size
            self.parentSharedFolderId = parentSharedFolderId
            self.pathDisplay = pathDisplay
            self.pathLower = pathLower
            self.previewUrl = previewUrl
            self.contentHash = contentHash
            self.exportInfo = exportInfo
            self.fileLockInfo = fileLockInfo
            self.hasExplicitSharedMembers = hasExplicitSharedMembers
            self.isDownloadable = isDownloadable
            self.isRestorable = isRestorable
            self.mediaInfo = mediaInfo
            self.propertyGroups = propertyGroups
            self.sharingInfo = sharingInfo
            self.symlinkInfo = symlinkInfo
        }
    }
}

extension Dropbox.FilesUploadSessionFinishBatchResultEntrySuccess.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesUploadSessionFinishBatchResultEntrySuccess {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case success
    }
}
