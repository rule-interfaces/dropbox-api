public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingLinkAudienceOption: Hashable, Sendable, JSON.Coded {
        public var allowed: Bool
        public var audience: Dropbox.SharingLinkAudience
        public var disallowedReason: Dropbox.SharingLinkAudienceDisallowedReason?

        public init(allowed: Bool, audience: Dropbox.SharingLinkAudience, disallowedReason: Dropbox.SharingLinkAudienceDisallowedReason? = nil) {
            self.allowed = allowed
            self.audience = audience
            self.disallowedReason = disallowedReason
        }
    }
}
