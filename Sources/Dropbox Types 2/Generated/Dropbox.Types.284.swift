import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsLegalHoldsExportDownloadedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsLegalHoldsExportDownloadedDetails.Tag
        public var exportName: String
        public var legalHoldId: String
        public var name: String
        public var fileName: String?
        public var part: String?

        public init(exportName: String, legalHoldId: String, name: String, fileName: String? = nil, part: String? = nil) {
            self.exportName = exportName
            self.legalHoldId = legalHoldId
            self.name = name
            self.fileName = fileName
            self.part = part
            self.tag = .legalHoldsExportDownloadedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsLegalHoldsExportDownloadedDetails.Tag, exportName: String, legalHoldId: String, name: String, fileName: String?, part: String?) {
            self.tag = tag
            self.exportName = exportName
            self.legalHoldId = legalHoldId
            self.name = name
            self.fileName = fileName
            self.part = part
        }
    }
}

extension Dropbox.TeamLogEventDetailsLegalHoldsExportDownloadedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsLegalHoldsExportDownloadedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case legalHoldsExportDownloadedDetails = "legal_holds_export_downloaded_details"
    }
}
