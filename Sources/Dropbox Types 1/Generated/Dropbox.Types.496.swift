import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAdminAlertCategoryEnumMalwareSharing: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAdminAlertCategoryEnumMalwareSharing.Tag

        public init() {
            self.tag = .malwareSharing
        }

        private init(tag: Dropbox.TeamLogAdminAlertCategoryEnumMalwareSharing.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogAdminAlertCategoryEnumMalwareSharing.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAdminAlertCategoryEnumMalwareSharing {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case malwareSharing = "malware_sharing"
    }
}
