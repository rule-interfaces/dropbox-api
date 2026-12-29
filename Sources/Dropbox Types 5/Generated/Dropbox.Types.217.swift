import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsAddonAssignedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsAddonAssignedDetails.Tag
        public var addonName: Dropbox.TeamLogAddonLogInfo
        public var userName: Dropbox.TeamLogUserNameLogInfo

        public init(addonName: Dropbox.TeamLogAddonLogInfo, userName: Dropbox.TeamLogUserNameLogInfo) {
            self.addonName = addonName
            self.userName = userName
            self.tag = .addonAssignedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsAddonAssignedDetails.Tag, addonName: Dropbox.TeamLogAddonLogInfo, userName: Dropbox.TeamLogUserNameLogInfo) {
            self.tag = tag
            self.addonName = addonName
            self.userName = userName
        }
    }
}

extension Dropbox.TeamLogEventDetailsAddonAssignedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsAddonAssignedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case addonAssignedDetails = "addon_assigned_details"
    }
}
