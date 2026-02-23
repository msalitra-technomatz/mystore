


import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["stripeBox"]

  initialize() {
    this.isSubmitting = false // The gatekeeper flag
  }



  connect() {
    const config = document.getElementById('stripe-config').dataset
    this.handler = StripeCheckout.configure({
      key: config.key,
      locale: 'auto',
      token: (token) => {
        this.isSubmitting = true 
        this.submitFormWithToken(token)
      }
    })
  }

  toggle(event) {
    this.stripeBoxTarget.style.display = (event.target.value === "Online") ? "block" : "none"
  }

  submit(event) {
    const paymentMethod = this.element.querySelector('input[name="order[payment_method]"]:checked')?.value
    if (this.isSubmitting) return 
    if (paymentMethod === "Online") {
      event.preventDefault() 

      const config = document.getElementById('stripe-config').dataset
       console.log("Submission")      
      this.handler.open({
        name: config.name,
        amount: config.amount
      })
    }
  }


submitFormWithToken(token) {
  const form = this.element

  const hiddenInput = document.createElement('input');
  hiddenInput.type = 'hidden';
  hiddenInput.name = 'stripeToken';
  hiddenInput.value = token.id;
  form.appendChild(hiddenInput);

  form.requestSubmit();

  }
}




