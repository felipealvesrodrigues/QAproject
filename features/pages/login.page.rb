class LoginPage < SitePrism::Page

    set_url ''
    element :emailField, :xpath, "/html/body/div[1]/div[2]/div/div/main/article/div/div[1]/div/div/div[2]/div/div[1]/div/div[3]/div/div/div/form/div[3]/input"
    element :passwordField, :id, "uabb-password-field"
    element :loginButton, :xpath, "/html/body/div[1]/div[2]/div/div/main/article/div/div[1]/div/div/div[2]/div/div[1]/div/div[3]/div/div/div/form/div[7]/div/button"
    element :invalidUser, :xpath, "/html/body/div[1]/div[2]/div/div/main/article/div/div[1]/div/div/div[2]/div/div[1]/div/div[3]/div/div/div/form/div[1]/div/label"


    def userLogin(email, password)
      emailField.set (email)
      passwordField.set (password)
      loginButton.click
    end

    def checkInvalidUser
      expect(invalidUser.text).to eql "The Username you have entered is invalid"
    end
end 