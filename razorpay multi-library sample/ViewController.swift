//
//  ViewController.swift
//  razorpay multi-library sample
//
//  Created by Vivek Rajesh Shindhe on 03/02/26.
//

import UIKit
import Razorpay
import WebKit

class ViewController: UIViewController {
    
    private var standardCheckout: RazorpayCheckout?
    private var customCheckout: RazorpayCheckout?
    

    @IBAction func standardCheckoutButton(_ sender: Any) {
        var checkoutPayload = [
               "name": "Razorpay Corp",
               "description": "Demoing Charges",
               "currency": "INR",
               "amount":"100",
               "prefill":[
                    "contact":"9731585653",
                    "email":"test@razorapy.com"
               ]
        ] as [String : Any]
        standardCheckout?.open(checkoutPayload)
    }
    @IBAction func customGetCardNetwork(_ sender: Any) {
        var cardNetwork = customCheckout?.getCardNetwork(fromCardNumber: "4111111111111111") ?? "unknown"
        self.presentAlert(title: "Custom Checkout - Get Card Network Number", message: cardNetwork)
    }
    
    private func presentAlert(title: String, message: String){
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        let okAction = UIAlertAction(title: "OK",
                                     style: .default,
                                     handler: nil)
        alert.addAction(okAction)
        present(alert, animated: true)
    }
    
    @IBAction func customGetCardNetworkLength(_ sender: Any) {
        var cardNetworkLength = customCheckout?.getCardNetworkLength(ofNetwork: "visa")
        self.presentAlert(title: "Custom Checkout - Get Card Network Length", message: String(cardNetworkLength ?? -1))
    }
    
    @IBAction func customGetAppsWhichSupportUPI(_ sender: Any) {
        RazorpayCheckout.getAppsWhichSupportUpi{ (upiApps) in
            if(!upiApps.isEmpty){
                print(upiApps)
                self.presentAlert(title: "Custom Checkout - Get Apps Which Support UPI", message: "Found UPI Apps. Logged")
            }else{
                self.presentAlert(title: "Custom Checkout - Get Apps Which Support UPI", message: "No UPI Apps found on the device")
            }
            
        }
    }
    
    @IBAction func customSubmit(_ sender: Any) {
        var customCheckoutPayload = [
            
                "amount": 100,
                "currency": "INR",
                "contact": "9999999999",
                "email": "a@a.com",
                "method": "upi",
                "vpa": "failure@razorpay"
            
        ] as [String : Any]
        
        self.webView.isHidden = false
        customCheckout?.authorize(customCheckoutPayload)
        
    }
    
    @IBOutlet weak var webView: WKWebView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        //standard checkout initialization
        standardCheckout = RazorpayCheckout.initWithKey("rzp_live_ILgsfZCZoFIKMb", andDelegateWithData: self)
        //custom checkout initialization
        customCheckout = RazorpayCheckout.initWithKey("rzp_live_ILgsfZCZoFIKMb", andDelegate: self, withPaymentWebView: self.webView)
        
        
    
    }


}

extension ViewController: RazorpayPaymentCompletionProtocolWithData{
    func onPaymentError(_ code: Int32, description str: String, andData response: [AnyHashable : Any]?) {
        self.webView.isHidden = true
        self.presentAlert(title: "PaymentError - With Data", message: str)
    }
    
    func onPaymentSuccess(_ payment_id: String, andData response: [AnyHashable : Any]?) {
        self.webView.isHidden = true
        self.presentAlert(title: "Payment Success - With Data", message: payment_id)
    }

}

extension ViewController: RazorpayPaymentCompletionProtocol{
    func onPaymentError(_ code: Int32, description str: String) {
        self.webView.isHidden = true
        self.presentAlert(title: "Payment Error", message: str)
    }
    
    func onPaymentSuccess(_ payment_id: String) {
        self.webView.isHidden = true
        self.presentAlert(title: "Payment Success", message: payment_id)
    }
    
    
}
