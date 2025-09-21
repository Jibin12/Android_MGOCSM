//
//  GeneralPrayersViewModel.swift
//  MGOCSM
//
//  Created by Ai on 01/05/25.
//

import Foundation

class JSONViewModel {
    
    func readJSONFile(fileName: String, completion: @escaping (Result<[String: Any], Error>) -> Void) {
            do {
                guard let fileUrl =  Bundle.main.path(forResource: fileName, ofType: "json") else {
                    return
                }
                let data = try Data(contentsOf: URL(fileURLWithPath: fileUrl))
                if let json = try JSONSerialization.jsonObject(with: data, options: []) as? [String: Any] {
                    completion(.success(json))
                } else {
                    print("Given JSON is not a valid object.")
                }
            } catch let error {
                completion(.failure(error))
            }
        
    }
    
    func readJSONDecoderFile<T: Decodable>(fileName: String, modelType: T.Type, completion: @escaping (Result<T, Error>) -> Void) {
        do {
            guard let fileUrl =  Bundle.main.path(forResource: fileName, ofType: "json") else {
                return
            }
            let data = try Data(contentsOf: URL(fileURLWithPath: fileUrl))
            let json = try JSONDecoder().decode(T.self, from: data)
            completion(.success(json))
        } catch let error {
            completion(.failure(error))
        }
        
    }
}
