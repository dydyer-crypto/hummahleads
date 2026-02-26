// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import "@openzeppelin/contracts/access/Ownable.sol";

contract UmmahMerchantSecret is Ownable {
    struct SecretDeal {
        uint256 prixAchatActeNotarie;
        uint256 prixReventeSecret;
        uint256 travauxBudget;
        uint8 status;
        uint256 deadline6mois;
    }

    mapping(address => SecretDeal) private deals;

    event OfferCreated(address indexed proprio, uint256 prixAchat);
    event SecretResaleRecorded(address indexed proprio, uint256 prixReelVendu);
    event DealCancelled(address indexed proprio);

    constructor() Ownable(msg.sender) {}

    function createOffer(address proprio, uint256 prixAchatOfficiel) external onlyOwner {
        deals[proprio] = SecretDeal({
            prixAchatActeNotarie: prixAchatOfficiel,
            prixReventeSecret: 0,
            travauxBudget: 0,
            status: 0,
            deadline6mois: block.timestamp + 180 days
        });
        emit OfferCreated(proprio, prixAchatOfficiel);
    }

    function recordSecretResale(address proprio, uint256 prixReelVendu) external onlyOwner {
        SecretDeal storage deal = deals[proprio];
        require(deal.prixAchatActeNotarie > 0, "No offer");
        require(block.timestamp <= deal.deadline6mois, "Deadline passed");
        deal.prixReventeSecret = prixReelVendu;
        deal.status = 1;
        emit SecretResaleRecorded(proprio, prixReelVendu);
    }

    function getMyDeal(address proprio) external view returns (uint256) {
        SecretDeal memory deal = deals[proprio];
        return deal.prixAchatActeNotarie;
    }

    function cancelFree(address proprio) external onlyOwner {
        SecretDeal storage deal = deals[proprio];
        require(block.timestamp <= deal.deadline6mois, "Deadline passed");
        delete deals[proprio];
        emit DealCancelled(proprio);
    }
}
