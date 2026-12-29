public import Coder
public import Dropbox_Types_1
public import Dropbox_Types_5
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingSharedLinkSettings: Hashable, Sendable, JSON.Coded {
        public var access: Dropbox.SharingRequestedLinkAccessLevel?
        public var allowDownload: Bool?
        public var audience: Dropbox.SharingLinkAudienceRequest?
        public var expires: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var linkPassword: String?
        public var requestedVisibility: Dropbox.SharingRequestedVisibility?
        public var requirePassword: Bool?

        public init(
            access: Dropbox.SharingRequestedLinkAccessLevel? = nil,
            allowDownload: Bool? = nil,
            audience: Dropbox.SharingLinkAudienceRequest? = nil,
            expires: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            linkPassword: String? = nil,
            requestedVisibility: Dropbox.SharingRequestedVisibility? = nil,
            requirePassword: Bool? = nil
        ) {
            self.access = access
            self.allowDownload = allowDownload
            self.audience = audience
            self.expires = expires
            self.linkPassword = linkPassword
            self.requestedVisibility = requestedVisibility
            self.requirePassword = requirePassword
        }
    }
}
