public import Coder
public import Dropbox_Types_1
public import Dropbox_Types_5
public import Dropbox_Types_7
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingSharedContentLinkMetadata: Hashable, Sendable, JSON.Coded {
        public var audienceOptions: [Dropbox.SharingLinkAudience]
        public var currentAudience: Dropbox.SharingLinkAudience
        public var linkPermissions: [Dropbox.SharingLinkPermission]
        public var passwordProtected: Bool
        public var url: String
        public var accessLevel: Dropbox.SharingAccessLevel?
        public var audienceRestrictingSharedFolder: Dropbox.SharingAudienceRestrictingSharedFolder?
        public var expiry: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var audienceExceptions: Dropbox.SharingAudienceExceptions?

        public init(
            audienceOptions: [Dropbox.SharingLinkAudience],
            currentAudience: Dropbox.SharingLinkAudience,
            linkPermissions: [Dropbox.SharingLinkPermission],
            passwordProtected: Bool,
            url: String,
            accessLevel: Dropbox.SharingAccessLevel? = nil,
            audienceRestrictingSharedFolder: Dropbox.SharingAudienceRestrictingSharedFolder? = nil,
            expiry: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            audienceExceptions: Dropbox.SharingAudienceExceptions? = nil
        ) {
            self.audienceOptions = audienceOptions
            self.currentAudience = currentAudience
            self.linkPermissions = linkPermissions
            self.passwordProtected = passwordProtected
            self.url = url
            self.accessLevel = accessLevel
            self.audienceRestrictingSharedFolder = audienceRestrictingSharedFolder
            self.expiry = expiry
            self.audienceExceptions = audienceExceptions
        }
    }
}
