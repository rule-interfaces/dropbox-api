public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamTeamGetInfoResult: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var numLicensedUsers: UInt32
        public var numProvisionedUsers: UInt32
        public var policies: Dropbox.TeamPoliciesTeamMemberPolicies
        public var teamId: String
        public var numUsedLicenses: UInt32?

        public init(name: String, numLicensedUsers: UInt32, numProvisionedUsers: UInt32, policies: Dropbox.TeamPoliciesTeamMemberPolicies, teamId: String, numUsedLicenses: UInt32? = nil) {
            self.name = name
            self.numLicensedUsers = numLicensedUsers
            self.numProvisionedUsers = numProvisionedUsers
            self.policies = policies
            self.teamId = teamId
            self.numUsedLicenses = numUsedLicenses
        }
    }
}
