import XCTest
import DocumentReader
@testable import flutter_document_reader_api

// DocumentReaderCore crashes in a static C++ destructor when XCTest calls exit() after the run:
// _exit() ends the process without running static destructors.
private class ExitObserver: NSObject, XCTestObservation {
    func testBundleDidFinish(_ testBundle: Bundle) { _exit(0) }
}

class Tests: XCTestCase {
    override class func setUp() {
        XCTestObservationCenter.shared.addTestObserver(ExitObserver())
    }

    // config
    
    func test_imageInputData() {
        compare("imageInputData", DocReader.ImageInput.decode, DocReader.ImageInput.encode)
    }

    func test_base64Inputs() {
        XCTAssertEqual(Data.decode("dataAAAA"), Data(base64Encoded: "dataAAAA"))
        XCTAssertEqual(Data.decode("data:image/png;base64,AQ=="), Data([1]))
        XCTAssertNil(Data.decode("data:image/png;base64"))
        XCTAssertNil(UIImage.decode("!"))
    }

    func test_initConfig() {
        compare("initConfig", DocReader.Config.decode, DocReader.Config.encode, omit: [
            "blackList",
            "customDb",
            "useBleDevice",
        ])
    }
    
    func test_onlineProcessingConfig() {
        compare("onlineProcessingConfig", DocReader.OnlineProcessingConfig.decode, DocReader.OnlineProcessingConfig.encode, omit: [
            "requestHeaders",
            "processParams.sessionLogFolder",
            "processParams.uvTorchEnabled",
        ])
    }
    
    func test_recognizeConfig() {
        compare("recognizeConfig", DocReader.RecognizeConfig.decode, DocReader.RecognizeConfig.encode, omit: [
            "onlineProcessingConfig.processParams.sessionLogFolder",
            "onlineProcessingConfig.processParams.uvTorchEnabled",
        ])
    }
    
    func test_recognizeConfig2() {
        compare("recognizeConfig2", DocReader.RecognizeConfig.decode, DocReader.RecognizeConfig.encode, omit: [
            "onlineProcessingConfig.processParams.sessionLogFolder",
            "onlineProcessingConfig.processParams.uvTorchEnabled",
            "onlineProcessingConfig.requestHeaders",
        ])
    }
    
    func test_recognizeConfig3() {
        compare("recognizeConfig3", DocReader.RecognizeConfig.decode, DocReader.RecognizeConfig.encode, omit: [
            "onlineProcessingConfig.processParams.sessionLogFolder",
            "onlineProcessingConfig.processParams.uvTorchEnabled",
            "onlineProcessingConfig.requestHeaders",
        ])
    }
    
    func test_scannerConfig() {
        compare("scannerConfig", DocReader.ScannerConfig.decode, DocReader.ScannerConfig.encode, omit: [
            "cameraId",
            "cameraRotationAngle",
            "usbCameraMirrorPreview",
            "onlineProcessingConfig.processParams.sessionLogFolder",
            "onlineProcessingConfig.processParams.uvTorchEnabled",
            "onlineProcessingConfig.requestHeaders",
        ])
    }
    
    func test_finalizeConfig() {
        compare("finalizeConfig", DocReader.FinalizeConfig.decode, DocReader.FinalizeConfig.encode)
    }
    
    // params.process_params
    
    func test_faceApiSearchParams() {
        compare("faceApiSearchParams", RGLFaceAPISearchParams.decode, RGLFaceAPISearchParams.encode)
    }
    
    func test_faceApiParams() {
        compare("faceApiParams", FaceAPIParams.decode, FaceAPIParams.encode)
    }
    
    func test_livenessParams() {
        compare("livenessParams", LivenessParams.decode, LivenessParams.encode)
    }
    
    func test_authenticityPropertiesParams() {
        compare("propertiesParams", AuthenticityPropertiesParams.decode, AuthenticityPropertiesParams.encode)
    }
    
    func test_authenticityParams() {
        compare("authenticityParams", AuthenticityParams.decode, AuthenticityParams.encode)
    }
    
    func test_glaresCheckParams() {
        compare("glaresCheckParams", ImageQA.GlaresCheckParams.decode, ImageQA.GlaresCheckParams.encode)
    }
    
    func test_occlusionCheckParams() {
        compare("occlusionCheckParams", ImageQA.OcclusionCheckParams.decode, ImageQA.OcclusionCheckParams.encode)
    }
    
