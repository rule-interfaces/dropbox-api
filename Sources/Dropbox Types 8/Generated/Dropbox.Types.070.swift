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
    public struct SharingExpectedSharedContentLinkMetadata: Hashable, Sendable, JSON.Coded {
        public var audienceOptions: [Dropbox.SharingLinkAudience]
        public var currentAudience: Dropbox.SharingLinkAudience
        public var linkPermissions: [Dropbox.SharingLinkPermission]
        public var passwordProtected: Bool
        public var accessLevel: Dropbox.SharingAccessLevel?
        public var audienceRestrictingSharedFolder: Dropbox.SharingAudienceRestrictingSharedFolder?
        public var expiry: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            audienceOptions: [Dropbox.SharingLinkAudience],
            currentAudience: Dropbox.SharingLinkAudience,
            linkPermissions: [Dropbox.SharingLinkPermission],
            passwordProtected: Bool,
            accessLevel: Dropbox.SharingAccessLevel? = nil,
            audienceRestrictingSharedFolder: Dropbox.SharingAudienceRestrictingSharedFolder? = nil,
            expiry: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.audienceOptions = audienceOptions
            self.currentAudience = currentAudience
            self.linkPermissions = linkPermissions
            self.passwordProtected = passwordProtected
            self.accessLevel = accessLevel
            self.audienceRestrictingSharedFolder = audienceRestrictingSharedFolder
            self.expiry = expiry
        }
    }
}
