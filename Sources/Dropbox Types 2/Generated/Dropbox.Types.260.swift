import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgDataResidencyMigrationRequestUnsuccessful: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgDataResidencyMigrationRequestUnsuccessful.Tag

        public init() {
            self.tag = .dataResidencyMigrationRequestUnsuccessful
        }

        private init(tag: Dropbox.TeamLogEventTypeArgDataResidencyMigrationRequestUnsuccessful.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgDataResidencyMigrationRequestUnsuccessful.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgDataResidencyMigrationRequestUnsuccessful {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dataResidencyMigrationRequestUnsuccessful = "data_residency_migration_request_unsuccessful"
    }
}
