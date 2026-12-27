//
//  CylinderSupport.swift
//  Cyanide — minimal host shims for the Cylinder-Reborn port.
//
//  The Cylinder views originally lived in lara-f2, so they expect a few
//  lara helpers (laramgr, HeaderLabel, L(), Alertinator). These small
//  definitions map them onto Cyanide's existing kernel/RemoteCall state.
//

import SwiftUI
import Combine
import UIKit

func L(_ key: String) -> String {
    NSLocalizedString(key, comment: "")
}

struct HeaderLabel: View {
    var text: String
    var icon: String

    init(text: String, icon: String) {
        self.text = text
        self.icon = icon
    }

    var body: some View {
        HStack(spacing: 8) {
            Image(systemName: icon).frame(width: 28, alignment: .center)
            Text(L(text))
        }
    }
}

final class Alertinator {
    static let shared = Alertinator()

    func alert(title: String, body: String) {
        DispatchQueue.main.async {
            let alert = UIAlertController(title: L(title), message: L(body), preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "OK", style: .cancel))
            Self.topViewController()?.present(alert, animated: true)
        }
    }

    private static func topViewController() -> UIViewController? {
        let scene = UIApplication.shared.connectedScenes
            .compactMap { $0 as? UIWindowScene }
            .first { $0.activationState == .foregroundActive }
        var vc = scene?.windows.first { $0.isKeyWindow }?.rootViewController
        while let presented = vc?.presentedViewController { vc = presented }
        return vc
    }
}

func isdebugged() -> Bool {
    false
}

final class RemoteCall {}

func ch_remote_set_session(_ proc: RemoteCall?) {
    _ = proc
}

@_silgen_name("cylinder_kernel_ready")
private func cylinder_kernel_ready() -> Int32
@_silgen_name("cylinder_remote_ready")
private func cylinder_remote_ready() -> Int32

/// Small host manager used by the Cylinder views for readiness, logging and
/// the optional file/import actions. Cyanide's RemoteCall session is opened by
/// the main Run action, so this does not start a separate exploit session.
final class laramgr: ObservableObject {
    static let shared = laramgr()

    @Published var dsready: Bool = false
    @Published var rcready: Bool = false
    @Published var rcrunning: Bool = false
    @Published var vfsready: Bool = false
    @Published var sbxready: Bool = false

    var sbProc: RemoteCall?

    init() {
        refresh()
    }

    func refresh() {
        let kernelReady = cylinder_kernel_ready() != 0
        let remoteReady = cylinder_remote_ready() != 0
        dsready = kernelReady
        rcready = remoteReady
        sbProc = remoteReady ? RemoteCall() : nil
    }

    func rcinit(process: String, migbypass: Bool) {
        refresh()
        if !rcready {
            Alertinator.shared.alert(
                title: "Run Exploit First",
                body: "Cyanide opens the SpringBoard RemoteCall session from the main Run button. Run the chain, then come back to Cylinder."
            )
        }
    }

    func logmsg(_ message: String) {
        print("[CYLINDER] \(message)")
    }

    func vfslistdir(path: String) -> [(name: String, isDir: Bool)]? {
        nil
    }

    func vfsread(path: String, maxSize: Int = 512 * 1024) -> Data? {
        nil
    }

    func lara_overwritefile(target: String, data: Data, fallback_vfs: Bool = true) -> (ok: Bool, message: String) {
        (false, "The file-write bridge is not available in Cyanide yet.")
    }
}

@objc(CYCylinderHost)
final class CYCylinderHost: NSObject {
    @objc static func makeViewController() -> UIViewController {
        laramgr.shared.refresh()
        return UIHostingController(rootView: CylinderTweaksView(mgr: laramgr.shared))
    }
}
