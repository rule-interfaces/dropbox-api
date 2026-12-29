public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingVisibilityPolicy: Hashable, Sendable, JSON.Coded {
        public var allowed: Bool
        public var policy: Dropbox.SharingRequestedVisibility
        public var resolvedPolicy: Dropbox.SharingAlphaResolvedVisibility
        public var disallowedReason: Dropbox.SharingVisibilityPolicyDisallowedReason?

        public init(
            allowed: Bool,
            policy: Dropbox.SharingRequestedVisibility,
            resolvedPolicy: Dropbox.SharingAlphaResolvedVisibility,
            disallowedReason: Dropbox.SharingVisibilityPolicyDisallowedReason? = nil
        ) {
            self.allowed = allowed
            self.policy = policy
            self.resolvedPolicy = resolvedPolicy
            self.disallowedReason = disallowedReason
        }
    }
}
