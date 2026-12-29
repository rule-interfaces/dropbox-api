import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsDataResidencyMigrationRequestSuccessfulDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsDataResidencyMigrationRequestSuccessfulDetails.Tag

        public init() {
            self.tag = .dataResidencyMigrationRequestSuccessfulDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsDataResidencyMigrationRequestSuccessfulDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsDataResidencyMigrationRequestSuccessfulDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsDataResidencyMigrationRequestSuccessfulDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dataResidencyMigrationRequestSuccessfulDetails = "data_residency_migration_request_successful_details"
    }
}
