public import Dropbox_Types_1
public import Dropbox_Types_7
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsersFullTeam: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var officeAddinPolicy: Dropbox.TeamPoliciesOfficeAddInPolicy
        public var sharingPolicies: Dropbox.TeamPoliciesTeamSharingPolicies
        public var topLevelContentPolicy: Dropbox.TeamPoliciesTopLevelContentPolicy

        public init(
            id: String,
            name: String,
            officeAddinPolicy: Dropbox.TeamPoliciesOfficeAddInPolicy,
            sharingPolicies: Dropbox.TeamPoliciesTeamSharingPolicies,
            topLevelContentPolicy: Dropbox.TeamPoliciesTopLevelContentPolicy
        ) {
            self.id = id
            self.name = name
            self.officeAddinPolicy = officeAddinPolicy
            self.sharingPolicies = sharingPolicies
            self.topLevelContentPolicy = topLevelContentPolicy
        }
    }
}