    func test_imageQA() {
        compare("imageQA", ImageQA.decode, ImageQA.encode)
    }
    
    func test_rfidParams() {
        compare("rfidParams", RFIDParams.decode, RFIDParams.encode)
    }
    
    func test_backendProcessingConfig() {
        compare("backendProcessingConfig", RGLBackendProcessingConfig.decode, RGLBackendProcessingConfig.encode)
    }
    
    func test_bsi() {
        compare("bsi", DocReader.Bsi.decode, DocReader.Bsi.encode)
    }
    
    func test_processParams() {
        compare("processParams", ProcessParams.decode, ProcessParams.encode, omit: [
            "sessionLogFolder",
            "uvTorchEnabled",
        ])
    }
    
    // params.rfid_scenario
    
    func test_eDLDataGroups() {
        compare("eDLDataGroups", eDLDataGroup.decode, eDLDataGroup.encode)
    }
    
    func test_ePassportDataGroups() {
        compare("ePassportDataGroups", ePassportDataGroup.decode, ePassportDataGroup.encode)
    }
    
    func test_eIDDataGroups() {
        compare("eIDDataGroups", eIDDataGroup.decode, eIDDataGroup.encode)
    }
    
    func test_dtcDataGroup() {
        compare("dtcDataGroup", DTCDataGroup.decode, DTCDataGroup.encode)
    }
    
    func test_rfidScenario() {
        compare("rfidScenario", RFIDScenario.decode, RFIDScenario.encode)
    }
    
    // params
    
    func test_customization() {
        compare("customization", Customization.decode, Customization.encode, omit: [
            "helpAnimationImageMatrix",
            "multipageAnimationFrontImageMatrix",
            "multipageAnimationBackImageMatrix",
            "livenessAnimationImageMatrix",
            "borderBackgroundImageMatrix",
            "statusTextFont.style",
            "resultStatusTextFont.style",
            "multipageButtonTextFont.style",
            "colors.rfidEnableNfcButtonBackground",
            "colors.rfidEnableNfcButtonText",
            "colors.rfidEnableNfcDescriptionText",
            "colors.rfidEnableNfcTitleText",
            "colors.mdlEnableNfcTitleText",
            "colors.mdlEnableNfcDescriptionText",
            "colors.mdlEnableNfcButtonText",
            "colors.mdlEnableNfcButtonBackground",
            "fonts.rfidProcessingScreenHintLabel.style",
            "fonts.rfidProcessingScreenProgressLabel.style",
            "fonts.rfidProcessingScreenResultLabel.style",
            "fonts.mdlProcessingScreenHintLabel.style",
            "fonts.mdlProcessingScreenProgressLabel.style",
            "fonts.mdlProcessingScreenResultLabel.style",
            "fonts.rfidEnableNfcTitleText",
            "fonts.rfidEnableNfcDescriptionText",
            "fonts.rfidEnableNfcButtonText",
            "fonts.mdlEnableNfcTitleText",
            "fonts.mdlEnableNfcDescriptionText",
            "fonts.mdlEnableNfcButtonText",
            "images.rfidEnableNfcImage",
            "images.rfidDisableNfcImage",
            "images.mdlEnableNfcImage",
            "images.mdlDisableNfcImage",
            "matrices",
        ])
    }
    
    func test_functionality() {
        compare("functionality", Functionality.decode, Functionality.encode, omit: [
            "useAuthenticator",
            "pictureOnBoundsReady",
            "isCameraTorchCheckDisabled",
            "rfidTimeout",
            "exposure",
            "videoRecordingSizeDownscaleFactor",
            "excludedCamera2Models",
            "cameraSize",
            "hideStatusBar",
            "cameraMode",
        ])
    }
    
    // info
    
    func test_documentsDatabase() {
        compare("documentsDatabase", DocReaderDocumentsDatabase.decode, DocReaderDocumentsDatabase.encode)
    }
    
    func test_docReaderScenario() {
        compare("docReaderScenario", Scenario.decode, Scenario.encode)
    }
    
    func test_docReaderException() {
        compare("docReaderException", NSError.decode, NSError.encode)
    }
    
    // results.authenticity
    
    func test_authenticityElement() {
        compare("authenticityElement", AuthenticityElement.decode, AuthenticityElement.encode)
    }
    
