// Sign-in tests: happy path and unhappy paths.
const password = "fruit-pass-123";
const email = `signin${Date.now()}@example.com`;

describe("Customer sign in", () => {
  // Create an account once, then sign out so each test starts signed out.
  before(() => {
    cy.visit("/customers/sign_up");
    cy.get("#customer_first_name").type("Sam");
    cy.get("#customer_last_name").type("Shopper");
    cy.get("#customer_email").type(email);
    cy.get("#customer_street_address").type("123 Portage Avenue");
    cy.get("#customer_city").type("Winnipeg");
    cy.get("#customer_province_id").select("Manitoba");
    cy.get("#customer_postal_code").type("R3C 1A1");
    cy.get("#customer_password").type(password);
    cy.get("#customer_password_confirmation").type(password);
    cy.get("input[type=submit][value='Sign up']").click();
    cy.contains("button", "Sign out").click();
  });

  const signIn = (emailAddress, pass) => {
    cy.visit("/customers/sign_in");
    cy.get("#customer_email").type(emailAddress);
    cy.get("#customer_password").type(pass);
    cy.get("input[type=submit][value='Sign in']").click();
  };

  it("signs in with the correct password (happy path)", () => {
    signIn(email, password);
    cy.contains("Signed in successfully.");
    cy.contains("My orders");
  });

  it("signs out again", () => {
    signIn(email, password);
    cy.contains("button", "Sign out").click();
    cy.contains("Signed out successfully.");
    cy.contains("Sign in");
  });

  it("shows an error for a wrong password", () => {
    signIn(email, "not-the-password");
    cy.contains("Invalid Email or password.");
  });

  it("shows an error for an unknown email address", () => {
    signIn("nobody@example.com", password);
    cy.contains("Invalid Email or password.");
  });

  it("sends signed-out visitors to the sign-in page when they open checkout", () => {
    cy.visit("/checkout/new");
    cy.url().should("include", "/customers/sign_in");
  });
});
