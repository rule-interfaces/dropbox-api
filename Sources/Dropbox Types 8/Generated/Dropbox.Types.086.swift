public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamGroupMemberInfo: Hashable, Sendable, JSON.Coded {
        public var accessType: Dropbox.TeamGroupAccessType
        public var profile: Dropbox.TeamMemberProfile

        public init(accessType: Dropbox.TeamGroupAccessType, profile: Dropbox.TeamMemberProfile) {
            self.accessType = accessType
            self.profile = profile
        }
    }
}
