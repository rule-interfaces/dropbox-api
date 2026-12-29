public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamTeamMemberInfo: Hashable, Sendable, JSON.Coded {
        public var profile: Dropbox.TeamTeamMemberProfile
        public var role: Dropbox.TeamAdminTier

        public init(profile: Dropbox.TeamTeamMemberProfile, role: Dropbox.TeamAdminTier) {
            self.profile = profile
            self.role = role
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamTeamMemberInfoV2Result: Hashable, Sendable, JSON.Coded {
        public var memberInfo: Dropbox.TeamTeamMemberInfoV2

        public init(memberInfo: Dropbox.TeamTeamMemberInfoV2) {
            self.memberInfo = memberInfo
        }
    }
}
