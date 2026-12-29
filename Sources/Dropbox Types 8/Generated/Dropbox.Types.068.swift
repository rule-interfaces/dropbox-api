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
    public struct SharingSharedLinkMetadataFolder: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingSharedLinkMetadataFolder.Tag
        public var linkPermissions: Dropbox.SharingLinkPermissions
        public var name: String
        public var url: String
        public var contentOwnerTeamInfo: Dropbox.SharingTeamInfo?
        public var createdTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var expires: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var pathLower: String?
        public var previewType: String?
        public var teamMemberInfo: Dropbox.SharingTeamMemberInfo?

        public init(
            linkPermissions: Dropbox.SharingLinkPermissions,
            name: String,
            url: String,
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
            self.contentOwnerTeamInfo = contentOwnerTeamInfo
            self.createdTimestamp = createdTimestamp
            self.expires = expires
            self.id = id
            self.pathLower = pathLower
            self.previewType = previewType
            self.teamMemberInfo = teamMemberInfo
            self.tag = .folder
        }

        private init(
            tag: Dropbox.SharingSharedLinkMetadataFolder.Tag,
            linkPermissions: Dropbox.SharingLinkPermissions,
            name: String,
            url: String,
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

extension Dropbox.SharingSharedLinkMetadataFolder.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingSharedLinkMetadataFolder {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case folder
    }
}
