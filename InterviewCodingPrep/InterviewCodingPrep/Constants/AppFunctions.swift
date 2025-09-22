//
//  AppFunctions.swift
//  InterviewCodingPrep
//
//  Created by Manthan on 20/09/25.
//

import Foundation
import UIKit

final class AppFunctions{
    
    static let shared = AppFunctions()
    private init(){}
    
    func delay(_ with: TimeInterval, completion: @escaping ()-> Void){
        DispatchQueue.main.asyncAfter(deadline: .now() + with, execute: completion)
    }
    
    func topViewController(base: UIViewController? = nil) -> UIViewController? {
        let baseVC: UIViewController?
        
        if let base = base {
            baseVC = base
        } else {
            if let scene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
               let window = scene.windows.first(where: { $0.isKeyWindow }) {
                baseVC = window.rootViewController
            } else {
                baseVC = UIApplication.shared.keyWindow?.rootViewController
            }
        }
        
        if let nav = baseVC as? UINavigationController {
            return topViewController(base: nav.visibleViewController)
        }
        
        if let tab = baseVC as? UITabBarController {
            if let selected = tab.selectedViewController {
                return topViewController(base: selected)
            }
        }
        
        if let presented = baseVC?.presentedViewController {
            return topViewController(base: presented)
        }
        
        return baseVC
    }
    
    func showLoader(){
        DispatchQueue.main.async {
            if let scene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
               let window = scene.windows.first(where: { $0.isKeyWindow }){
                let progressBarView = UIView(frame: window.frame)
                window.addSubview(progressBarView)
                progressBarView.tag = 1234
                progressBarView.backgroundColor = .black.withAlphaComponent(0.3)
                progressBarView.isHidden = false
                progressBarView.alpha = 0.0
                UIView.animate(withDuration: 0.2) {
                    progressBarView.alpha = 1.0
                }
                let activity = UIActivityIndicatorView(style: .large)
                activity.center = progressBarView.center
                activity.tag = 12345
                activity.startAnimating()
                progressBarView.addSubview(activity)
            }
        }
    }
    
    func hideLoader(){
        DispatchQueue.main.async {
            if let scene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
               let window = scene.windows.first(where: {$0.isKeyWindow}){
                if let progressbarView = window.viewWithTag(1234){
                    if let activity = window.viewWithTag(12345) as? UIActivityIndicatorView{
                        activity.stopAnimating()
                    }
                    progressbarView.removeFromSuperview()
                }
            }
        }
    }
        
    func showAlert(message: String, title: String = kAppName, showDestructive: Bool = false, completion: ((AlertAction) -> Void)? = nil){
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
    
        alert.addAction(UIAlertAction(title: "OK", style: .default){_ in
            completion?(.ok)
        })
        
        if showDestructive{
            alert.addAction(UIAlertAction(title: "Cancel", style: .destructive){_ in
                completion?(.cancel)
            })
        }
        if let topVC = topViewController(){
            topVC.present(alert, animated: true)
        }
    }
        
        
}
