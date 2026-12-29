import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAdminAlertCategoryEnumMassiveFileOperation: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAdminAlertCategoryEnumMassiveFileOperation.Tag

        public init() {
            self.tag = .massiveFileOperation
        }

        private init(tag: Dropbox.TeamLogAdminAlertCategoryEnumMassiveFileOperation.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogAdminAlertCategoryEnumMassiveFileOperation.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAdminAlertCategoryEnumMassiveFileOperation {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case massiveFileOperation = "massive_file_operation"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAdminAlertCategoryEnumNa: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAdminAlertCategoryEnumNa.Tag

        public init() {
            self.tag = .na
        }

        private init(tag: Dropbox.TeamLogAdminAlertCategoryEnumNa.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogAdminAlertCategoryEnumNa.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAdminAlertCategoryEnumNa {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case na
    }
}
