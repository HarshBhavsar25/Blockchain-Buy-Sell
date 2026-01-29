var bagItems = JSON.parse(localStorage.getItem('bagItems')) || [];  
loadItems();

document.querySelector('#bagId').textContent = bagItems.length;

function loadItems() {
    let itemsContainer = document.querySelector('.items-container');
    let innerHTML = ``;
    items.forEach((crypto, index) => {
        let modalId = `exampleModal-${index}`;
        innerHTML += ` <div class="item-container">
                        <img alt="" src="${crypto.path}" class="item-image">
                        <div class="rank"> Rank : <span>${crypto.rank}</span></div>
                        <div class="name"> Name : <span>${crypto.name}</span> </div>
                        <div class="symbol">Symbol : <span>${crypto.symbol}</span> </div>
                        <div class="market-cap"> Market cap : <span>${crypto.marketcap}</span></div>
                        <div class="price">Price : <span>${crypto.price}</span></div>
                        <button class="add-bag" data-bs-toggle="modal" data-bs-target="#${modalId}">Add to Bag</button>
                        <!-- Modal -->
                        <div class="modal fade" id="${modalId}" tabindex="-1" aria-labelledby="exampleModalLabel-${index}" aria-hidden="true">
                          <div class="modal-dialog">
                            <div class="modal-content">
                              <div class="modal-header">
                                <h1 class="modal-title fs-5" id="exampleModalLabel-${index}">Enter Quantity</h1>
                                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                              </div>
                              <div class="modal-body">
                                Enter Quantity of ${crypto.name} to purchase : &nbsp; <input type="number" id="inputQnty-${index}" placeholder="Enter Quantity">
                              </div>
                              <div class="modal-footer">
                                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                                <button type="button" class="btn btn-primary" data-bs-dismiss="modal" onclick="addToBag('${crypto.name}', '${index}')">Submit</button>
                              </div>
                            </div>
                          </div>
                        </div>
                    </div>`;
    });
    itemsContainer.innerHTML = innerHTML;
}

function addToBag(cryptoName, index) {
    let qnty = document.querySelector(`#inputQnty-${index}`).value;
    document.querySelector(`#inputQnty-${index}`).value = '';
    alert(`${qnty} ${cryptoName}(s) successfully added to bag ✔`);
    bagItems.push({ name: cryptoName, quantity: qnty });

    localStorage.setItem('bagItems', JSON.stringify(bagItems));

  
    document.querySelector('#bagId').textContent = bagItems.length;
}


