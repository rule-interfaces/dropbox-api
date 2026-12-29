public import Dropbox_Types_1
public import Dropbox_Types_7
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamPoliciesTeamMemberPolicies: Hashable, Sendable, JSON.Coded {
        public var emmState: Dropbox.TeamPoliciesEmmState
        public var officeAddin: Dropbox.TeamPoliciesOfficeAddInPolicy
        public var sharing: Dropbox.TeamPoliciesTeamSharingPolicies
        public var suggestMembersPolicy: Dropbox.TeamPoliciesSuggestMembersPolicy
        public var topLevelContentPolicy: Dropbox.TeamPoliciesTopLevelContentPolicy

        public init(
            emmState: Dropbox.TeamPoliciesEmmState,
            officeAddin: Dropbox.TeamPoliciesOfficeAddInPolicy,
            sharing: Dropbox.TeamPoliciesTeamSharingPolicies,
            suggestMembersPolicy: Dropbox.TeamPoliciesSuggestMembersPolicy,
            topLevelContentPolicy: Dropbox.TeamPoliciesTopLevelContentPolicy
        ) {
            self.emmState = emmState
            self.officeAddin = officeAddin
            self.sharing = sharing
            self.suggestMembersPolicy = suggestMembersPolicy
            self.topLevelContentPolicy = topLevelContentPolicy
        }
    }
}
