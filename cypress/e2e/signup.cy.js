// Sign-up tests: one happy path and several unhappy paths.
const password = "fruit-pass-123";
const uniqueEmail = () => `shopper${Date.now()}${Math.floor(Math.random() * 1000)}@example.com`;

const typeInto = (selector, text) => {
  if (text) {
    cy.get(selector).clear().type(text);
  }
};

// Fills in and submits the sign-up form. Pass overrides to break a field on purpose.
const signUp = (overrides = {}) => {
  const data = {
    first_name: "Sam",
    last_name: "Shopper",
    email: uniqueEmail(),
    street_address: "123 Portage Avenue",
    city: "Winnipeg",
    postal_code: "R3C 1A1",
    password,
    password_confirmation: password,
    ...overrides,
  };

  cy.visit("/customers/sign_up");
  typeInto("#customer_first_name", data.first_name);
  typeInto("#customer_last_name", data.last_name);
  typeInto("#customer_email", data.email);
  typeInto("#customer_street_address", data.street_address);
  typeInto("#customer_city", data.city);
  cy.get("#customer_province_id").select("Manitoba");
  typeInto("#customer_postal_code", data.postal_code);
  typeInto("#customer_password", data.password);
  typeInto("#customer_password_confirmation", data.password_confirmation);
  cy.get("input[type=submit][value='Sign up']").click();
  return data;
};

describe("Customer sign up", () => {
  it("creates an account and signs the customer in (happy path)", () => {
    signUp();
    cy.contains("Welcome! You have signed up successfully.");
    cy.contains("button", "Sign out");
  });

  it("rejects a password confirmation that does not match", () => {
    signUp({ password_confirmation: "something-else-999" });
    cy.contains("Password confirmation doesn't match Password");
    cy.contains("Create your account");
  });

  it("rejects a password that is too short", () => {
    signUp({ password: "abc", password_confirmation: "abc" });
    cy.contains("Password is too short");
  });

  it("rejects an invalid postal code", () => {
    signUp({ postal_code: "12345" });
    cy.contains("Postal code must look like R3C 1A1");
  });

  it("rejects an email address that is already taken", () => {
    const email = uniqueEmail();
    signUp({ email });
    cy.contains("button", "Sign out").click();
    signUp({ email });
    cy.contains("Email has already been taken");
  });
});
