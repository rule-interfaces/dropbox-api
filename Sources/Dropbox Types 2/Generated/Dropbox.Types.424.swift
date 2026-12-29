import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsProtectInternalDomainsChangedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsProtectInternalDomainsChangedDetails.Tag
        public var domainsAdded: [String]?
        public var domainsRemoved: [String]?

        public init(domainsAdded: [String]? = nil, domainsRemoved: [String]? = nil) {
            self.domainsAdded = domainsAdded
            self.domainsRemoved = domainsRemoved
            self.tag = .protectInternalDomainsChangedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsProtectInternalDomainsChangedDetails.Tag, domainsAdded: [String]?, domainsRemoved: [String]?) {
            self.tag = tag
            self.domainsAdded = domainsAdded
            self.domainsRemoved = domainsRemoved
        }
    }
}

extension Dropbox.TeamLogEventDetailsProtectInternalDomainsChangedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsProtectInternalDomainsChangedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case protectInternalDomainsChangedDetails = "protect_internal_domains_changed_details"
    }
}
