import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ['availableStock', 'quantity', 'quantityError', 'addToCart', 'adjustStock']

  toggleActionButtons(event) {
    this._clearQuantityError()
    const { target } = event

    if (this.hasAddToCartTarget) this.addToCartTarget.disabled = (target?.value < 1)
    if (this.hasAdjustStockTarget) this.adjustStockTarget.disabled = (target?.value == 0)
  }

  addToCart(event) {
    event.preventDefault();

    const csrfToken = document.querySelector('meta[name="csrf-token"]').getAttribute('content')
    const itemId = this.element.dataset.itemId
    const quantity = this.quantityTarget.value

    if (this._checkStockAvailability(quantity)) {
      this._clearQuantityError()

      fetch('cart/add_item', {
          method: 'POST',
          headers: {
              'Accept': 'text/vnd.turbo-stream.html',
              'Content-Type': 'application/json',
              'X-CSRF-Token': csrfToken
          },
          body: JSON.stringify({ item_id: itemId, quantity: quantity })
      }).then(response => response.text())
        .then(turboStreamHtml => Turbo.renderStreamMessage(turboStreamHtml))
        .catch(error => console.error('Add to Cart failed:', error))
    } else {
      this._showQuantityError("Can't add more quantity than availability")
    }
  }

  _checkStockAvailability(quantity) {
    if (!this.hasAvailableStockTarget) return false;

    console.log(quantity, parseInt(this.availableStockTarget.innerHTML), quantity <= parseInt(this.availableStockTarget.innerHTML))
    return quantity <= parseInt(this.availableStockTarget.innerHTML)
  }

  _showQuantityError(message) {
    this.quantityErrorTarget.textContent = message;
    this.quantityErrorTarget.classList.remove('hidden');
    this.quantityTarget.classList.add('border-red-600', 'focus:ring-red-600');
  }

  _clearQuantityError() {
    this.quantityErrorTarget.textContent = '';
    this.quantityErrorTarget.classList.add('hidden');
    this.quantityTarget.classList.remove('border-red-600', 'focus:ring-red-600');
  }
}
