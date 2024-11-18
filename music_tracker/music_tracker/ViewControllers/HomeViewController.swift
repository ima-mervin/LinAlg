////
////  HomeViewController.swift
////  music_tracker
////
////  Created by Ima Mervin on 11/17/24.
////
//import UIKit
//
//class HomeViewController: UIViewController {
//    private let titleLabel: UILabel = {
//        let label = UILabel()
//        label.text = "Music Mood Analyzer"
//        label.font = .systemFont(ofSize: 24, weight: .bold)
//        label.textAlignment = .center
//        label.translatesAutoresizingMaskIntoConstraints = false
//        return label
//    }()
//    
//    private let descriptionLabel: UILabel = {
//        let label = UILabel()
//        label.text = "Analyze the mood of your favorite Spotify tracks"
//        label.font = .systemFont(ofSize: 16)
//        label.textAlignment = .center
//        label.numberOfLines = 0
//        label.translatesAutoresizingMaskIntoConstraints = false
//        return label
//    }()
//    
//    private let startButton: UIButton = {
//        let button = UIButton(type: .system)
//        button.setTitle("Start Mood Analysis", for: .normal)
//        button.backgroundColor = .systemBlue
//        button.setTitleColor(.white, for: .normal)
//        button.layer.cornerRadius = 10
//        button.translatesAutoresizingMaskIntoConstraints = false
//        return button
//    }()
//    
//    override func viewDidLoad() {
//        super.viewDidLoad()
//        setupUI()
//    }
//    
//    private func setupUI() {
//        view.backgroundColor = .white
//        title = "Music Mood Analyzer"
//        
//        view.addSubview(titleLabel)
//        view.addSubview(descriptionLabel)
//        view.addSubview(startButton)
//        
//        NSLayoutConstraint.activate([
//            titleLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 60),
//            titleLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
//            titleLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
//            
//            descriptionLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 20),
//            descriptionLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
//            descriptionLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
//            
//            startButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
//            startButton.centerYAnchor.constraint(equalTo: view.centerYAnchor),
//            startButton.widthAnchor.constraint(equalToConstant: 200),
//            startButton.heightAnchor.constraint(equalToConstant: 50)
//        ])
//        
//        startButton.addTarget(self, action: #selector(startButtonTapped), for: .touchUpInside)
//    }
//    
//    @objc private func startButtonTapped() {
//        let moodRingVC = MusicMoodRingViewController()
//        navigationController?.pushViewController(moodRingVC, animated: true)
//    }
//}