    func test_authenticityCheck() {
        compare("authenticityCheck", AuthenticityCheck.decode, AuthenticityCheck.encode)
    }
    
    func test_authenticityResult() {
        compare("authenticityResult", DocumentReaderAuthenticityResult.decode, DocumentReaderAuthenticityResult.encode)
    }
    
    // results.barcode
    
    func test_pdf417Info() {
        compare("pdf417Info", PDF417Info.decode, PDF417Info.encode)
    }
    
    func test_barcodeField() {
        compare("barcodeField", DocumentReaderBarcodeField.decode, DocumentReaderBarcodeField.encode)
    }
    
    func test_barcodeResult() {
        compare("barcodeResult", DocumentReaderBarcodeResult.decode, DocumentReaderBarcodeResult.encode)
    }
    
    // results.image_quality
    
    func test_imageQuality() {
        compare("imageQuality", ImageQuality.decode, ImageQuality.encode)
    }
    
    func test_imageQualityGroup() {
        compare("imageQualityGroup", ImageQualityGroup.decode, ImageQualityGroup.encode)
    }
    
    // results.rfid
    
    func test_accessControlProcedureType() {
        compare("accessControlProcedureType", AccessControlProcedureType.decode, AccessControlProcedureType.encode)
    }
    
    func test_fileData() {
        compare("fileData", FileData.decode, FileData.encode)
    }
    
    func test_certificateData() {
        compare("certificateData", CertificateData.decode, CertificateData.encode)
    }
    
    func test_securityObjectCertificates() {
        compare("securityObjectCertificates", SecurityObjectCertificates.decode, SecurityObjectCertificates.encode)
    }
    
    func test_file() {
        compare("file", File.decode, File.encode)
    }
    
    func test_application() {
        compare("application", Application.decode, Application.encode)
    }
    
    func test_rfidValue() {
        compare("rfidValue", RFIDValue.decode, RFIDValue.encode)
    }
    
    func test_attribute() {
        compare("attribute", Attribute.decode, Attribute.encode)
    }
    
    func test_authority() {
        compare("authority", Authority.decode, Authority.encode)
    }
    
    func test_cardProperties() {
        compare("cardProperties", CardProperties.decode, CardProperties.encode)
    }
    
    func test_extension() {
        compare("extension", Extension.decode, Extension.encode)
    }
    
    func test_rfidValidity() {
        compare("rfidValidity", Validity.decode, Validity.encode)
    }
    
    func test_certificateChain() {
        compare("certificateChain", CertificateChain.decode, CertificateChain.encode)
    }
    
    func test_dataField() {
        compare("dataField", DataField.decode, DataField.encode)
    }
    
    func test_signerInfo() {
        compare("signerInfo", SignerInfo.decode, SignerInfo.encode)
    }
    
    func test_securityObject() {
        compare("securityObject", SecurityObject.decode, SecurityObject.encode)
    }
    
    func test_rfidSessionData() {
        compare("rfidSessionData", RFIDSessionData.decode, RFIDSessionData.encode)
    }
    
    func test_bytesData() {
        compare("bytesData", BytesData.decode, BytesData.encode)
    }
    
    func test_vdsncData() {
        compare("vdsncData", VDSNCData.decode, VDSNCData.encode)
    }
    
    func test_docFeature() {
        compare("docFeature", RGLDocFeature.decode, RGLDocFeature.encode)
    }
    
    func test_vdsData() {
        compare("vdsData", VDSData.decode, VDSData.encode)
    }
    
    // results.status
    
    func test_opticalStatus() {
        compare("opticalStatus", OpticalStatus.decode, OpticalStatus.encode)
    }
    
    func test_rfidStatus() {
        compare("rfidStatus", RFIDSessionDataStatus.decode, RFIDSessionDataStatus.encode)
    }
    
    func test_ageStatus() {
        compare("ageStatus", DetailsAge.decode, DetailsAge.encode)
    }
    
    func test_resultsStatus() {
        compare("resultsStatus", DocumentReaderResults.Status.decode, DocumentReaderResults.Status.encode)
    }
    
    // results.visual_results
    
    func test_rect() {
        compare("rect", CGRect.decode, CGRect.encode)
    }
    
    func test_comparison() {
        compare("comparison", DocumentReaderComparison.decode, DocumentReaderComparison.encode)
    }
    
