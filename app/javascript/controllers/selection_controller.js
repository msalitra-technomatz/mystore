import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["checkbox", "userCheckbox", "submitBtn", "sendWishBtn", "buyAllLink"]

  connect() {
    this.toggle()
  }

  get selectedProductIds() {
    return this.checkboxTargets
      .filter(checkbox => checkbox.checked)
      .map(checkbox => checkbox.value)
  }



  get selectedUserIds() {
    return this.userCheckboxTargets
      .filter(checkbox => checkbox.checked)
      .map(checkbox => checkbox.value)
  }


  toggle() {
    const hasSelection = this.selectedProductIds.length > 0
    if (this.hasBuyAllLinkTarget) this.buyAllLinkTarget.classList.toggle("hidden", hasSelection);
    if (this.hasSubmitBtnTarget) this.submitBtnTarget.classList.toggle("hidden", !hasSelection);
    if (this.hasSendWishBtnTarget) this.sendWishBtnTarget.classList.toggle("hidden", !hasSelection);
  }

  getProductsIds(event) {
    const form = event.currentTarget 
    const ids = this.selectedProductIds

    if (ids.length === 0) {
      event.preventDefault()
      alert("Please select at least one product.")
      return
    }

    form.querySelectorAll('input[name="product_ids[]"]').forEach(el => el.remove())
    ids.forEach(id => this.createHiddenInput(form, "product_ids[]", id))
  }

  getUsersIds(event) {
    const form = event.currentTarget
    const userIds = this.selectedUserIds

    if (userIds.length === 0) {
      event.preventDefault()
      alert("Select at least one friend.")
      return
    }

    form.querySelectorAll('input[name="user_ids[]"]').forEach(el => el.remove())
    userIds.forEach(id => this.createHiddenInput(form, "user_ids[]", id))
    
    this.selectedProductIds.forEach(id => this.createHiddenInput(form, "product_ids[]", id))
  }

  createHiddenInput(form, name, value) {
    const input = document.createElement("input")
    input.type = "hidden"
    input.name = name
    input.value = value
    form.appendChild(input)
  }
}
