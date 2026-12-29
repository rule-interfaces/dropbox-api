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
    public struct SharingSharedLinkMetadataFile: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingSharedLinkMetadataFile.Tag
        public var linkPermissions: Dropbox.SharingLinkPermissions
        public var name: String
        public var url: String
        public var clientModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var rev: String
        public var serverModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var size: UInt64
        public var contentOwnerTeamInfo: Dropbox.SharingTeamInfo?
        public var createdTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var expires: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var pathLower: String?
        public var previewType: String?
        public var teamMemberInfo: Dropbox.SharingTeamMemberInfo?

        @inline(never)
        public init(
            linkPermissions: Dropbox.SharingLinkPermissions,
            name: String,
            url: String,
            clientModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            rev: String,
            serverModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            size: UInt64,
            contentOwnerTeamInfo: Dropbox.SharingTeamInfo? = nil,
            createdTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            expires: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            pathLower: String? = nil,
            previewType: String? = nil,
            teamMemberInfo: Dropbox.SharingTeamMemberInfo? = nil
        ) {
            self.linkPermissions = linkPermissions
            self.name = name
            self.url = url
            self.clientModified = clientModified
            self.rev = rev
            self.serverModified = serverModified
            self.size = size
            self.contentOwnerTeamInfo = contentOwnerTeamInfo
            self.createdTimestamp = createdTimestamp
            self.expires = expires
            self.id = id
            self.pathLower = pathLower
            self.previewType = previewType
            self.teamMemberInfo = teamMemberInfo
            self.tag = .file
        }

        private init(
            tag: Dropbox.SharingSharedLinkMetadataFile.Tag,
            linkPermissions: Dropbox.SharingLinkPermissions,
            name: String,
            url: String,
            clientModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            rev: String,
            serverModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            size: UInt64,
            contentOwnerTeamInfo: Dropbox.SharingTeamInfo?,
            createdTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            expires: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            id: String?,
            pathLower: String?,
            previewType: String?,
            teamMemberInfo: Dropbox.SharingTeamMemberInfo?
        ) {
            self.tag = tag
            self.linkPermissions = linkPermissions
            self.name = name
            self.url = url
            self.clientModified = clientModified
            self.rev = rev
            self.serverModified = serverModified
            self.size = size
            self.contentOwnerTeamInfo = contentOwnerTeamInfo
            self.createdTimestamp = createdTimestamp
            self.expires = expires
            self.id = id
            self.pathLower = pathLower
            self.previewType = previewType
            self.teamMemberInfo = teamMemberInfo
        }
    }
}

extension Dropbox.SharingSharedLinkMetadataFile.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingSharedLinkMetadataFile {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case file
    }
}
