//
//  SettingsViewController.swift
//  Instagram
//
//  Created by Rahul Acharya on 05/11/26.
//

import UIKit
import FirebaseAuth

struct SettingCellModel {
    let title: String
    let handler: (() -> Void)
}

/// View Controller to show user settings
final class SettingsViewController: UIViewController {
    
    private let tableView: UITableView = {
        let table = UITableView(frame: .zero, style: .grouped)
        table.register(UITableViewCell.self,
                       forCellReuseIdentifier: "cell")
        return table
    }()
    
    private var data = [[SettingCellModel]]()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        view.addSubview(tableView)
        tableView.delegate = self
        tableView.dataSource = self
        configureModels()
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        tableView.frame = view.bounds
    }
    
    private func configureModels() {
        data.append([
            SettingCellModel(title: "Edit Profile") { [weak self] in
                
            },
            SettingCellModel(title: "Invite Friends") { [weak self] in
                
            },
            SettingCellModel(title: "Save Original Posts") { [weak self] in
                
            },
        ])
        data.append([
            SettingCellModel(title: "Terms of Service") { [weak self] in
                
            },
            SettingCellModel(title: "Privacy Policy") { [weak self] in
                
            },
            SettingCellModel(title: "Help / Feedback") { [weak self] in
                
            }
        ])
        
        data.append([
            SettingCellModel(title: "Log Out") { [weak self] in
                guard let self else { return }
                self.didTapLogOut()
            }
        ])
    }
    
    private func didTapLogOut() {
        
        let actionSheet = UIAlertController(
            title: "Log Out",
            message: "Are you sure you want to log out?",
            preferredStyle: .alert
        )
        
        actionSheet.addAction(UIAlertAction(title: "Cancel", style: .cancel, handler: nil))
        
        let logOutAction = UIAlertAction(title: "Log Out", style: .destructive) { _ in
            AuthManager.shared.logOut { success in
                DispatchQueue.main.async {
                    if success {
                        let loginVC = LoginViewController()
                        loginVC.modalPresentationStyle = .fullScreen
                        self.present(loginVC, animated: true) {
                            self.navigationController?.popToRootViewController(animated: false)
                            self.tabBarController?.selectedIndex = 0
                        }
                    } else {
                        // error occured
                        fatalError("Could not log out user")
                    }
                }
            }
        }
        actionSheet.addAction(logOutAction)
        
        
        /// `iPad` Action not work so add this
//        actionSheet.popoverPresentationController?.sourceView = tableView
//        actionSheet.popoverPresentationController?.sourceRect = tableView.bounds
        
        present(actionSheet, animated: true)
        
    }
}

extension SettingsViewController: UITableViewDelegate, UITableViewDataSource {
    func numberOfSections(in tableView: UITableView) -> Int {
        return data.count
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return data[section].count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        cell.textLabel?.text = data[indexPath.section][indexPath.row].title
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        data[indexPath.section][indexPath.row].handler()
    }
}
