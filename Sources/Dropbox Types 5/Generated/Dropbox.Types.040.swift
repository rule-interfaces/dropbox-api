public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamTeamFolderListArg: Hashable, Sendable, JSON.Coded {
        public var limit: UInt32?

        public init(limit: UInt32? = nil) {
            self.limit = limit
        }
    }
}
