public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamTeamMemberRole: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var name: String
        public var roleId: String

        public init(description: String, name: String, roleId: String) {
            self.description = description
            self.name = name
            self.roleId = roleId
        }
    }
}
