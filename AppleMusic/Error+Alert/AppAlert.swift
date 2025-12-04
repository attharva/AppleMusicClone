//
//  AppAlert.swift
//  AppleMusic
//
//  Created by Atharva Kulkarni on 27/08/25.
//

import SwiftUI

struct AppAlert: Identifiable {
    let id = UUID()
    let title: String
    let message: String
    let primary: AppAlertButton?

    struct AppAlertButton {
        let title: String
        let role: ButtonRole?
        let action: (() -> Void)?
    }

    static func fromError(_ error: Error, retry: (() -> Void)? = nil) -> AppAlert {
        AppAlert(
            title: "Something went wrong",
            message: (error as? LocalizedError)?.errorDescription ?? "Please try again.",
            primary: retry.map { AppAlertButton(title: "Retry", role: nil, action: $0) }
        )
    }
}

