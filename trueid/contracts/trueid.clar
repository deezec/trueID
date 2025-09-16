;; Decentralized Identity Verification Smart Contract
;; Define the contract administrator
(define-constant system-admin 'ST1PQHQKV0RJXZFY1DGX8MNSNYVE3VGZJSRTPGZGM) ;; Replace with your address
;; Map to store user profiles
(define-map user-profiles principal {
    full-name: (string-utf8 100),
    contact-email: (string-utf8 100),
    is-validated: bool
})
;; Error codes
(define-constant ERR_ACCESS_DENIED (err u1001))
(define-constant ERR_PROFILE_EXISTS (err u1002))
(define-constant ERR_PROFILE_MISSING (err u1003))
;; Function to register profile
(define-public (create-profile (display-name (string-utf8 100)) (email-address (string-utf8 100)))
    (begin
        ;; Check if the caller already has a profile
        (asserts! (is-none (map-get? user-profiles tx-sender)) ERR_PROFILE_EXISTS)
       
        ;; Store the profile
        (map-set user-profiles tx-sender { full-name: display-name, contact-email: email-address, is-validated: false })
       
        ;; Return success
        (ok true)
    )
)
;; Function to validate profile (only callable by contract administrator)
(define-public (validate-profile (subject-user principal))
    (begin
        ;; Ensure only the contract administrator can validate profiles
        (asserts! (is-eq tx-sender system-admin) ERR_ACCESS_DENIED)
       
        ;; Check if the user exists
        (asserts! (is-some (map-get? user-profiles subject-user)) ERR_PROFILE_MISSING)
       
        ;; Update the validated status
        (map-set user-profiles subject-user (merge (unwrap! (map-get? user-profiles subject-user) ERR_PROFILE_MISSING) { is-validated: true }))
       
        ;; Return success
        (ok true)
    )
)
;; Function to get profile information
(define-read-only (retrieve-profile (subject-user principal))
    (begin
        ;; Fetch the profile
        (match (map-get? user-profiles subject-user)
            user-data (ok user-data)
            (err ERR_PROFILE_MISSING)
        )
    )
)
;; Function to remove profile (only callable by the user)
(define-public (remove-profile)
    (begin
        ;; Ensure the caller has a profile
        (asserts! (is-some (map-get? user-profiles tx-sender)) ERR_PROFILE_MISSING)
       
        ;; Delete the profile
        (map-delete user-profiles tx-sender)
       
        ;; Return success
        (ok true)
    )
)