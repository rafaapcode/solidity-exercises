// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;


contract Marketplace {
    
    struct Product {
        uint256 id;
        string name;
        uint256 price;
        address payable owner;
        bool purchased;
    }

    uint256 productCount;
    
    mapping(uint256 => Product) public products;

    constructor() {
        productCount = 0;
    }

    function createProduct(string memory _name, uint256 _price) public  {
        require(bytes(_name).length > 0, "Insert a valid product name");
        require(_price > 0, "Price must be differente than zero");

        products[productCount] = Product(productCount, _name, _price, payable(msg.sender), false);
        productCount++;
    }

    function purchaseProduct(uint256 _id) public payable {
        require(_id < productCount && _id >= 0, "Product not found");
        Product memory _product = products[_id];
        address payable _seller = _product.owner;

        require(msg.sender != _seller, "The seller must not be the purchaser");
        require(msg.value >= _product.price, "Insufficient funds");
        require(!_product.purchased, "Product already sold");

        uint256 refund = 0;

        if(msg.value > _product.price) {
            refund = msg.value - _product.price;
        }

        _product.owner = payable(msg.sender);
        _product.purchased = true;
        products[_id] = _product;

        if(refund > 0) {
            payable(address(_seller)).transfer(msg.value - refund);
            payable(msg.sender).transfer(refund);
        } else {
            payable(address(_seller)).transfer(msg.value);
        }
    }

}