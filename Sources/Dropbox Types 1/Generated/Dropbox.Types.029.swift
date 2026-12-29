public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesExportInfo: Hashable, Sendable, JSON.Coded {
        public var exportAs: String?
        public var exportOptions: [String]?

        public init(exportAs: String? = nil, exportOptions: [String]? = nil) {
            self.exportAs = exportAs
            self.exportOptions = exportOptions
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesFileLockMetadata: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var isLockholder: Bool?
        public var lockholderAccountId: String?
        public var lockholderName: String?

        public init(created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, isLockholder: Bool? = nil, lockholderAccountId: String? = nil, lockholderName: String? = nil) {
            self.created = created
            self.isLockholder = isLockholder
            self.lockholderAccountId = lockholderAccountId
            self.lockholderName = lockholderName
        }
    }
}
