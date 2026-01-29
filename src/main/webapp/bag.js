let totalPrice = 0;

function displayBagItems() {
    let tableBody = document.querySelector('#bagTable tbody');
    let innerHTML = '';
    let priceEle = document.querySelector('#price-summary');
    totalPrice = 0; 

    bagItems.forEach((item, index) => {
        let itemData = items.find(i => i.name === item.name);
        let price = parseFloat(itemData.price.replace(/[^0-9.-]+/g, ""));
        let quantity = parseInt(item.quantity, 10);
        let amount = (price * quantity).toFixed(2);

        console.log(`Adding item to table: ${item.name}, Quantity: ${item.quantity}, Amount: ${amount}`);
        innerHTML += `<tr>
                        <td>${item.name}</td>
                        <td>${item.quantity}</td>
                        <td>$${amount}</td>
                        <td><button class="btn btn-danger" onclick="deleteItem(${index})">Delete</button></td>
                      </tr>`;
        totalPrice += parseFloat(amount);
    });

    tableBody.innerHTML = innerHTML;
    priceEle.innerHTML = `
        <div class="totalamt" style="font-size:20px; font-weight:600; color:#232121cb;">
            Total Amount: <span style="color:#0ff11ecb;">${totalPrice}$</span>
        </div>
        <button type="button" class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#exampleModal" style="margin:30px; width:175px; height:40px; border-radius: 30px; background-color: #e41a78cb;; font-size:18px; font-weight:600;">
            Pay Now
        </button>

        <div class="modal fade" id="exampleModal" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-header">
                        <h1 class="modal-title fs-5" id="exampleModalLabel">Enter Payee Details</h1>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        <form id="paymentForm" action="CryptoServlet" method="post">
                            <label for="firstname">Full Name:</label>
                            <input type="text" id="firstname" name="firstname" placeholder="Enter your full name" required>

                            <label for="lastname">Phone no:</label>
                            <input type="text" id="lastname" name="lastname" placeholder="Enter your phone number" required>

                            <label for="email">Email:</label>
                            <input type="email" id="email" name="email" placeholder="Enter your email address" required>
	
							                     <label for="pass">Password:</label>
							                        <input type="password" id="pass" name="password" placeholder="Create Password" required>

		
                            <div class="payment-method">
                                <label>Select Payment Method:</label><br><br>
                                <input type="radio" id="creditcard" name="payment" value="creditcard" checked>
                                <label for="creditcard">Credit Card</label>

                                <input type="radio" id="paypal" name="payment" value="paypal" style="margin-left:10px;">
                                <label for="paypal">PayPal</label>
                            </div>

                            <input type="hidden" id="cryptoData" name="cryptoData">

                            <button type="submit" class="btn btn-primary" style="margin-top: 10px;">Submit</button>
                        </form>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                    </div>
                </div>
            </div>
        </div>
    `;
}

function updateHiddenFields() {
    const cryptoData = bagItems.map((item, index) => 
        `cryptoName[${index}]=${encodeURIComponent(item.name)}&quantity[${index}]=${encodeURIComponent(item.quantity)}`
    ).join('&');

    document.querySelector('#cryptoData').value = cryptoData;
}
 
function deleteItem(index) {
    bagItems.splice(index, 1);
    localStorage.setItem('bagItems', JSON.stringify(bagItems));
    displayBagItems();
}

document.addEventListener('DOMContentLoaded', () => {
    displayBagItems();

    document.querySelector('.btn-primary[data-bs-toggle="modal"]').addEventListener('click', () => {
        updateHiddenFields();
    });
});
