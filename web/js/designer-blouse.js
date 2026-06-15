const BLOUSES = [

{
    id:'B001',
    name:'Royal Bridal Blouse',
    category:'silk',
    fabric:'Silk',
    price:1200,
    image:'images/blouse1.jpg'
},

{
    id:'B002',
    name:'Premium Silk Designer',
    category:'silk',
    fabric:'Silk',
    price:1500,
    image:'images/blouse2.jpg'
},

{
    id:'B003',
    name:'Zari Wedding Collection',
    category:'zari',
    fabric:'Silk',
    price:2200,
    image:'images/blouse3.jpg'
},

{
    id:'B004',
    name:'Classic Cotton Wear',
    category:'cotton',
    fabric:'Cotton',
    price:900,
    image:'images/blouse4.jpg'
},

{
    id:'B005',
    name:'Georgette Party Wear',
    category:'georgette',
    fabric:'Georgette',
    price:1300,
    image:'images/blouse5.jpg'
},

{
    id:'B006',
    name:'Embroidery Special',
    category:'embroidery',
    fabric:'Silk',
    price:1800,
    image:'images/blouse6.jpg'
},

{
    id:'B007',
    name:'Luxury Wedding Blouse',
    category:'zari',
    fabric:'Silk',
    price:2500,
    image:'images/blouse7.jpg'
},

{
    id:'B008',
    name:'Modern Designer Pattern',
    category:'silk',
    fabric:'Silk',
    price:1650,
    image:'images/blouse8.jpg'
}

];

let selectedBlouse = null;

/* ===========================
   Render Blouses
=========================== */

function renderBlouses(filter = "all") {

    const grid = document.getElementById("blouseGrid");

    if(!grid) return;

    const filtered =
        filter === "all"
        ? BLOUSES
        : BLOUSES.filter(b => b.category === filter);

    grid.innerHTML = "";

    filtered.forEach(b => {

        grid.innerHTML += `

        <div class="card mb-4 blouse-card"
             onclick="selectBlouse('${b.id}')"
             style="
             background:rgba(255,255,255,0.05);
             border:1px solid rgba(255,255,255,0.1);
             border-radius:20px;
             overflow:hidden;
             cursor:pointer;">

            <div class="blouse-thumbnail">

                <img src="${b.image}"
                     alt="${b.name}"
                     style="
                     width:100%;
                     height:250px;
                     object-fit:cover;">

            </div>

            <div class="p-3">

                <h5>${b.name}</h5>

                <p style="opacity:.8">
                    ${b.fabric}
                </p>

                <h6 style="
                    color:#ff6b9d;
                    font-weight:700;">
                    ₹${b.price}
                </h6>

            </div>

        </div>

        `;

    });

}

/* ===========================
   Select Blouse
=========================== */

function selectBlouse(id){

    selectedBlouse =
        BLOUSES.find(
            b => b.id === id
        );
document.getElementById("designName").value =
    selectedBlouse.name;

document.getElementById("price").value =
    selectedBlouse.price;

    const preview =
        document.getElementById(
            "selectedPreview"
        );

    if(!preview) return;

    preview.innerHTML = `

        <img src="${selectedBlouse.image}"
             style="
             width:100%;
             max-height:180px;
             object-fit:cover;
             border-radius:15px;
             margin-bottom:12px;">

        <div class="preview-name">
            ${selectedBlouse.name}
        </div>

        <div style="
        color:rgba(255,255,255,0.6);
        font-size:14px;">

            ${selectedBlouse.fabric}
            •
            ₹${selectedBlouse.price}

        </div>

    `;

}

/* ===========================
   Filters
=========================== */

window.addEventListener("DOMContentLoaded", () => {

    renderBlouses();

    const filterBar =
        document.getElementById(
            "filterBar"
        );

    if(filterBar){

        filterBar.addEventListener(
            "click",
            function(e){

                const btn =
                    e.target.closest(
                        ".filter-btn"
                    );

                if(!btn) return;

                document
                .querySelectorAll(
                    ".filter-btn"
                )
                .forEach(x =>
                    x.classList.remove(
                        "active"
                    )
                );

                btn.classList.add(
                    "active"
                );

                renderBlouses(
                    btn.dataset.filter
                );

            }
        );

    }

});

/* ===========================
   WhatsApp Order
=========================== */

function placeOrder(){

    if(!selectedBlouse){

        alert(
            "Please select a blouse design first."
        );

        return;
    }

    const mobile =
        document.getElementById(
            "mobileNum"
        ).value;

    const name =
        document.getElementById(
            "custName"
        ).value;

    const message =

`Hello TailorCraft,

Customer Name : ${name}

Mobile Number : ${mobile}

Selected Design :
${selectedBlouse.name}

Price :
₹${selectedBlouse.price}

Please contact me regarding this order.

Thank You`;

    window.open(

        "https://wa.me/919876543210?text=" +
        encodeURIComponent(message),

        "_blank"

    );

}