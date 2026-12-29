import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeDataResidencyMigrationRequestUnsuccessful: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeDataResidencyMigrationRequestUnsuccessful.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .dataResidencyMigrationRequestUnsuccessful
        }

        private init(tag: Dropbox.TeamLogEventTypeDataResidencyMigrationRequestUnsuccessful.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeDataResidencyMigrationRequestUnsuccessful.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeDataResidencyMigrationRequestUnsuccessful {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dataResidencyMigrationRequestUnsuccessful = "data_residency_migration_request_unsuccessful"
    }
}
