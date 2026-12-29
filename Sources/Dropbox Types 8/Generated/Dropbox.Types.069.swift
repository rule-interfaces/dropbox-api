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
    public struct SharingSharedLinkMetadataOther: Hashable, Sendable, JSON.Coded {
        public var linkPermissions: Dropbox.SharingLinkPermissions
        public var name: String
        public var url: String
        @Named(".tag")
        public var tag: String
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
            tag: String,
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
            self.tag = tag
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
