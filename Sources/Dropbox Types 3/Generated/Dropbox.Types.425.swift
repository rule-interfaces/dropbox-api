import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeLegalHoldsExportAHold: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeLegalHoldsExportAHold.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .legalHoldsExportAHold
        }

        private init(tag: Dropbox.TeamLogEventTypeLegalHoldsExportAHold.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeLegalHoldsExportAHold.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeLegalHoldsExportAHold {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case legalHoldsExportAHold = "legal_holds_export_a_hold"
    }
}
