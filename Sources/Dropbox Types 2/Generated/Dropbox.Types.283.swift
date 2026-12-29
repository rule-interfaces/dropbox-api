import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsLegalHoldsExportCancelledDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsLegalHoldsExportCancelledDetails.Tag
        public var exportName: String
        public var legalHoldId: String
        public var name: String

        public init(exportName: String, legalHoldId: String, name: String) {
            self.exportName = exportName
            self.legalHoldId = legalHoldId
            self.name = name
            self.tag = .legalHoldsExportCancelledDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsLegalHoldsExportCancelledDetails.Tag, exportName: String, legalHoldId: String, name: String) {
            self.tag = tag
            self.exportName = exportName
            self.legalHoldId = legalHoldId
            self.name = name
        }
    }
}

extension Dropbox.TeamLogEventDetailsLegalHoldsExportCancelledDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsLegalHoldsExportCancelledDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case legalHoldsExportCancelledDetails = "legal_holds_export_cancelled_details"
    }
}
