public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogFileRequestDetails: Hashable, Sendable, JSON.Coded {
        public var assetIndex: UInt64
        public var deadline: Dropbox.TeamLogFileRequestDeadline?
        public var hasPassword: Bool?

        public init(assetIndex: UInt64, deadline: Dropbox.TeamLogFileRequestDeadline? = nil, hasPassword: Bool? = nil) {
            self.assetIndex = assetIndex
            self.deadline = deadline
            self.hasPassword = hasPassword
        }
    }
}
