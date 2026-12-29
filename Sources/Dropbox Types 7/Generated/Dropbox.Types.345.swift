public import Dropbox_Types_1
public import Dropbox_Types_4
public import JSON

extension Dropbox {
    public enum TeamLogProtectReportMetric: Hashable, Sendable, JSON.Coded {
        indirect case externalModifiedOver1Year(Dropbox.TeamLogProtectReportMetricExternalModifiedOver1Year)
        indirect case externalModifiedOver1YearCompany(Dropbox.TeamLogProtectReportMetricExternalModifiedOver1YearCompany)
        indirect case externalModifiedOver1YearOutside(Dropbox.TeamLogProtectReportMetricExternalModifiedOver1YearOutside)
        indirect case externalModifiedOver1YearPersonal(Dropbox.TeamLogProtectReportMetricExternalModifiedOver1YearPersonal)
        indirect case externalModifiedOver1YearPublic(Dropbox.TeamLogProtectReportMetricExternalModifiedOver1YearPublic)
        indirect case externalModifiedOver2Years(Dropbox.TeamLogProtectReportMetricExternalModifiedOver2Years)
        indirect case externalModifiedOver2YearsCompany(Dropbox.TeamLogProtectReportMetricExternalModifiedOver2YearsCompany)
        indirect case externalModifiedOver2YearsOutside(Dropbox.TeamLogProtectReportMetricExternalModifiedOver2YearsOutside)
        indirect case externalModifiedOver2YearsPersonal(Dropbox.TeamLogProtectReportMetricExternalModifiedOver2YearsPersonal)
        indirect case externalModifiedOver2YearsPublic(Dropbox.TeamLogProtectReportMetricExternalModifiedOver2YearsPublic)
        indirect case externalModifiedOver3Years(Dropbox.TeamLogProtectReportMetricExternalModifiedOver3Years)
        indirect case externalModifiedOver3YearsCompany(Dropbox.TeamLogProtectReportMetricExternalModifiedOver3YearsCompany)
        indirect case externalModifiedOver3YearsOutside(Dropbox.TeamLogProtectReportMetricExternalModifiedOver3YearsOutside)
        indirect case externalModifiedOver3YearsPersonal(Dropbox.TeamLogProtectReportMetricExternalModifiedOver3YearsPersonal)
        indirect case externalModifiedOver3YearsPublic(Dropbox.TeamLogProtectReportMetricExternalModifiedOver3YearsPublic)
        indirect case externalModifiedOver5Years(Dropbox.TeamLogProtectReportMetricExternalModifiedOver5Years)
        indirect case externalModifiedOver5YearsCompany(Dropbox.TeamLogProtectReportMetricExternalModifiedOver5YearsCompany)
        indirect case externalModifiedOver5YearsOutside(Dropbox.TeamLogProtectReportMetricExternalModifiedOver5YearsOutside)
        indirect case externalModifiedOver5YearsPersonal(Dropbox.TeamLogProtectReportMetricExternalModifiedOver5YearsPersonal)
        indirect case externalModifiedOver5YearsPublic(Dropbox.TeamLogProtectReportMetricExternalModifiedOver5YearsPublic)
        indirect case foldersCompany(Dropbox.TeamLogProtectReportMetricFoldersCompany)
        indirect case foldersInternal(Dropbox.TeamLogProtectReportMetricFoldersInternal)
        indirect case foldersOutside(Dropbox.TeamLogProtectReportMetricFoldersOutside)
        indirect case foldersPersonal(Dropbox.TeamLogProtectReportMetricFoldersPersonal)
        indirect case foldersPublic(Dropbox.TeamLogProtectReportMetricFoldersPublic)
        indirect case internalModifiedOver1Year(Dropbox.TeamLogProtectReportMetricInternalModifiedOver1Year)
        indirect case internalModifiedOver1YearCompany(Dropbox.TeamLogProtectReportMetricInternalModifiedOver1YearCompany)
        indirect case internalModifiedOver1YearOutside(Dropbox.TeamLogProtectReportMetricInternalModifiedOver1YearOutside)
        indirect case internalModifiedOver1YearPersonal(Dropbox.TeamLogProtectReportMetricInternalModifiedOver1YearPersonal)
        indirect case internalModifiedOver1YearPublic(Dropbox.TeamLogProtectReportMetricInternalModifiedOver1YearPublic)
        indirect case internalModifiedOver2Years(Dropbox.TeamLogProtectReportMetricInternalModifiedOver2Years)
        indirect case internalModifiedOver2YearsCompany(Dropbox.TeamLogProtectReportMetricInternalModifiedOver2YearsCompany)
        indirect case internalModifiedOver2YearsOutside(Dropbox.TeamLogProtectReportMetricInternalModifiedOver2YearsOutside)
        indirect case internalModifiedOver2YearsPersonal(Dropbox.TeamLogProtectReportMetricInternalModifiedOver2YearsPersonal)
        indirect case internalModifiedOver2YearsPublic(Dropbox.TeamLogProtectReportMetricInternalModifiedOver2YearsPublic)
        indirect case internalModifiedOver3Years(Dropbox.TeamLogProtectReportMetricInternalModifiedOver3Years)
        indirect case internalModifiedOver3YearsCompany(Dropbox.TeamLogProtectReportMetricInternalModifiedOver3YearsCompany)
        indirect case internalModifiedOver3YearsOutside(Dropbox.TeamLogProtectReportMetricInternalModifiedOver3YearsOutside)
        indirect case internalModifiedOver3YearsPersonal(Dropbox.TeamLogProtectReportMetricInternalModifiedOver3YearsPersonal)
        indirect case internalModifiedOver3YearsPublic(Dropbox.TeamLogProtectReportMetricInternalModifiedOver3YearsPublic)
        indirect case internalModifiedOver5Years(Dropbox.TeamLogProtectReportMetricInternalModifiedOver5Years)
        indirect case internalModifiedOver5YearsCompany(Dropbox.TeamLogProtectReportMetricInternalModifiedOver5YearsCompany)
        indirect case internalModifiedOver5YearsOutside(Dropbox.TeamLogProtectReportMetricInternalModifiedOver5YearsOutside)
        indirect case internalModifiedOver5YearsPersonal(Dropbox.TeamLogProtectReportMetricInternalModifiedOver5YearsPersonal)
        indirect case internalModifiedOver5YearsPublic(Dropbox.TeamLogProtectReportMetricInternalModifiedOver5YearsPublic)
        indirect case itemsAll(Dropbox.TeamLogProtectReportMetricItemsAll)
        indirect case itemsCompanyAccess(Dropbox.TeamLogProtectReportMetricItemsCompanyAccess)
        indirect case itemsInternallyOwned(Dropbox.TeamLogProtectReportMetricItemsInternallyOwned)
        indirect case itemsModifiedOver1Year(Dropbox.TeamLogProtectReportMetricItemsModifiedOver1Year)
        indirect case itemsModifiedOver3Years(Dropbox.TeamLogProtectReportMetricItemsModifiedOver3Years)
        indirect case itemsOutsideAccess(Dropbox.TeamLogProtectReportMetricItemsOutsideAccess)
        indirect case itemsPersonalAccess(Dropbox.TeamLogProtectReportMetricItemsPersonalAccess)
        indirect case itemsPublicLinks(Dropbox.TeamLogProtectReportMetricItemsPublicLinks)
        indirect case otherFolders(Dropbox.TeamLogProtectReportMetricOtherFolders)
        indirect case otherSharedDrives(Dropbox.TeamLogProtectReportMetricOtherSharedDrives)
        indirect case sharedDrivesInternal(Dropbox.TeamLogProtectReportMetricSharedDrivesInternal)
        indirect case sharedDrivesOutside(Dropbox.TeamLogProtectReportMetricSharedDrivesOutside)
        indirect case sharedDrivesPersonal(Dropbox.TeamLogProtectReportMetricSharedDrivesPersonal)
        case other(JSON)
    }
}

