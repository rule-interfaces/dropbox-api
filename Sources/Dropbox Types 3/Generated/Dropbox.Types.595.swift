import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeDataResidencyMigrationRequestSuccessful: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeDataResidencyMigrationRequestSuccessful.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .dataResidencyMigrationRequestSuccessful
        }

        private init(tag: Dropbox.TeamLogEventTypeDataResidencyMigrationRequestSuccessful.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeDataResidencyMigrationRequestSuccessful.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeDataResidencyMigrationRequestSuccessful {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dataResidencyMigrationRequestSuccessful = "data_residency_migration_request_successful"
    }
}
