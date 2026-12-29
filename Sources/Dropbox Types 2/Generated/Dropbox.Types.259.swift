import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgDataResidencyMigrationRequestSuccessful: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgDataResidencyMigrationRequestSuccessful.Tag

        public init() {
            self.tag = .dataResidencyMigrationRequestSuccessful
        }

        private init(tag: Dropbox.TeamLogEventTypeArgDataResidencyMigrationRequestSuccessful.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgDataResidencyMigrationRequestSuccessful.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgDataResidencyMigrationRequestSuccessful {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dataResidencyMigrationRequestSuccessful = "data_residency_migration_request_successful"
    }
}
