// SPDX-License-Identifier: MIT
pragma solidity ^0.8.17;

contract Marketplace {
    uint public productCount;

    struct Product {
        uint id;
        string name;
        uint price; 
        address payable seller;
        bool sold;
    }

    mapping(uint => Product) public products;

    mapping(address => bool) public isSeller;

    event SellerRegistered(address indexed seller);
    event ProductAdded(uint indexed productId, string name, uint price, address indexed seller);
    event ProductBought(uint indexed productId, address indexed buyer, address indexed seller, uint amount);

    function registerSeller() external {
        require(!isSeller[msg.sender], "Already a seller");
        isSeller[msg.sender] = true;
        emit SellerRegistered(msg.sender);
    }

    function addProduct(string calldata _name, uint _price) external {
        require(isSeller[msg.sender], "Not a registered seller");
        require(_price > 0, "Price must be > 0");

        productCount += 1;
        products[productCount] = Product({
            id: productCount,
            name: _name,
            price: _price,
            seller: payable(msg.sender),
            sold: false
        });

        emit ProductAdded(productCount, _name, _price, msg.sender);
    }

    function buyProduct(uint _id) external payable {
        Product storage p = products[_id];
        require(p.id == _id && p.id != 0, "Product does not exist");
        require(!p.sold, "Product already sold");
        require(msg.value == p.price, "Send exact price");
        require(msg.sender != p.seller, "Seller cannot buy own product");

        p.sold = true;

        (bool success, ) = p.seller.call{value: msg.value}("");
        require(success, "Transfer to seller failed");

        emit ProductBought(_id, msg.sender, p.seller, msg.value);
    }

    function getProduct(uint _id) external view returns (uint id, string memory name, uint price, address seller, bool sold) {
        Product memory p = products[_id];
        return (p.id, p.name, p.price, p.seller, p.sold);
    }
}
