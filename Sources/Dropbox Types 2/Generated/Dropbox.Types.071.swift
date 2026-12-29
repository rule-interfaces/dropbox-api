import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgLegalHoldsReleaseAHold: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgLegalHoldsReleaseAHold.Tag

        public init() {
            self.tag = .legalHoldsReleaseAHold
        }

        private init(tag: Dropbox.TeamLogEventTypeArgLegalHoldsReleaseAHold.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgLegalHoldsReleaseAHold.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgLegalHoldsReleaseAHold {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case legalHoldsReleaseAHold = "legal_holds_release_a_hold"
    }
}
