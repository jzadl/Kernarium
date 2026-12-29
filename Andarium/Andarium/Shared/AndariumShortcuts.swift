// SPDX-License-Identifier: GPL-2.0-or-later

import AndariumCore
import AppIntents
import Foundation

extension Phase {
    var isRunningPhase: Bool {
        if case .running = self { return true }
        return false
    }
}

/// Shortcuts added by the jzadl fork: start the virtual machine on its own,
/// and turn JIT on, without opening an Android app first. Both bring
/// Andarium to the front and hand the request to the process's model, the
/// same way `OpenAndroidAppIntent` does.
@available(iOS 27.0, *)
struct StartVirtualMachineIntent: AppIntent {
    static let title: LocalizedStringResource = "Start Virtual Machine"
    static let description = IntentDescription("Starts Android in Andarium.")
    static var supportedModes: IntentModes { .foreground(.immediate) }

    func perform() async throws -> some IntentResult {
        await MainActor.run {
            let model = AndroidAppsHub.shared.model
            if case .home = model.phase {
                model.start(.normal)
            }
        }
        return .result()
    }
}

/// Turns JIT on through StikDebug, as Home's Turn on JIT button does. Where
/// Home does not offer it (JIT already on, or no StikDebug to call), this
/// does nothing.
@available(iOS 27.0, *)
struct TurnOnJitIntent: AppIntent {
    static let title: LocalizedStringResource = "Turn On JIT"
    static let description = IntentDescription("Turns JIT on through StikDebug.")
    static var supportedModes: IntentModes { .foreground(.immediate) }

    func perform() async throws -> some IntentResult {
        await MainActor.run {
            let model = AndroidAppsHub.shared.model
            if model.jitTurnOnOffered {
                model.turnOnJit()
            }
        }
        return .result()
    }
}
