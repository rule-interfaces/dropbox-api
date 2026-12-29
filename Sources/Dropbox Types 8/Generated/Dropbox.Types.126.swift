public import Coder
import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import Dropbox_Types_7
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingGetFileMetadataIndividualResultMetadata: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingGetFileMetadataIndividualResultMetadata.Tag
        public var id: String
        public var name: String
        public var policy: Dropbox.SharingFolderPolicy
        public var previewUrl: String
        public var accessType: Dropbox.SharingAccessLevel?
        public var expectedLinkMetadata: Dropbox.SharingExpectedSharedContentLinkMetadata?
        public var linkMetadata: Dropbox.SharingSharedContentLinkMetadata?
        public var ownerDisplayNames: [String]?
        public var ownerTeam: Dropbox.UsersTeam?
        public var parentSharedFolderId: String?
        public var pathDisplay: String?
        public var pathLower: String?
        public var permissions: [Dropbox.SharingFilePermission]?
        public var timeInvited: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        @inline(never)
        public init(
            id: String,
            name: String,
            policy: Dropbox.SharingFolderPolicy,
            previewUrl: String,
            accessType: Dropbox.SharingAccessLevel? = nil,
            expectedLinkMetadata: Dropbox.SharingExpectedSharedContentLinkMetadata? = nil,
            linkMetadata: Dropbox.SharingSharedContentLinkMetadata? = nil,
            ownerDisplayNames: [String]? = nil,
            ownerTeam: Dropbox.UsersTeam? = nil,
            parentSharedFolderId: String? = nil,
            pathDisplay: String? = nil,
            pathLower: String? = nil,
            permissions: [Dropbox.SharingFilePermission]? = nil,
            timeInvited: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.name = name
            self.policy = policy
            self.previewUrl = previewUrl
            self.accessType = accessType
            self.expectedLinkMetadata = expectedLinkMetadata
            self.linkMetadata = linkMetadata
            self.ownerDisplayNames = ownerDisplayNames
            self.ownerTeam = ownerTeam
            self.parentSharedFolderId = parentSharedFolderId
            self.pathDisplay = pathDisplay
            self.pathLower = pathLower
            self.permissions = permissions
            self.timeInvited = timeInvited
            self.tag = .metadata
        }

        private init(
            tag: Dropbox.SharingGetFileMetadataIndividualResultMetadata.Tag,
            id: String,
            name: String,
            policy: Dropbox.SharingFolderPolicy,
            previewUrl: String,
            accessType: Dropbox.SharingAccessLevel?,
            expectedLinkMetadata: Dropbox.SharingExpectedSharedContentLinkMetadata?,
            linkMetadata: Dropbox.SharingSharedContentLinkMetadata?,
            ownerDisplayNames: [String]?,
            ownerTeam: Dropbox.UsersTeam?,
            parentSharedFolderId: String?,
            pathDisplay: String?,
            pathLower: String?,
            permissions: [Dropbox.SharingFilePermission]?,
            timeInvited: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.tag = tag
            self.id = id
            self.name = name
            self.policy = policy
            self.previewUrl = previewUrl
            self.accessType = accessType
            self.expectedLinkMetadata = expectedLinkMetadata
            self.linkMetadata = linkMetadata
            self.ownerDisplayNames = ownerDisplayNames
            self.ownerTeam = ownerTeam
            self.parentSharedFolderId = parentSharedFolderId
            self.pathDisplay = pathDisplay
            self.pathLower = pathLower
            self.permissions = permissions
            self.timeInvited = timeInvited
        }
    }
}

extension Dropbox.SharingGetFileMetadataIndividualResultMetadata.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingGetFileMetadataIndividualResultMetadata {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case metadata
    }
}
