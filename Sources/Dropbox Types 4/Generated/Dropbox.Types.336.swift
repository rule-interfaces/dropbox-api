public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogTeamLogInfo: Hashable, Sendable, JSON.Coded {
        public var displayName: String

        public init(displayName: String) {
            self.displayName = displayName
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogRelocateAssetReferencesLogInfo: Hashable, Sendable, JSON.Coded {
        public var destAssetIndex: UInt64
        public var srcAssetIndex: UInt64

        public init(destAssetIndex: UInt64, srcAssetIndex: UInt64) {
            self.destAssetIndex = destAssetIndex
            self.srcAssetIndex = srcAssetIndex
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogFailureDetailsLogInfo: Hashable, Sendable, JSON.Coded {
        public var technicalErrorMessage: String?
        public var userFriendlyMessage: String?

        public init(technicalErrorMessage: String? = nil, userFriendlyMessage: String? = nil) {
            self.technicalErrorMessage = technicalErrorMessage
            self.userFriendlyMessage = userFriendlyMessage
        }
    }
}
