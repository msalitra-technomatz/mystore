








// app/javascript/controllers/duration_controller.js
import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static values = { conversionId: Number } // Track conversion, not search

  connect() {
    this.startTime = Date.now()
  }
  

   disconnect() {
     const duration = Math.round((Date.now() - this.startTime) / 1000)
    
     if (this.conversionIdValue && duration > 0) {
       const url = `/conversions/${this.conversionIdValue}/track_duration`
       const data = JSON.stringify({ duration: duration })
      
       navigator.sendBeacon(url, data)
     }
   }

}
