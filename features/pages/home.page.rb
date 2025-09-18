class HomePage < SitePrism::Page

  
  element :myIcon, :id, "menu-item-42502"
  element :myCourses, :xpath, "/html/body/div[1]/div[4]/div/div/div[2]/div[2]/div[1]/div/div/div/div/div"
  element :fameHall , :xpath, "/html/body/div[1]/header/div/div/div[2]/div/div/div/div/div[2]/div/div/div/div[2]/nav/ul/li[7]/a/span"

  def checkLoginSuccessful
    expect(myIcon.text).to eql "Meu Painel"
    expect(myCourses.text).to eql "Meus Cursos"
    expect(fameHall.text).to eql "Hall da Fama"
  end

  
end