    func test_GraphicField() {
        compare("graphicField", DocumentReaderGraphicField.decode, DocumentReaderGraphicField.encode)
    }
    
    func test_GraphicResult() {
        compare("graphicResult", DocumentReaderGraphicResult.decode, DocumentReaderGraphicResult.encode)
    }
    
    func test_rfidOrigin() {
        compare("rfidOrigin", DocumentReaderRfidOrigin.decode, DocumentReaderRfidOrigin.encode)
    }
    
    func test_symbol() {
        compare("symbol", DocumentReaderSymbol.decode, DocumentReaderSymbol.encode)
    }
    
    func test_validity() {
        compare("validity", DocumentReaderValidity.decode, DocumentReaderValidity.encode)
    }
    
    func test_value() {
        compare("value", DocumentReaderValue.decode, DocumentReaderValue.encode)
    }
    
    func test_textField() {
        compare("textField", DocumentReaderTextField.decode, DocumentReaderTextField.encode)
    }
    
    func test_textSource() {
        compare("textSource", DocumentReaderTextSource.decode, DocumentReaderTextSource.encode)
    }
    
    func test_textResult() {
        compare("textResult", DocumentReaderTextResult.decode, DocumentReaderTextResult.encode)
    }
    
    // results
    
    func test_documentType() {
        compare("documentType", DocumentReaderDocumentType.decode, DocumentReaderDocumentType.encode)
    }
    
    func test_coordinate() {
        compare("coordinate", CGPoint.decode, CGPoint.encode)
    }
    
    func test_position() {
        compare("position", Position.decode, Position.encode)
    }
    
    func test_transactionInfo() {
        compare("transactionInfo", RGLTransactionInfo.decode, RGLTransactionInfo.encode)
    }
    
    func test_emptyGraphicFieldImage() {
        let raw = #"{"ContainerList":{"List":[{"result_type":37,"Images":{"fieldList":[{"fieldType":201,"valueList":[{"containerType":6,"value":""}]}]}}]}}"#
        let field = DocumentReaderResults(rawJSON: raw).graphicResult.fields.first
        XCTAssertNotNil(field)
        XCTAssertNil(field?.encode()["value"] as? String)
    }

    func test_results() {
        compare("results", DocumentReaderResults.decode, DocumentReaderResults.encode)
    }
    
    // rfid
    
    func test_paAttribute() {
        compare("paAttribute", PAAttribute.decode, PAAttribute.encode)
    }
    
    func test_paResourcesIssuer() {
        compare("paResourcesIssuer", PAResourcesIssuer.decode, PAResourcesIssuer.encode)
    }
    
    func test_pkdCertificate() {
        compare("pkdCertificate", PKDCertificate.decode, PKDCertificate.encode)
    }
    
    func test_taChallenge() {
        compare("taChallenge", TAChallenge.decode, TAChallenge.encode)
    }
    
    func test_TccParams() {
        compare("tccParams", TCCParams.decode, TCCParams.encode)
    }

    func test_paceProtocol() {
        compare("paceProtocol", RGLRFIDAccessControlPACE.decode, RGLRFIDAccessControlPACE.encode)
    }
    
    func test_caProtocol() {
        compare("caProtocol", RGLRFIDAccessControlCA.decode, RGLRFIDAccessControlCA.encode)
    }
    
    // mdl
    
    func test_deviceRetrievalMethod() {
        compare("deviceRetrievalMethod", DocReader.DeviceRetrievalMethod.decode, DocReader.DeviceRetrievalMethod.encode)
    }
    func test_deviceEngagement() {
        compare("deviceEngagement", DocReader.DeviceEngagement.decode, DocReader.DeviceEngagement.encode)
    }
    func test_nameSpaceMDL() {
        compare("nameSpaceMDL", DocReader.NameSpaceMDL.decode, DocReader.NameSpaceMDL.encode)
    }
    func test_documentRequestMDL() {
        compare("documentRequestMDL", DocReader.DocumentRequestMDL.decode, DocReader.DocumentRequestMDL.encode)
    }
    func test_documentRequest18013MDL() {
        compare("documentRequest18013MDL", DocReader.DocumentRequest18013MDL.decode2, DocReader.DocumentRequest18013MDL.encode2)
    }
    func test_dataRetrieval() {
        compare("dataRetrieval", DocReader.DataRetrieval.decode, DocReader.DataRetrieval.encode)
    }

