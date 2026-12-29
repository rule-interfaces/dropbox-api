public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamMembersListArg: Hashable, Sendable, JSON.Coded {
        public var includeRemoved: Bool?
        public var limit: UInt32?

        public init(includeRemoved: Bool? = nil, limit: UInt32? = nil) {
            self.includeRemoved = includeRemoved
            self.limit = limit
        }
    }
}
