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
    public struct SharingSharePathErrorAlreadyShared: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingSharePathErrorAlreadyShared.Tag
        public var accessType: Dropbox.SharingAccessLevel
        public var isInsideTeamFolder: Bool
        public var isTeamFolder: Bool
        public var name: String
        public var policy: Dropbox.SharingFolderPolicy
        public var previewUrl: String
        public var sharedFolderId: String
        public var timeInvited: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var ownerDisplayNames: [String]?
        public var ownerTeam: Dropbox.UsersTeam?
        public var parentFolderName: String?
        public var parentSharedFolderId: String?
        public var pathDisplay: String?
        public var pathLower: String?
        public var accessInheritance: Dropbox.SharingAccessInheritance?
        public var folderId: String?
        public var linkMetadata: Dropbox.SharingSharedContentLinkMetadata?
        public var permissions: [Dropbox.SharingFolderPermission]?

        public init(
            accessType: Dropbox.SharingAccessLevel,
            isInsideTeamFolder: Bool,
            isTeamFolder: Bool,
            name: String,
            policy: Dropbox.SharingFolderPolicy,
            previewUrl: String,
            sharedFolderId: String,
            timeInvited: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            ownerDisplayNames: [String]? = nil,
            ownerTeam: Dropbox.UsersTeam? = nil,
            parentFolderName: String? = nil,
            parentSharedFolderId: String? = nil,
            pathDisplay: String? = nil,
            pathLower: String? = nil,
            accessInheritance: Dropbox.SharingAccessInheritance? = nil,
            folderId: String? = nil,
            linkMetadata: Dropbox.SharingSharedContentLinkMetadata? = nil,
            permissions: [Dropbox.SharingFolderPermission]? = nil
        ) {
            self.accessType = accessType
            self.isInsideTeamFolder = isInsideTeamFolder
            self.isTeamFolder = isTeamFolder
            self.name = name
            self.policy = policy
            self.previewUrl = previewUrl
            self.sharedFolderId = sharedFolderId
            self.timeInvited = timeInvited
            self.ownerDisplayNames = ownerDisplayNames
            self.ownerTeam = ownerTeam
            self.parentFolderName = parentFolderName
            self.parentSharedFolderId = parentSharedFolderId
            self.pathDisplay = pathDisplay
            self.pathLower = pathLower
            self.accessInheritance = accessInheritance
            self.folderId = folderId
            self.linkMetadata = linkMetadata
            self.permissions = permissions
            self.tag = .alreadyShared
        }

        private init(
            tag: Dropbox.SharingSharePathErrorAlreadyShared.Tag,
            accessType: Dropbox.SharingAccessLevel,
            isInsideTeamFolder: Bool,
            isTeamFolder: Bool,
            name: String,
            policy: Dropbox.SharingFolderPolicy,
            previewUrl: String,
            sharedFolderId: String,
            timeInvited: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            ownerDisplayNames: [String]?,
            ownerTeam: Dropbox.UsersTeam?,
            parentFolderName: String?,
            parentSharedFolderId: String?,
            pathDisplay: String?,
            pathLower: String?,
            accessInheritance: Dropbox.SharingAccessInheritance?,
            folderId: String?,
            linkMetadata: Dropbox.SharingSharedContentLinkMetadata?,
            permissions: [Dropbox.SharingFolderPermission]?
        ) {
            self.tag = tag
            self.accessType = accessType
            self.isInsideTeamFolder = isInsideTeamFolder
            self.isTeamFolder = isTeamFolder
            self.name = name
            self.policy = policy
            self.previewUrl = previewUrl
            self.sharedFolderId = sharedFolderId
            self.timeInvited = timeInvited
            self.ownerDisplayNames = ownerDisplayNames
            self.ownerTeam = ownerTeam
            self.parentFolderName = parentFolderName
            self.parentSharedFolderId = parentSharedFolderId
            self.pathDisplay = pathDisplay
            self.pathLower = pathLower
            self.accessInheritance = accessInheritance
            self.folderId = folderId
            self.linkMetadata = linkMetadata
            self.permissions = permissions
        }
    }
}

extension Dropbox.SharingSharePathErrorAlreadyShared.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingSharePathErrorAlreadyShared {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case alreadyShared = "already_shared"
    }
}