extension Dropbox.TeamLogProtectReportMetric {
    public static var coder: Dropbox.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json[".tag"] == .string("external_modified_over_1_year") {
                    return .externalModifiedOver1Year(try Dropbox.TeamLogProtectReportMetricExternalModifiedOver1Year.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("external_modified_over_1_year_company") {
                    return .externalModifiedOver1YearCompany(try Dropbox.TeamLogProtectReportMetricExternalModifiedOver1YearCompany.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("external_modified_over_1_year_outside") {
                    return .externalModifiedOver1YearOutside(try Dropbox.TeamLogProtectReportMetricExternalModifiedOver1YearOutside.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("external_modified_over_1_year_personal") {
                    return .externalModifiedOver1YearPersonal(try Dropbox.TeamLogProtectReportMetricExternalModifiedOver1YearPersonal.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("external_modified_over_1_year_public") {
                    return .externalModifiedOver1YearPublic(try Dropbox.TeamLogProtectReportMetricExternalModifiedOver1YearPublic.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("external_modified_over_2_years") {
                    return .externalModifiedOver2Years(try Dropbox.TeamLogProtectReportMetricExternalModifiedOver2Years.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("external_modified_over_2_years_company") {
                    return .externalModifiedOver2YearsCompany(try Dropbox.TeamLogProtectReportMetricExternalModifiedOver2YearsCompany.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("external_modified_over_2_years_outside") {
                    return .externalModifiedOver2YearsOutside(try Dropbox.TeamLogProtectReportMetricExternalModifiedOver2YearsOutside.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("external_modified_over_2_years_personal") {
                    return .externalModifiedOver2YearsPersonal(try Dropbox.TeamLogProtectReportMetricExternalModifiedOver2YearsPersonal.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("external_modified_over_2_years_public") {
                    return .externalModifiedOver2YearsPublic(try Dropbox.TeamLogProtectReportMetricExternalModifiedOver2YearsPublic.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("external_modified_over_3_years") {
                    return .externalModifiedOver3Years(try Dropbox.TeamLogProtectReportMetricExternalModifiedOver3Years.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("external_modified_over_3_years_company") {
                    return .externalModifiedOver3YearsCompany(try Dropbox.TeamLogProtectReportMetricExternalModifiedOver3YearsCompany.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("external_modified_over_3_years_outside") {
                    return .externalModifiedOver3YearsOutside(try Dropbox.TeamLogProtectReportMetricExternalModifiedOver3YearsOutside.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("external_modified_over_3_years_personal") {
                    return .externalModifiedOver3YearsPersonal(try Dropbox.TeamLogProtectReportMetricExternalModifiedOver3YearsPersonal.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("external_modified_over_3_years_public") {
                    return .externalModifiedOver3YearsPublic(try Dropbox.TeamLogProtectReportMetricExternalModifiedOver3YearsPublic.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("external_modified_over_5_years") {
                    return .externalModifiedOver5Years(try Dropbox.TeamLogProtectReportMetricExternalModifiedOver5Years.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("external_modified_over_5_years_company") {
                    return .externalModifiedOver5YearsCompany(try Dropbox.TeamLogProtectReportMetricExternalModifiedOver5YearsCompany.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("external_modified_over_5_years_outside") {
                    return .externalModifiedOver5YearsOutside(try Dropbox.TeamLogProtectReportMetricExternalModifiedOver5YearsOutside.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("external_modified_over_5_years_personal") {
                    return .externalModifiedOver5YearsPersonal(try Dropbox.TeamLogProtectReportMetricExternalModifiedOver5YearsPersonal.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("external_modified_over_5_years_public") {
                    return .externalModifiedOver5YearsPublic(try Dropbox.TeamLogProtectReportMetricExternalModifiedOver5YearsPublic.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("folders_company") { return .foldersCompany(try Dropbox.TeamLogProtectReportMetricFoldersCompany.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("folders_internal") { return .foldersInternal(try Dropbox.TeamLogProtectReportMetricFoldersInternal.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("folders_outside") { return .foldersOutside(try Dropbox.TeamLogProtectReportMetricFoldersOutside.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("folders_personal") { return .foldersPersonal(try Dropbox.TeamLogProtectReportMetricFoldersPersonal.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("folders_public") { return .foldersPublic(try Dropbox.TeamLogProtectReportMetricFoldersPublic.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("internal_modified_over_1_year") {
                    return .internalModifiedOver1Year(try Dropbox.TeamLogProtectReportMetricInternalModifiedOver1Year.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("internal_modified_over_1_year_company") {
                    return .internalModifiedOver1YearCompany(try Dropbox.TeamLogProtectReportMetricInternalModifiedOver1YearCompany.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("internal_modified_over_1_year_outside") {
                    return .internalModifiedOver1YearOutside(try Dropbox.TeamLogProtectReportMetricInternalModifiedOver1YearOutside.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("internal_modified_over_1_year_personal") {
                    return .internalModifiedOver1YearPersonal(try Dropbox.TeamLogProtectReportMetricInternalModifiedOver1YearPersonal.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("internal_modified_over_1_year_public") {
                    return .internalModifiedOver1YearPublic(try Dropbox.TeamLogProtectReportMetricInternalModifiedOver1YearPublic.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("internal_modified_over_2_years") {
                    return .internalModifiedOver2Years(try Dropbox.TeamLogProtectReportMetricInternalModifiedOver2Years.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("internal_modified_over_2_years_company") {
                    return .internalModifiedOver2YearsCompany(try Dropbox.TeamLogProtectReportMetricInternalModifiedOver2YearsCompany.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("internal_modified_over_2_years_outside") {
                    return .internalModifiedOver2YearsOutside(try Dropbox.TeamLogProtectReportMetricInternalModifiedOver2YearsOutside.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("internal_modified_over_2_years_personal") {
                    return .internalModifiedOver2YearsPersonal(try Dropbox.TeamLogProtectReportMetricInternalModifiedOver2YearsPersonal.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("internal_modified_over_2_years_public") {
                    return .internalModifiedOver2YearsPublic(try Dropbox.TeamLogProtectReportMetricInternalModifiedOver2YearsPublic.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("internal_modified_over_3_years") {
                    return .internalModifiedOver3Years(try Dropbox.TeamLogProtectReportMetricInternalModifiedOver3Years.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("internal_modified_over_3_years_company") {
                    return .internalModifiedOver3YearsCompany(try Dropbox.TeamLogProtectReportMetricInternalModifiedOver3YearsCompany.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("internal_modified_over_3_years_outside") {
                    return .internalModifiedOver3YearsOutside(try Dropbox.TeamLogProtectReportMetricInternalModifiedOver3YearsOutside.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("internal_modified_over_3_years_personal") {
                    return .internalModifiedOver3YearsPersonal(try Dropbox.TeamLogProtectReportMetricInternalModifiedOver3YearsPersonal.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("internal_modified_over_3_years_public") {
                    return .internalModifiedOver3YearsPublic(try Dropbox.TeamLogProtectReportMetricInternalModifiedOver3YearsPublic.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("internal_modified_over_5_years") {
                    return .internalModifiedOver5Years(try Dropbox.TeamLogProtectReportMetricInternalModifiedOver5Years.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("internal_modified_over_5_years_company") {
                    return .internalModifiedOver5YearsCompany(try Dropbox.TeamLogProtectReportMetricInternalModifiedOver5YearsCompany.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("internal_modified_over_5_years_outside") {
                    return .internalModifiedOver5YearsOutside(try Dropbox.TeamLogProtectReportMetricInternalModifiedOver5YearsOutside.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("internal_modified_over_5_years_personal") {
                    return .internalModifiedOver5YearsPersonal(try Dropbox.TeamLogProtectReportMetricInternalModifiedOver5YearsPersonal.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("internal_modified_over_5_years_public") {
                    return .internalModifiedOver5YearsPublic(try Dropbox.TeamLogProtectReportMetricInternalModifiedOver5YearsPublic.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("items_all") { return .itemsAll(try Dropbox.TeamLogProtectReportMetricItemsAll.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("items_company_access") { return .itemsCompanyAccess(try Dropbox.TeamLogProtectReportMetricItemsCompanyAccess.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("items_internally_owned") {
                    return .itemsInternallyOwned(try Dropbox.TeamLogProtectReportMetricItemsInternallyOwned.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("items_modified_over_1_year") {
                    return .itemsModifiedOver1Year(try Dropbox.TeamLogProtectReportMetricItemsModifiedOver1Year.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("items_modified_over_3_years") {
                    return .itemsModifiedOver3Years(try Dropbox.TeamLogProtectReportMetricItemsModifiedOver3Years.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("items_outside_access") { return .itemsOutsideAccess(try Dropbox.TeamLogProtectReportMetricItemsOutsideAccess.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("items_personal_access") { return .itemsPersonalAccess(try Dropbox.TeamLogProtectReportMetricItemsPersonalAccess.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("items_public_links") { return .itemsPublicLinks(try Dropbox.TeamLogProtectReportMetricItemsPublicLinks.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("other_folders") { return .otherFolders(try Dropbox.TeamLogProtectReportMetricOtherFolders.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("other_shared_drives") { return .otherSharedDrives(try Dropbox.TeamLogProtectReportMetricOtherSharedDrives.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("shared_drives_internal") {
                    return .sharedDrivesInternal(try Dropbox.TeamLogProtectReportMetricSharedDrivesInternal.coder.parse(json: json))
                }
                if json.isObject && json[".tag"] == .string("shared_drives_outside") { return .sharedDrivesOutside(try Dropbox.TeamLogProtectReportMetricSharedDrivesOutside.coder.parse(json: json)) }
                if json.isObject && json[".tag"] == .string("shared_drives_personal") {
                    return .sharedDrivesPersonal(try Dropbox.TeamLogProtectReportMetricSharedDrivesPersonal.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .externalModifiedOver1Year(let value): try Dropbox.TeamLogProtectReportMetricExternalModifiedOver1Year.coder.json(value)
                case .externalModifiedOver1YearCompany(let value): try Dropbox.TeamLogProtectReportMetricExternalModifiedOver1YearCompany.coder.json(value)
                case .externalModifiedOver1YearOutside(let value): try Dropbox.TeamLogProtectReportMetricExternalModifiedOver1YearOutside.coder.json(value)
                case .externalModifiedOver1YearPersonal(let value): try Dropbox.TeamLogProtectReportMetricExternalModifiedOver1YearPersonal.coder.json(value)
                case .externalModifiedOver1YearPublic(let value): try Dropbox.TeamLogProtectReportMetricExternalModifiedOver1YearPublic.coder.json(value)
                case .externalModifiedOver2Years(let value): try Dropbox.TeamLogProtectReportMetricExternalModifiedOver2Years.coder.json(value)
                case .externalModifiedOver2YearsCompany(let value): try Dropbox.TeamLogProtectReportMetricExternalModifiedOver2YearsCompany.coder.json(value)
                case .externalModifiedOver2YearsOutside(let value): try Dropbox.TeamLogProtectReportMetricExternalModifiedOver2YearsOutside.coder.json(value)
                case .externalModifiedOver2YearsPersonal(let value): try Dropbox.TeamLogProtectReportMetricExternalModifiedOver2YearsPersonal.coder.json(value)
                case .externalModifiedOver2YearsPublic(let value): try Dropbox.TeamLogProtectReportMetricExternalModifiedOver2YearsPublic.coder.json(value)
                case .externalModifiedOver3Years(let value): try Dropbox.TeamLogProtectReportMetricExternalModifiedOver3Years.coder.json(value)
                case .externalModifiedOver3YearsCompany(let value): try Dropbox.TeamLogProtectReportMetricExternalModifiedOver3YearsCompany.coder.json(value)
                case .externalModifiedOver3YearsOutside(let value): try Dropbox.TeamLogProtectReportMetricExternalModifiedOver3YearsOutside.coder.json(value)
                case .externalModifiedOver3YearsPersonal(let value): try Dropbox.TeamLogProtectReportMetricExternalModifiedOver3YearsPersonal.coder.json(value)
                case .externalModifiedOver3YearsPublic(let value): try Dropbox.TeamLogProtectReportMetricExternalModifiedOver3YearsPublic.coder.json(value)
                case .externalModifiedOver5Years(let value): try Dropbox.TeamLogProtectReportMetricExternalModifiedOver5Years.coder.json(value)
                case .externalModifiedOver5YearsCompany(let value): try Dropbox.TeamLogProtectReportMetricExternalModifiedOver5YearsCompany.coder.json(value)
                case .externalModifiedOver5YearsOutside(let value): try Dropbox.TeamLogProtectReportMetricExternalModifiedOver5YearsOutside.coder.json(value)
                case .externalModifiedOver5YearsPersonal(let value): try Dropbox.TeamLogProtectReportMetricExternalModifiedOver5YearsPersonal.coder.json(value)
                case .externalModifiedOver5YearsPublic(let value): try Dropbox.TeamLogProtectReportMetricExternalModifiedOver5YearsPublic.coder.json(value)
                case .foldersCompany(let value): try Dropbox.TeamLogProtectReportMetricFoldersCompany.coder.json(value)
                case .foldersInternal(let value): try Dropbox.TeamLogProtectReportMetricFoldersInternal.coder.json(value)
                case .foldersOutside(let value): try Dropbox.TeamLogProtectReportMetricFoldersOutside.coder.json(value)
                case .foldersPersonal(let value): try Dropbox.TeamLogProtectReportMetricFoldersPersonal.coder.json(value)
                case .foldersPublic(let value): try Dropbox.TeamLogProtectReportMetricFoldersPublic.coder.json(value)
                case .internalModifiedOver1Year(let value): try Dropbox.TeamLogProtectReportMetricInternalModifiedOver1Year.coder.json(value)
                case .internalModifiedOver1YearCompany(let value): try Dropbox.TeamLogProtectReportMetricInternalModifiedOver1YearCompany.coder.json(value)
                case .internalModifiedOver1YearOutside(let value): try Dropbox.TeamLogProtectReportMetricInternalModifiedOver1YearOutside.coder.json(value)
                case .internalModifiedOver1YearPersonal(let value): try Dropbox.TeamLogProtectReportMetricInternalModifiedOver1YearPersonal.coder.json(value)
                case .internalModifiedOver1YearPublic(let value): try Dropbox.TeamLogProtectReportMetricInternalModifiedOver1YearPublic.coder.json(value)
                case .internalModifiedOver2Years(let value): try Dropbox.TeamLogProtectReportMetricInternalModifiedOver2Years.coder.json(value)
                case .internalModifiedOver2YearsCompany(let value): try Dropbox.TeamLogProtectReportMetricInternalModifiedOver2YearsCompany.coder.json(value)
                case .internalModifiedOver2YearsOutside(let value): try Dropbox.TeamLogProtectReportMetricInternalModifiedOver2YearsOutside.coder.json(value)
                case .internalModifiedOver2YearsPersonal(let value): try Dropbox.TeamLogProtectReportMetricInternalModifiedOver2YearsPersonal.coder.json(value)
                case .internalModifiedOver2YearsPublic(let value): try Dropbox.TeamLogProtectReportMetricInternalModifiedOver2YearsPublic.coder.json(value)
                case .internalModifiedOver3Years(let value): try Dropbox.TeamLogProtectReportMetricInternalModifiedOver3Years.coder.json(value)
                case .internalModifiedOver3YearsCompany(let value): try Dropbox.TeamLogProtectReportMetricInternalModifiedOver3YearsCompany.coder.json(value)
                case .internalModifiedOver3YearsOutside(let value): try Dropbox.TeamLogProtectReportMetricInternalModifiedOver3YearsOutside.coder.json(value)
                case .internalModifiedOver3YearsPersonal(let value): try Dropbox.TeamLogProtectReportMetricInternalModifiedOver3YearsPersonal.coder.json(value)
                case .internalModifiedOver3YearsPublic(let value): try Dropbox.TeamLogProtectReportMetricInternalModifiedOver3YearsPublic.coder.json(value)
                case .internalModifiedOver5Years(let value): try Dropbox.TeamLogProtectReportMetricInternalModifiedOver5Years.coder.json(value)
                case .internalModifiedOver5YearsCompany(let value): try Dropbox.TeamLogProtectReportMetricInternalModifiedOver5YearsCompany.coder.json(value)
                case .internalModifiedOver5YearsOutside(let value): try Dropbox.TeamLogProtectReportMetricInternalModifiedOver5YearsOutside.coder.json(value)
                case .internalModifiedOver5YearsPersonal(let value): try Dropbox.TeamLogProtectReportMetricInternalModifiedOver5YearsPersonal.coder.json(value)
                case .internalModifiedOver5YearsPublic(let value): try Dropbox.TeamLogProtectReportMetricInternalModifiedOver5YearsPublic.coder.json(value)
                case .itemsAll(let value): try Dropbox.TeamLogProtectReportMetricItemsAll.coder.json(value)
                case .itemsCompanyAccess(let value): try Dropbox.TeamLogProtectReportMetricItemsCompanyAccess.coder.json(value)
                case .itemsInternallyOwned(let value): try Dropbox.TeamLogProtectReportMetricItemsInternallyOwned.coder.json(value)
                case .itemsModifiedOver1Year(let value): try Dropbox.TeamLogProtectReportMetricItemsModifiedOver1Year.coder.json(value)
                case .itemsModifiedOver3Years(let value): try Dropbox.TeamLogProtectReportMetricItemsModifiedOver3Years.coder.json(value)
                case .itemsOutsideAccess(let value): try Dropbox.TeamLogProtectReportMetricItemsOutsideAccess.coder.json(value)
                case .itemsPersonalAccess(let value): try Dropbox.TeamLogProtectReportMetricItemsPersonalAccess.coder.json(value)
                case .itemsPublicLinks(let value): try Dropbox.TeamLogProtectReportMetricItemsPublicLinks.coder.json(value)
                case .otherFolders(let value): try Dropbox.TeamLogProtectReportMetricOtherFolders.coder.json(value)
                case .otherSharedDrives(let value): try Dropbox.TeamLogProtectReportMetricOtherSharedDrives.coder.json(value)
                case .sharedDrivesInternal(let value): try Dropbox.TeamLogProtectReportMetricSharedDrivesInternal.coder.json(value)
                case .sharedDrivesOutside(let value): try Dropbox.TeamLogProtectReportMetricSharedDrivesOutside.coder.json(value)
                case .sharedDrivesPersonal(let value): try Dropbox.TeamLogProtectReportMetricSharedDrivesPersonal.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
