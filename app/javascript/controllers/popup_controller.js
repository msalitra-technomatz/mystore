// app/javascript/controllers/popup_controller.js






















import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["rootPopup", "popupContent"]

  connect() {
    this.initClickOutsideEventListener()
  }

  initClickOutsideEventListener() {
    this.rootPopupTarget.addEventListener("click", (event) => {
      if (!this.popupContentTarget.contains(event.target)) {
        this.closePopup()
      }
    })
  }

  // open popup
  openPopup() {
    console.log("open-up")
    this.rootPopupTarget.classList.add("active")
  }

  // close popup
  closePopup() {
    this.rootPopupTarget.classList.remove("active")
  }
}
