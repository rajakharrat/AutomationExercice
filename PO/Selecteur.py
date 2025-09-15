# Selecteur pour le test case 1 l'enregistrement
TEXT_ASSERT_PAGE =  "//img[@src='\static\images\home\logo.png']/@alt"
BUTTON_LOGIN = "//a[@href='/login']"
TEXT_ASSERT_CONNEXION="//h2[text()='New User Signup!']"
NAME_INPUT="//input[@data-qa='signup-name']"
EMAIL_INPUT="//input[@data-qa='signup-email']"
SIGNIN_BUTTON="//button[contains(text(),'Signup')]"
Text_ASSERT_FORMULAIRE="//b[text()='Enter Account Information']"
INPUT_TITLE="//input[@id='id_gender2']"
INPUT_NAME="//input[@id='name']"
INPUT_PASSWORD="//input[@id='password']"
INPUT_DAY_YEAR="//select[@id='years']"
INPUT_DAY_MONTH="//select[@id='months']"
INPUT_DAY_QUARTER="//select[@id='days']"
INPUT_CHECK="//input[@id='newsletter']"
INPUT_CHECK2="//input[@id='optin']"
INPUT_FIRST_NAME="//input[@id='first_name']"
INPUT_LAST_NAME="//input[@id='last_name']"
INPUT_COMPANY="//input[@id='company']"
INPUT_ADRESSE1="//input[@id='address1']"
INPUT_ADRESSE2="//input[@id='address2']"
INPUT_CONTRY="//select[@id='country']"
INPUT_STATE="//input[@id='state']"
INPUT_CITY="//input[@id='city']"
INPUT_CODE="//input[@id='zipcode']"
INPUT_NUMBER_PHONE="//input[@id='mobile_number']"
INPUT_BUTTON="//button[@data-qa='create-account']"
INPUT_ASSERT_TEXT="//b[text()='Account Created!']"
INPUT_BOUTON_CONTINUE="//a[@data-qa='continue-button']"
INPUT_VISIBILITY_COUNT="//a[contains(.,'Logged in as') and .//i[contains(@class,'fa-user')]]"
INPUT_DELETE_BUTTON="//a[@href='/delete_account']"
INPUT_ASSERT_TEXT_DELETE="//b[text()='Account Deleted!']"

# Selecteur pour le test case 2 la connexion reussite
INPUT_ASSERT_TEXT_CONNEXION_REUSSITE="//h2[contains(text(),'Login to your account')]"
INPUT_EMAIL="//input[@data-qa='login-email']"
#INPUT_PASSWORD="//input[@data-qa='login-password']"
INPUT_LOGIN="//button[contains(text(),'Login')]"
INPUT_ASSERT_MESSAGE_ERREUR="//p[text()='Your email or password is incorrect!']"


# Selecteur pour le test case déconnexion
INPUT_LOGOUT="//a[@href='/logout']"

# Selecteur pour le test case 5 enregistrement avec donnees existantes
INPUT_EMAIL_EXISTANT="//p[text()='Email Address already exist!']"

# Selecteur pour le test case 6 contactUS
INPUT_CONTACT="//a[@href='/contact_us']"
INPUT_ASSERT_CONTACT="//h2[text()='Get In Touch']"
INPUT_NAME_CONTACT="//input[@data-qa='name']"
INPUT_EMAIL_CONTACT="//input[@data-qa='email']"
INPUT_SUBJECT_CONTACT="//input[@data-qa='subject']"
INPUT_MESSAGE_CONTACT="//textarea[@id='message']"
INPUT_UPLOAD="//input[@type='file']"
INPUT_SUBMIT_CONTACT="//input[@data-qa='submit-button']"
INPUT_TEXT_ASSERT_CONTACT="//div[@class='status alert alert-success' and contains(text(),'Success!')]"
INPUT_HOME_CONTACT="//span[text()=' Home']"


# Selecteur pour le test case 8: affichage produit
INPUT_PRODUIT="//a[@href='/products']"
INPUT_ASSERT_PRODUCTS="//h2[text()='All Products']"
INPUT_LIST_PRODUCTS="//div[@class='features_items']"

INPUT_FIRST_PRODUCT="//a[@href='/product_details/1']"
INPUT_NAME_PRODUCTS="//h2[text()='Blue Top']"
INPUT_CATEGORY_PRODUCTS="//h2[text()='Category']"
INPUT_PRICE_PRODUCTS="//span[text()='Rs. 500']"
INPUT_AVAIBILITY_PRODUCTS="//p[b[text()='Availability:'] and contains(text(),'In Stock')]"
INPUT_CONDITION_PRODUCTS="//p[b[text()='Condition:'] and contains(text(),' New')]"
INPUT_BRAND_PRODUCTS="//p[b[text()='Brand:'] and contains(text(),' Polo')]"

