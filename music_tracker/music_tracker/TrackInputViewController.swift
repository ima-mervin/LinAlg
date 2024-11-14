//
//  TrackInputViewController.swift
//  music_tracker
//
//  Created by Ima Mervin on 11/13/24.
//


import UIKit

class TrackInputViewController: UIViewController {
    @IBOutlet weak var trackIDTextField: UITextField!
    private var onTrackSelected: (String) -> Void = { _ in }

    override func viewDidLoad() {
        super.viewDidLoad()
    }

    @IBAction func fetchAudioFeaturesButtonTapped(_ sender: Any) {
        guard let trackID = trackIDTextField.text, !trackID.isEmpty else {
            return
        }
        onTrackSelected(trackID)
        dismiss(animated: true)
    }

    func configure(onTrackSelected: @escaping (String) -> Void) {
        self.onTrackSelected = onTrackSelected
    }
}