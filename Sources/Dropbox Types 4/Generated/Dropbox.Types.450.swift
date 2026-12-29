import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogProtectReportSectionOwnedExternally: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogProtectReportSectionOwnedExternally.Tag

        public init() {
            self.tag = .ownedExternally
        }

        private init(tag: Dropbox.TeamLogProtectReportSectionOwnedExternally.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogProtectReportSectionOwnedExternally.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogProtectReportSectionOwnedExternally {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ownedExternally = "owned_externally"
    }
}
