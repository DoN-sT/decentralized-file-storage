// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

/**
 * @title  DecentraVault
 * @notice Decentralized file storage registry on Polygon Amoy Testnet.
 *         Each wallet address maintains its own list of IPFS CIDs (hashes).
 *         Files are pinned off-chain via Pinata; only the CID reference is
 *         stored on-chain, keeping gas costs minimal.
 *
 * @dev    ABI used by the frontend (index.html):
 *           - uploadFile(string memory _cid) public
 *           - getUserFiles() public view returns (string[] memory)
 */
contract DecentraVault {

    // ─────────────────────────────────────────────────────────────
    //  STATE
    // ─────────────────────────────────────────────────────────────

    /// @dev Maps each user address to their list of stored IPFS CIDs.
    mapping(address => string[]) private userFiles;

    // ─────────────────────────────────────────────────────────────
    //  EVENTS
    // ─────────────────────────────────────────────────────────────

    /**
     * @notice Emitted whenever a user successfully stores a new file CID.
     * @param user  The wallet address of the uploader.
     * @param cid   The IPFS Content Identifier (CID / hash) of the pinned file.
     * @param index The zero-based index of the new CID in the user's list.
     */
    event FileUploaded(address indexed user, string cid, uint256 index);

    // ─────────────────────────────────────────────────────────────
    //  ERRORS
    // ─────────────────────────────────────────────────────────────

    /// @notice Thrown when an empty CID string is supplied.
    error EmptyCID();

    // ─────────────────────────────────────────────────────────────
    //  FUNCTIONS
    // ─────────────────────────────────────────────────────────────

    /**
     * @notice Store an IPFS CID on-chain for the calling wallet.
     * @dev    Appends the CID to the caller's personal list.
     *         Emits {FileUploaded}.
     * @param  _cid  The IPFS Content Identifier returned by Pinata after pinning.
     */
    function uploadFile(string memory _cid) public {
        // Validate: reject empty strings to prevent junk entries
        if (bytes(_cid).length == 0) revert EmptyCID();

        userFiles[msg.sender].push(_cid);

        emit FileUploaded(
            msg.sender,
            _cid,
            userFiles[msg.sender].length - 1
        );
    }

    /**
     * @notice Retrieve all IPFS CIDs stored by the calling wallet.
     * @dev    Returns an empty array if the caller has never uploaded a file.
     * @return An ordered array of IPFS CID strings belonging to msg.sender.
     */
    function getUserFiles() public view returns (string[] memory) {
        return userFiles[msg.sender];
    }

    /**
     * @notice Returns how many files the calling wallet has stored.
     * @dev    Useful for pagination in future UI versions.
     */
    function getFileCount() public view returns (uint256) {
        return userFiles[msg.sender].length;
    }
}
