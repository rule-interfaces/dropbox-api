import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsLegalHoldsExportAHoldDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsLegalHoldsExportAHoldDetails.Tag
        public var legalHoldId: String
        public var name: String
        public var exportName: String?

        public init(legalHoldId: String, name: String, exportName: String? = nil) {
            self.legalHoldId = legalHoldId
            self.name = name
            self.exportName = exportName
            self.tag = .legalHoldsExportAHoldDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsLegalHoldsExportAHoldDetails.Tag, legalHoldId: String, name: String, exportName: String?) {
            self.tag = tag
            self.legalHoldId = legalHoldId
            self.name = name
            self.exportName = exportName
        }
    }
}

extension Dropbox.TeamLogEventDetailsLegalHoldsExportAHoldDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsLegalHoldsExportAHoldDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case legalHoldsExportAHoldDetails = "legal_holds_export_a_hold_details"
    }
}
