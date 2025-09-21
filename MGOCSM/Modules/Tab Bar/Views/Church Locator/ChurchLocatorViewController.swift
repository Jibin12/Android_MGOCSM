//
//  ChurchLocatorViewController.swift
//  MGOCSM
//
//  Created by Ai on 09/05/25.
//

import UIKit
import MapKit

class ChurchLocatorViewController: UIViewController {
    @IBOutlet weak var mapView: MKMapView!
    let model = MapModel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        createCoord()
        addAnnotation()
        mapView.delegate = self
    }
    
    private func createCoord() {
        guard let firstBeach = model.beaches.first,
              let lat = firstBeach[1] as? CLLocationDegrees,
              let long = firstBeach[2] as? CLLocationDegrees else { return }
        
        let centerCoordinate = CLLocationCoordinate2D(latitude: lat, longitude: long)
        let region = MKCoordinateRegion(center: centerCoordinate,
                                        span: MKCoordinateSpan(latitudeDelta: 26, longitudeDelta: 26))
        mapView.setRegion(region, animated: false)
    }
    
    private func addAnnotation() {
        for beach in model.beaches {
            guard
                let name = beach[0] as? String,
                let lat = beach[1] as? CLLocationDegrees,
                let long = beach[2] as? CLLocationDegrees
            else { continue }
            
            let annotation = MKPointAnnotation()
            annotation.title = name
            annotation.coordinate = CLLocationCoordinate2D(latitude: lat, longitude: long)
            mapView.addAnnotation(annotation)
        }
    }
    
    func presentMapOptions(lat: Double, lon: Double, placeName: String) {
        let alert = UIAlertController(title: "", message: "", preferredStyle: .actionSheet)
        
        alert.addAction(UIAlertAction(title: "Apple Maps", style: .default, handler: { action in
            let placemark = MKPlacemark(coordinate: CLLocationCoordinate2D(latitude: lat, longitude: lon))
            let mapItem = MKMapItem(placemark: placemark)
            mapItem.name = placeName
            mapItem.openInMaps(launchOptions: [MKLaunchOptionsDirectionsModeKey: MKLaunchOptionsDirectionsModeDriving])
        }))
        
        alert.addAction(UIAlertAction(title: "Google Maps", style: .default, handler: { action in
            let appURL = URL(string: "comgooglemaps://?daddr=\(lat),\(lon)&directionsmode=driving")!
            let webURL = URL(string: "https://www.google.com/maps/dir/?api=1&destination=\(lat),\(lon)&travelmode=driving")!
            
            if UIApplication.shared.canOpenURL(appURL) {
                UIApplication.shared.open(appURL)
            } else {
                UIApplication.shared.open(webURL)
            }
        }))
        
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        present(alert, animated: true)
    }
}

extension ChurchLocatorViewController: MKMapViewDelegate {
    func mapView(_ mapView: MKMapView, didSelect view: MKAnnotationView) {
        guard let coord = view.annotation?.coordinate else { return }
        presentMapOptions(lat: coord.latitude, lon: coord.longitude, placeName: (view.annotation?.title ?? "") ?? "")
        
        //
        mapView.deselectAnnotation(view.annotation, animated: false)
    }
    
    func openGoogleMaps(lat: Double, lon: Double, placeName: String) {
        let appURL = URL(string: "comgooglemaps://?daddr=\(lat),\(lon)&directionsmode=driving")!
        let webURL = URL(string: "https://www.google.com/maps/dir/?api=1&destination=\(lat),\(lon)&travelmode=driving")!
        
        if UIApplication.shared.canOpenURL(appURL) {
            UIApplication.shared.open(appURL, options: [:], completionHandler: nil)
        } else {
            UIApplication.shared.open(webURL, options: [:], completionHandler: nil)
        }
    }
}
