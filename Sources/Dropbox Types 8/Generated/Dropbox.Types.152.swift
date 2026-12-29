import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsersSpaceAllocationTeam: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.UsersSpaceAllocationTeam.Tag
        public var allocated: UInt64
        public var used: UInt64
        public var userWithinTeamSpaceAllocated: UInt64
        public var userWithinTeamSpaceLimitType: Dropbox.TeamCommonMemberSpaceLimitType
        public var userWithinTeamSpaceUsedCached: UInt64

        public init(
            allocated: UInt64,
            used: UInt64,
            userWithinTeamSpaceAllocated: UInt64,
            userWithinTeamSpaceLimitType: Dropbox.TeamCommonMemberSpaceLimitType,
            userWithinTeamSpaceUsedCached: UInt64
        ) {
            self.allocated = allocated
            self.used = used
            self.userWithinTeamSpaceAllocated = userWithinTeamSpaceAllocated
            self.userWithinTeamSpaceLimitType = userWithinTeamSpaceLimitType
            self.userWithinTeamSpaceUsedCached = userWithinTeamSpaceUsedCached
            self.tag = .team
        }

        private init(
            tag: Dropbox.UsersSpaceAllocationTeam.Tag,
            allocated: UInt64,
            used: UInt64,
            userWithinTeamSpaceAllocated: UInt64,
            userWithinTeamSpaceLimitType: Dropbox.TeamCommonMemberSpaceLimitType,
            userWithinTeamSpaceUsedCached: UInt64
        ) {
            self.tag = tag
            self.allocated = allocated
            self.used = used
            self.userWithinTeamSpaceAllocated = userWithinTeamSpaceAllocated
            self.userWithinTeamSpaceLimitType = userWithinTeamSpaceLimitType
            self.userWithinTeamSpaceUsedCached = userWithinTeamSpaceUsedCached
        }
    }
}

extension Dropbox.UsersSpaceAllocationTeam.Tag {
    public var description: String { rawValue }
}

extension Dropbox.UsersSpaceAllocationTeam {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case team
    }
}