    // bridge

    func test_nullBridgeArguments() {
        let previousArgs = args
        defer { args = previousArgs }
        args = [NSNull(), [NSNull(), true], ["a": NSNull(), "b": 7], ["nested": ["a": NSNull()]], "null"]

        XCTAssertNil(argsNullable(0) as String?)
        XCTAssertEqual(args(1) as [Bool?], [nil, true])
        let map: [String: Any] = args(2)
        XCTAssertTrue(map["a"] is NSNull)
        XCTAssertEqual(map["b"] as? Int, 7)
        let nested: [String: [String: Any]] = args(3)
        XCTAssertTrue(nested["nested"]?["a"] is NSNull)
        XCTAssertEqual(argsNullable(4) as String?, "null")
    }

    func test_partialConfigurationUpdates() {
        let params = ProcessParams()
        params.update(["imageQA": ["dpiThreshold": 123], "authenticityParams": ["livenessParams": ["checkOVI": true]]])
        params.update(["imageQA": ["focusCheck": true], "authenticityParams": ["livenessParams": ["checkMLI": true]]])
        XCTAssertEqual(params.imageQA.dpiThreshold, 123)
        XCTAssertEqual(params.imageQA.focusCheck, true)
        XCTAssertEqual(params.authenticityParams?.livenessParams?.checkOVI, true)
        XCTAssertEqual(params.authenticityParams?.livenessParams?.checkMLI, true)

        let rfid = RFIDScenario()
        rfid.update(["ePassportDataGroups": ["DG15": false]])
        rfid.update(["ePassportDataGroups": ["DG16": false]])
        XCTAssertFalse(rfid.ePassportDataGroups.dG15)
        XCTAssertFalse(rfid.ePassportDataGroups.dG16)

        params.update(["logLevel": "DEBUG"])
        XCTAssertEqual(params.encode()["logLevel"] as? String, "DEBUG")
    }

    func test_onlineProcessingHeaders() {
        let first = DocReader.OnlineProcessingConfig.decode(["mode": 0, "requestHeaders": ["X-Test": "first"]])!
        let second = DocReader.OnlineProcessingConfig.decode(["mode": 0, "requestHeaders": ["X-Test": "second"]])!
        let request = URLRequest(url: URL(string: "https://example.com")!)
        XCTAssertEqual(first.requestInterceptingDelegate?.interceptorPrepare(request)?.value(forHTTPHeaderField: "X-Test"), "first")
        XCTAssertEqual(second.requestInterceptingDelegate?.interceptorPrepare(request)?.value(forHTTPHeaderField: "X-Test"), "second")
    }

    func test_rfidCallbacks() throws {
        let delegate = IDocReaderRFIDDelegate()
        let selectors = [
            "onRequestPACertificatesWithSerial:issuer:callback:",
            "onRequestTACertificatesWithKey:callback:",
            "onRequestTASignatureWithChallenge:callback:",
            "onRequestAAChallenge:callback:",
            "onRequestPACEProtocolWithOptions:callback:",
            "onRequestCAProtocolWithOptions:callback:",
            "didChipConnected",
            "didReceivedError:",
        ]
        for selector in selectors { XCTAssertTrue(delegate.responds(to: NSSelectorFromString(selector)), selector) }
        rfidReaderRequest = [:]
        var count = 0
        delegate.onRequestPACertificates(withSerial: Data(), issuer: PAResourcesIssuer.decode(try readJSONFile("paResourcesIssuer"))!) { XCTAssertNil($0); count += 1 }
        delegate.onRequestTACertificates(withKey: "key") { XCTAssertNil($0); count += 1 }
        delegate.onRequestTASignature(with: TAChallenge.decode(try readJSONFile("taChallenge"))!) { XCTAssertNil($0); count += 1 }
        delegate.onRequestAAChallenge(challenge: "challenge") { XCTAssertNil($0); count += 1 }
        delegate.onRequestPACEProtocol(options: []) { XCTAssertNil($0); count += 1 }
        delegate.onRequestCAProtocol(options: []) { XCTAssertNil($0); count += 1 }
        XCTAssertEqual(count, 6)

        rfidReaderRequest = ["taCertificates": true]
        defer { rfidReaderRequest = [:]; taCertificateCompletion = nil; args = [] }
        delegate.onRequestTACertificates(withKey: "key") { XCTAssertEqual($0?.count, 1); count += 1 }
        args = [[try readJSONFile("pkdCertificate")]]
        methodCall("provideTACertificates") { _ in }
        XCTAssertEqual(count, 7)
    }

