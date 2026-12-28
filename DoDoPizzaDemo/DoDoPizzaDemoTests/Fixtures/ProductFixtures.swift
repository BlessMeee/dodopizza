enum ProductFixtures {
    static let emptyJSON = "[]"

    static let validJSON = """
    [
        {
            "name": "Пепперони",
            "detail": null,
            "price": 599,
            "image": "",
            "options": null,
            "toppings": null
        }
    ]
    """

    static let invalidJSON = "invalid json"
}

