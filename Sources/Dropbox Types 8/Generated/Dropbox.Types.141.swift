public import Dropbox_Types_1
public import Dropbox_Types_7
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamPoliciesTeamSharingPolicies: Hashable, Sendable, JSON.Coded {
        public var defaultLinkExpirationDaysPolicy: Dropbox.TeamPoliciesDefaultLinkExpirationDaysPolicy
        public var enforceLinkPasswordPolicy: Dropbox.TeamPoliciesEnforceLinkPasswordPolicy
        public var groupCreationPolicy: Dropbox.TeamPoliciesGroupCreation
        public var sharedFolderJoinPolicy: Dropbox.TeamPoliciesSharedFolderJoinPolicy
        public var sharedFolderLinkRestrictionPolicy: Dropbox.TeamPoliciesSharedFolderBlanketLinkRestrictionPolicy
        public var sharedFolderMemberPolicy: Dropbox.TeamPoliciesSharedFolderMemberPolicy
        public var sharedLinkCreatePolicy: Dropbox.TeamPoliciesSharedLinkCreatePolicy
        public var sharedLinkDefaultPermissionsPolicy: Dropbox.TeamPoliciesSharedLinkDefaultPermissionsPolicy

        public init(
            defaultLinkExpirationDaysPolicy: Dropbox.TeamPoliciesDefaultLinkExpirationDaysPolicy,
            enforceLinkPasswordPolicy: Dropbox.TeamPoliciesEnforceLinkPasswordPolicy,
            groupCreationPolicy: Dropbox.TeamPoliciesGroupCreation,
            sharedFolderJoinPolicy: Dropbox.TeamPoliciesSharedFolderJoinPolicy,
            sharedFolderLinkRestrictionPolicy: Dropbox.TeamPoliciesSharedFolderBlanketLinkRestrictionPolicy,
            sharedFolderMemberPolicy: Dropbox.TeamPoliciesSharedFolderMemberPolicy,
            sharedLinkCreatePolicy: Dropbox.TeamPoliciesSharedLinkCreatePolicy,
            sharedLinkDefaultPermissionsPolicy: Dropbox.TeamPoliciesSharedLinkDefaultPermissionsPolicy
        ) {
            self.defaultLinkExpirationDaysPolicy = defaultLinkExpirationDaysPolicy
            self.enforceLinkPasswordPolicy = enforceLinkPasswordPolicy
            self.groupCreationPolicy = groupCreationPolicy
            self.sharedFolderJoinPolicy = sharedFolderJoinPolicy
            self.sharedFolderLinkRestrictionPolicy = sharedFolderLinkRestrictionPolicy
            self.sharedFolderMemberPolicy = sharedFolderMemberPolicy
            self.sharedLinkCreatePolicy = sharedLinkCreatePolicy
            self.sharedLinkDefaultPermissionsPolicy = sharedLinkDefaultPermissionsPolicy
        }
    }
}
