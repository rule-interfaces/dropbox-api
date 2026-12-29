public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogMalwareExclusionState: Hashable, Sendable, JSON.Coded {
        public var excludedFileHashesCount: Int64
        public var filePathFromLastExclusion: String?
        public var filePathFromLastInclusion: String?

        public init(excludedFileHashesCount: Int64, filePathFromLastExclusion: String? = nil, filePathFromLastInclusion: String? = nil) {
            self.excludedFileHashesCount = excludedFileHashesCount
            self.filePathFromLastExclusion = filePathFromLastExclusion
            self.filePathFromLastInclusion = filePathFromLastInclusion
        }
    }
}
