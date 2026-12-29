public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsersSpaceUsage: Hashable, Sendable, JSON.Coded {
        public var allocation: Dropbox.UsersSpaceAllocation
        public var used: UInt64

        public init(allocation: Dropbox.UsersSpaceAllocation, used: UInt64) {
            self.allocation = allocation
            self.used = used
        }
    }
}