#Selecteur pour test case 9: recherche de produit
INPUT_RECHERCHE="//input[@id='search_product']"
INPUT_BOUTON_RECHERCHE="//button[@id='submit_search']"
INPUT_PRODUCTS_RECHERCHER="//h2[text()='Searched Products']"
INPUT_CADRE_PRODUIT="//div[@class='productinfo text-center']"

#Selecteurpour test case 10: Souscription
INPUT_ASSERT_HOME="//a[i[@class='fa fa-home'] and contains(., 'Home')]"
INPUT_AVERIFIER="//h2[text()='Subscription']"
INPUT_EMAIL_SOUSCRIPTION="//input[@id='susbscribe_email']"
INPUT_SUBMIT_SOUSCRIPTION="//button[@id='subscribe']"
INPUT_ASSERT_SUCCES_SOUSCRIPTION="You have been successfully subscribed!"

#Selecteur test case 11: Souscription cart
INPUT_TEXT_CART="//a[normalize-space(text())='Cart']"

#Selecteur test case 12: Add cart
INPUT_TEXT_ADD1="//a[@data-product-id='1']/i[@class='fa fa-shopping-cart']"
INPUT_CONTINUE_SHOP="//div[@id='cartModal']//button[contains(@class,'close-modal')]"
INPUT_TEXT_ADD2="//div[@class='productinfo text-center']//a[@data-product-id='2']"
INPUT_TEXT_VIEW_CART="//a[@href='/view_cart']/u[text()='View Cart']"

#Selecteur test case 14: Register while checkout
INPUT_CART="//a[@href='/view_cart']"
INPUT_TEXT_CHECK="//a[@class='btn btn-default check_out']"
INPUT_LIEN_LOGIN="//a[@href='/login' and normalize-space()='Register / Login']"
INPUT_ADRS_A_VERIF="//ul[@id='address_delivery']//li[contains(@class,'address_address1')][1]"
INPUT_PRIX_TOTAL="//tr[.//b[normalize-space()='Total Amount']]//p[@class='cart_total_price']"
INPUT_PRIX_PROD="//td[@class='cart_total']/p[@class='cart_total_price']"
INPUT_PAYMENT="//a[@href='/payment']"
INPUT_NAME_CARD="//input[@data-qa='name-on-card']"
INPUT_NUMBER_CARD="//input[@data-qa='card-number']"
INPUT_CVC_CARD="//input[@data-qa='cvc']"
INPUT_EXMONTH_CARD="//input[@data-qa='expiry-month']"
INPUT_EXYY_CARD="//input[@data-qa='expiry-year']"

#Selecteur test case 13: verificaion quantite
INPUT_QTE="//input[@id='quantity']"
INPUT_ADD_CART="//button[normalize-space()='Add to cart']"

#Selecteur test case 18: Affichage catégory
INPUT_ASSERT_CATG="//h2[text()='Category']"
INPUT_LIEN_WOMEN="//a[@href='#Women']"
INPUT_FIRST_CATG="//a[@href='/category_products/1']"
INPUT_TEXT_ASSERT_CATG="//h2[text()='Women - Dress Products']"
INPUT_SUB_CATG_MEN="//a[@href='/category_products/3']"
INPUT_LIEN_MEN="//a[@href='#Men']"
INPUT_TEXT_ASSERT_CATG_MEN="//h2[text()='Men - Tshirts Products']"

#Selecteur test case 19: Affichage marque
INPUT_ASSERT_BRANDS="//h2[text()='Brands']"
INPUT_MARQ_POLO="//a[@href='/brand_products/Polo']"
INPUT_MARQ_HM="//a[@href='/brand_products/H&M']"

#Selecteur test case 20: Ajout au panier après recherche
INPUT_ADD_CART_RECHERCHE="//a[contains(@class,'add-to-cart')]"


#Selecteur test case 21: Ajout de review au detail produit
INPUT_NAME_REVIEW="//input[@id='name']"
INPUT_EMAIL_REVIEW="//input[@id='email']"
INPUT_REVIEW="//textarea[@id='review']"
INPUT_BUTTON_REVIEW="//button[@id='button-review']"

#Selecteur test case 22: Ajout produit recommende
INPUT_ASSERT_REC="//h2[text()='recommended items']"

#Selecteur test case 23: Ajout produit recommende
INPUT_FACTURE="//a[text()='Download Invoice']"
INPUT_CONT_FACT="//a[@data-qa='continue-button']"

#Selecteur test case 24: Button UP
INPUT_UP="//i[@class='fa fa-angle-up']"
INPUT_ASSERT_TEXT_UP="//h2[text()='Full-Fledged practice website for Automation Engineers']"