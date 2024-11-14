//
//  MusicMoodRingViewController.swift
//  music_tracker
//
//  Created by Ima Mervin on 11/13/24.
//

import UIKit

class MusicMoodRingViewController: UIViewController {
    private let trackIDTextField: UITextField = {
        let textField = UITextField()
        textField.placeholder = "Enter Spotify Track ID"
        textField.borderStyle = .roundedRect
        textField.translatesAutoresizingMaskIntoConstraints = false
        return textField
    }()
    
    private let analyzeButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Analyze", for: .normal)
        button.backgroundColor = .systemGreen
        button.setTitleColor(.white, for: .normal)
        button.layer.cornerRadius = 5
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    private let scrollView: UIScrollView = {
        let scrollView = UIScrollView()
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        return scrollView
    }()
    
    private let resultView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private var audioFeatures: AudioFeaturesResponse?

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    
    private func setupUI() {
        view.backgroundColor = .white
        title = "Spotify Audio Features"
        
        view.addSubview(trackIDTextField)
        view.addSubview(analyzeButton)
        view.addSubview(scrollView)
        scrollView.addSubview(resultView)
        
        NSLayoutConstraint.activate([
            trackIDTextField.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            trackIDTextField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            trackIDTextField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            
            analyzeButton.topAnchor.constraint(equalTo: trackIDTextField.bottomAnchor, constant: 20),
            analyzeButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            analyzeButton.widthAnchor.constraint(equalToConstant: 200),
            analyzeButton.heightAnchor.constraint(equalToConstant: 44),
            
            scrollView.topAnchor.constraint(equalTo: analyzeButton.bottomAnchor, constant: 20),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            resultView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            resultView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            resultView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            resultView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            resultView.widthAnchor.constraint(equalTo: scrollView.widthAnchor)
        ])
        
        analyzeButton.addTarget(self, action: #selector(analyzeButtonTapped), for: .touchUpInside)
    }

    @objc private func analyzeButtonTapped() {
        guard let trackID = trackIDTextField.text, !trackID.isEmpty else {
            showAlert(message: "Please enter a valid track ID")
            return
        }
        fetchAudioFeatures(for: trackID)
    }

    private func fetchAudioFeatures(for trackID: String) {
        SpotifyAPI.fetchAccessToken { [weak self] result in
            switch result {
            case .success(let token):
                SpotifyAPI.fetchAudioFeatures(for: trackID) { [weak self] result in
                    DispatchQueue.main.async {
                        switch result {
                        case .success(let audioFeaturesResponse):
                            self?.audioFeatures = audioFeaturesResponse
                            self?.updateMusicMoodRingUI()
                        case .failure(let error):
                            self?.showAlert(message: "Error fetching audio features: \(error.localizedDescription)")
                        }
                    }
                }
            case .failure(let error):
                DispatchQueue.main.async {
                    self?.showAlert(message: "Error fetching access token: \(error.localizedDescription)")
                }
            }
        }
    }

    private func updateMusicMoodRingUI() {
        guard let audioFeatures = audioFeatures else { return }
        
        // Clear previous subviews
        resultView.subviews.forEach { $0.removeFromSuperview() }
        
        let features = [
            ("Acousticness", audioFeatures.acousticness),
            ("Danceability", audioFeatures.danceability),
            ("Energy", audioFeatures.energy),
            ("Instrumentalness", audioFeatures.instrumentalness),
            ("Liveness", audioFeatures.liveness),
            ("Speechiness", audioFeatures.speechiness),
            ("Valence", audioFeatures.valence)
        ]
        
        var previousView: UIView?
        
        for (name, value) in features {
            let featureView = createFeatureView(name: name, value: value)
            resultView.addSubview(featureView)
            
            NSLayoutConstraint.activate([
                featureView.leadingAnchor.constraint(equalTo: resultView.leadingAnchor, constant: 20),
                featureView.trailingAnchor.constraint(equalTo: resultView.trailingAnchor, constant: -20),
                featureView.heightAnchor.constraint(equalToConstant: 60)
            ])
            
            if let previousView = previousView {
                featureView.topAnchor.constraint(equalTo: previousView.bottomAnchor, constant: 10).isActive = true
            } else {
                featureView.topAnchor.constraint(equalTo: resultView.topAnchor, constant: 10).isActive = true
            }
            
            previousView = featureView
        }
        
        if let lastView = previousView {
            lastView.bottomAnchor.constraint(equalTo: resultView.bottomAnchor, constant: -10).isActive = true
        }
    }
    
    private func createFeatureView(name: String, value: Double) -> UIView {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        
        let nameLabel = UILabel()
        nameLabel.text = name
        nameLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(nameLabel)
        
        let valueLabel = UILabel()
        valueLabel.text = String(format: "%.2f", value)
        valueLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(valueLabel)
        
        let progressView = UIProgressView(progressViewStyle: .default)
        progressView.progress = Float(value)
        progressView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(progressView)
        
        NSLayoutConstraint.activate([
            nameLabel.topAnchor.constraint(equalTo: view.topAnchor),
            nameLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            
            valueLabel.topAnchor.constraint(equalTo: view.topAnchor),
            valueLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            
            progressView.topAnchor.constraint(equalTo: nameLabel.bottomAnchor, constant: 5),
            progressView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            progressView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            progressView.heightAnchor.constraint(equalToConstant: 10)
        ])
        
        return view
    }
    
    private func showAlert(message: String) {
        let alert = UIAlertController(title: "Error", message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default, handler: nil))
        present(alert, animated: true, completion: nil)
    }
}
