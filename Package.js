let list = document.querySelectorAll('.list .item');
list.forEach(item => {
    item.addEventListener('click', function(event) {
        if (event.target.classList.contains('add')) {
            var itemNew = item.cloneNode(true);
            let checkIsset = false;

            let listCart = document.querySelectorAll('.cart .item');
            listCart.forEach(cart => {
                if (cart.getAttribute('data-key') == itemNew.getAttribute('data-key')) {
                    checkIsset = true;
                    cart.classList.add('danger');
                    setTimeout(function() {
                        cart.classList.remove('danger');
                    }, 1000);
                }
            });
            if (checkIsset == false) {
                let cartList = document.querySelector('.cart .listCart');
                cartList.appendChild(itemNew);
                
                // Scroll to the newly added item
                itemNew.scrollIntoView({ behavior: "smooth", block: "end" });
            }

        }
    });
});

function Remove($key) {
    let listCart = document.querySelectorAll('.cart .item');
    listCart.forEach(item => {
        if (item.getAttribute('data-key') == $key) {
            item.remove();
            return;
        }
    });
}

let bookingItems = []; // Array to store booked items

function addToCart(packageID, packageName, price) {
    // Check if package is already booked
    let existingItem = bookingItems.find(item => item.packageID === packageID);
    
    if (existingItem) {
        existingItem.quantity++;
    } else {
        bookingItems.push({
            packageID: packageID,
            packageName: packageName,
            price: price,
            quantity: 1
        });
    }

    refreshBookingTable();
}

function refreshBookingTable() {
    let tableBody = document.querySelector("#booking-table tbody");
    tableBody.innerHTML = '';

    let totalPrice = 0;

    bookingItems.forEach(item => {
        let row = `
            <tr>
                <td>${item.packageName}</td>
                <td>${item.quantity}</td>
                <td>RM${item.price.toFixed(2)}</td>
                <td><button onclick="removeFromCart(${item.packageID})">Remove</button></td>
            </tr>
        `;
        tableBody.innerHTML += row;
        totalPrice += item.price * item.quantity;
    });

    document.querySelector("#total-price").innerText = `RM${totalPrice.toFixed(2)}`;
}

function removeFromCart(packageID) {
    bookingItems = bookingItems.filter(item => item.packageID !== packageID);
    refreshBookingTable();
}

function submitBooking() {
    // Prepare data to send to server
    let data = {
        bookingItems: bookingItems
    };

    // Send data to server-side servlet for processing
    fetch('BookServlet', {
        method: 'POST',
        headers: {
            'Content-Type': 'application/json',
        },
        body: JSON.stringify(data),
    })
    .then(response => response.json())
    .then(data => {
        // Handle response from server if needed
        console.log('Booking submitted successfully:', data);
        // Optionally, redirect to a confirmation page or clear bookingItems array
        bookingItems = [];
        refreshBookingTable();
    })
    .catch((error) => {
        console.error('Error:', error);
    });
}
