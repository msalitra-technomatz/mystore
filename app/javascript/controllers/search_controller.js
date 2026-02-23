



import { Controller } from "@hotwired/stimulus"


export default class extends Controller {
  static targets= ["start", "end"]

  connect() {
    this.toggle
  }
  

  toggle(event) {
    console.log("loading")
  }

  toApplyFilter(event) {
    clearTimeout(this.timeout)
    this.timeout = setTimeout(() => {
      this.element.requestSubmit()
    }, 300)
  }
}


