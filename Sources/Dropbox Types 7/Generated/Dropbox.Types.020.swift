public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingLinkSettings: Hashable, Sendable, JSON.Coded {
        public var accessLevel: Dropbox.SharingAccessLevelRequest?
        public var audience: Dropbox.SharingLinkAudienceRequest?
        public var expiry: Dropbox.SharingLinkExpiry?
        public var password: Dropbox.SharingLinkPassword?

        public init(
            accessLevel: Dropbox.SharingAccessLevelRequest? = nil,
            audience: Dropbox.SharingLinkAudienceRequest? = nil,
            expiry: Dropbox.SharingLinkExpiry? = nil,
            password: Dropbox.SharingLinkPassword? = nil
        ) {
            self.accessLevel = accessLevel
            self.audience = audience
            self.expiry = expiry
            self.password = password
        }
    }
}
