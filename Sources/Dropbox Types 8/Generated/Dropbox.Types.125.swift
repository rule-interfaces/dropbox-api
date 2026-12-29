public import Dropbox_Types_1
public import Dropbox_Types_5
public import Dropbox_Types_7
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingLinkPermissions: Hashable, Sendable, JSON.Coded {
        public var allowComments: Bool
        public var allowDownload: Bool
        public var canAllowDownload: Bool
        public var canDisallowDownload: Bool
        public var canRemoveExpiry: Bool
        public var canRevoke: Bool
        public var canSetExpiry: Bool
        public var teamRestrictsComments: Bool
        public var visibilityPolicies: [Dropbox.SharingVisibilityPolicy]
        public var audienceOptions: [Dropbox.SharingLinkAudienceOption]?
        public var canRemovePassword: Bool?
        public var canRequestAccess: Bool?
        public var canSetPassword: Bool?
        public var canSync: Bool?
        public var canUseExtendedSharingControls: Bool?
        public var changeSharedLinkExpirationPolicy: Dropbox.SharingChangeLinkExpirationPolicy?
        public var daysToExpirePolicy: Dropbox.TeamPoliciesDefaultLinkExpirationDaysPolicy?
        public var effectiveAudience: Dropbox.SharingLinkAudience?
        public var enforceSharedLinkPasswordPolicy: Dropbox.TeamPoliciesEnforceLinkPasswordPolicy?
        public var linkAccessLevel: Dropbox.SharingLinkAccessLevel?
        public var requestedVisibility: Dropbox.SharingRequestedVisibility?
        public var requirePassword: Bool?
        public var resolvedVisibility: Dropbox.SharingResolvedVisibility?
        public var revokeFailureReason: Dropbox.SharingSharedLinkAccessFailureReason?

        public init(
            allowComments: Bool,
            allowDownload: Bool,
            canAllowDownload: Bool,
            canDisallowDownload: Bool,
            canRemoveExpiry: Bool,
            canRevoke: Bool,
            canSetExpiry: Bool,
            teamRestrictsComments: Bool,
            visibilityPolicies: [Dropbox.SharingVisibilityPolicy],
            audienceOptions: [Dropbox.SharingLinkAudienceOption]? = nil,
            canRemovePassword: Bool? = nil,
            canRequestAccess: Bool? = nil,
            canSetPassword: Bool? = nil,
            canSync: Bool? = nil,
            canUseExtendedSharingControls: Bool? = nil,
            changeSharedLinkExpirationPolicy: Dropbox.SharingChangeLinkExpirationPolicy? = nil,
            daysToExpirePolicy: Dropbox.TeamPoliciesDefaultLinkExpirationDaysPolicy? = nil,
            effectiveAudience: Dropbox.SharingLinkAudience? = nil,
            enforceSharedLinkPasswordPolicy: Dropbox.TeamPoliciesEnforceLinkPasswordPolicy? = nil,
            linkAccessLevel: Dropbox.SharingLinkAccessLevel? = nil,
            requestedVisibility: Dropbox.SharingRequestedVisibility? = nil,
            requirePassword: Bool? = nil,
            resolvedVisibility: Dropbox.SharingResolvedVisibility? = nil,
            revokeFailureReason: Dropbox.SharingSharedLinkAccessFailureReason? = nil
        ) {
            self.allowComments = allowComments
            self.allowDownload = allowDownload
            self.canAllowDownload = canAllowDownload
            self.canDisallowDownload = canDisallowDownload
            self.canRemoveExpiry = canRemoveExpiry
            self.canRevoke = canRevoke
            self.canSetExpiry = canSetExpiry
            self.teamRestrictsComments = teamRestrictsComments
            self.visibilityPolicies = visibilityPolicies
            self.audienceOptions = audienceOptions
            self.canRemovePassword = canRemovePassword
            self.canRequestAccess = canRequestAccess
            self.canSetPassword = canSetPassword
            self.canSync = canSync
            self.canUseExtendedSharingControls = canUseExtendedSharingControls
            self.changeSharedLinkExpirationPolicy = changeSharedLinkExpirationPolicy
            self.daysToExpirePolicy = daysToExpirePolicy
            self.effectiveAudience = effectiveAudience
            self.enforceSharedLinkPasswordPolicy = enforceSharedLinkPasswordPolicy
            self.linkAccessLevel = linkAccessLevel
            self.requestedVisibility = requestedVisibility
            self.requirePassword = requirePassword
            self.resolvedVisibility = resolvedVisibility
            self.revokeFailureReason = revokeFailureReason
        }
    }
}
