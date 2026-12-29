import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsFolderOverviewDescriptionChangedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsFolderOverviewDescriptionChangedDetails.Tag
        public var folderOverviewLocationAsset: UInt64

        public init(folderOverviewLocationAsset: UInt64) {
            self.folderOverviewLocationAsset = folderOverviewLocationAsset
            self.tag = .folderOverviewDescriptionChangedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsFolderOverviewDescriptionChangedDetails.Tag, folderOverviewLocationAsset: UInt64) {
            self.tag = tag
            self.folderOverviewLocationAsset = folderOverviewLocationAsset
        }
    }
}

extension Dropbox.TeamLogEventDetailsFolderOverviewDescriptionChangedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsFolderOverviewDescriptionChangedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case folderOverviewDescriptionChangedDetails = "folder_overview_description_changed_details"
    }
}