    func test_nullableRFIDArguments() {
        let status = docReader.rfidSessionStatus
        defer { docReader.rfidSessionStatus = status; paCertificateCompletion = nil; taCertificateCompletion = nil; args = [] }
        args = [NSNull()]
        methodCall("setRfidSessionStatus") { _ in }
        XCTAssertNil(docReader.rfidSessionStatus)
        var count = 0
        paCertificateCompletion = { XCTAssertNil($0); count += 1 }
        taCertificateCompletion = { XCTAssertNil($0); count += 1 }
        methodCall("providePACertificates") { _ in }
        methodCall("provideTACertificates") { _ in }
        XCTAssertEqual(count, 2)
    }

    func test_numberEncoding() {
        let functionality = Functionality()
        functionality.videoSessionPreset = nil
        XCTAssertNil(functionality.encode()["videoSessionPreset"] as? Int)
        functionality.update(["zoomFactor": NSNumber(value: 1.123456789)])
        XCTAssertEqual(functionality.zoomFactor, CGFloat(1.123456789))
        XCTAssertEqual(functionality.encode()["zoomFactor"] as? CGFloat, CGFloat(1.123456789))
        XCTAssertEqual(CGPoint(x: 1.123456789, y: 2).encode()["x"] as? CGFloat, CGFloat(1.123456789))
    }

    func test_unknownTranslations() {
        defer { args = [] }
        for type in ["RFIDDataFileType", "LDSParsingErrorCodes", "LDSParsingNotificationCodes", "ImageQualityCheckType", "VisualFieldType", "LCID", "RFIDErrorCodes"] {
            args = [type, -1]
            var count = 0
            methodCall("getTranslation") { XCTAssertEqual($0 as? String, "Unknown"); count += 1 }
            XCTAssertEqual(count, 1)
        }
    }

    func test_originalTextValue() {
        let raw = #"{"ContainerList":{"List":[{"result_type":36,"Text":{"fieldList":[{"fieldType":1,"lcid":10011,"value":"normalized","valueList":[{"containerType":3,"value":"normalized","originalValue":"original"}]}]}}]}}"#
        defer { args = [] }
        for original in [false, true] {
            args = [raw, 1, 3, original]
            methodCall("textFieldValueByTypeSourceOriginal") { XCTAssertEqual($0 as? String, original ? "original" : "normalized") }
            args = [raw, 1, 10011, 3, original]
            methodCall("textFieldValueByTypeLcidSourceOriginal") { XCTAssertEqual($0 as? String, original ? "original" : "normalized") }
        }
    }

    func test_fontWithoutSize() {
        XCTAssertEqual(UIFont.decode(["name": "Helvetica"]), UIFont(name: "Helvetica", size: 0))
    }

    func test_grayscaleColors() {
        XCTAssertEqual(UIColor.white.encode(), 0xFFFFFFFF)
        XCTAssertEqual(UIColor.black.encode(), 0xFF000000)
        XCTAssertEqual(UIColor(white: 0, alpha: 0.6).encode(), 0x99000000)
    }

    func test_removeNulls() {
        let input: [Any] = [NSNull(), ["value": 1, "missing": NSNull()], NSNull(), [NSNull(), 2], NSNull()]
        XCTAssertEqual(removeNulls(input) as NSArray, [["value": 1], [2]] as NSArray)
    }

    func test_sendable() throws {
        let value: Any? = ["missing": nil, "explicitNull": NSNull(), "nested": ["missing": nil, "value": 1] as [String: Any?], "score": Double.nan, "items": [nil, 1]] as [String: Any?]
        let encoded = value.toSendable() as! String
        let decoded = try JSONSerialization.jsonObject(with: Data(encoded.utf8)) as! [String: Any]
        XCTAssertNil(decoded["missing"])
        XCTAssertTrue(decoded["explicitNull"] is NSNull)
        XCTAssertEqual(decoded["nested"] as? NSDictionary, ["value": 1])
        XCTAssertEqual(decoded["score"] as? Int, -1)
        XCTAssertTrue((decoded["items"] as! [Any])[0] is NSNull)
    }
}
