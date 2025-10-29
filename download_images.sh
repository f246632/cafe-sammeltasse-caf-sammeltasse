#!/bin/bash
# Download images from Google URLs

urls=(
"https://lh3.googleusercontent.com/gps-cs-s/AC9h4nrwOqisdLMjfdE3prxdpRL51h4HIWGV4WnyMMskHDbWz9dtxrDs-LDtiCxnaG6CJgDIWNCrLxTaxKcp7_ApWotdBfxUblj4jjhcJdmwcwIom---4r3XOiv8ml0_S8Qj8l_2dG4btg=w1920-h1080-k-no"
"https://lh3.googleusercontent.com/gps-cs-s/AC9h4nrO_FfOo9x5JrvuKI3YNJGCfeHt-FlDMH9qtt8tYafg0MXo2Vcq9TB31EJuE0F8v-xlJAjBcJ91o9Fr0fy38mGaLt2Ff6vzaCZfuDlBtrSiFYzvmsttRTf8OAxppSZc_yb6gf6p=w1920-h1080-k-no"
"https://lh3.googleusercontent.com/gps-cs-s/AC9h4nr2TiY-VqGTjMv5KMn76RKppuLtsIb08Ht7ZN13BXvKmumfSjdLhQA_3lbID3koxW8dkIBrkBhfkyPUuC5sapElmlaEDGaLL0QHDYVpP5fp9XeeTAT9TYonTzooeXivPRg56h24Iw=w1920-h1080-k-no"
"https://lh3.googleusercontent.com/gps-cs-s/AC9h4nq3DwAt1A82cqhWMAJqHRoJN7BpGEgQE5tLPmjH-hkJPFvPoLRUe5SKQddCAMVm6d6uWLftv5Qi1GyDHR6ZtouDTFS2v_7wy085-M7UUcPiUGyx95FsSoqfFCn5a6hxna0XAM2hvA=w1920-h1080-k-no"
"https://lh3.googleusercontent.com/gps-cs-s/AC9h4nqecy8ljOVzKSy5ryBNfOIIji5eOhviAjvC3n8CkYRSYQbczz63DPgaZscnrydhREx5hsf5ilzMDUGvcrjoqq7SWSniex4DAWU4LVCILEXGP8j0WpDKbN4rg0SIZNewZT6iZwc=w1920-h1080-k-no"
"https://lh3.googleusercontent.com/gps-cs-s/AC9h4npuwCNwrlEmWRFwJoWU3fsq2ZiuGvWBdDfodwaVJGKRMVdhIoVAQjbXJ2TWlYWBo2MJToRdBDiV92TGtQqJUPI6ubrf4RGmT465OkoN6dl9DppTcWLuOsVwXkS9tjS-dyUxGreo=w1920-h1080-k-no"
"https://lh3.googleusercontent.com/gps-cs-s/AC9h4nrJUzrx1O2s6hZa9Vsos1ZEorWBJIDW1hyiT7ObbRDP4lMqWGERG-YF2nAPHajIhDFO6y26y8QvldypWyogpAWlFU5y0WIjn8pTU5MUfcXjqyqRIHZlmvgHfvjen0hbTVOZWsY=w1920-h1080-k-no"
"https://lh3.googleusercontent.com/gps-cs-s/AC9h4noljFhHvCmIvteAeqgH6jeVzzkWEVgz2mLHuEEcrkGmfQo7aj0lYqd99JWkb5McPjAXMx6AZmq53SLoofVoajI9N8M4JnHJ5csgnaogMx4XITc4yvxituTIfnJvyG0aS2xXkF-4OQ=w1920-h1080-k-no"
"https://lh3.googleusercontent.com/gps-cs-s/AC9h4nrtGWU7BTD2Jn_h79OuzsnE_Cktss6s09lfe0-gVzoRYQRA7eRcGSCY6TbzY_2oDfnM70IyVvDIdlbIxzBULMOc2q97dW6zgnV0j_RiZVgWKGCnB6ONeVZfIj3h8FL1i0N88dY1fA=w1920-h1080-k-no"
"https://lh3.googleusercontent.com/gps-cs-s/AC9h4nqsrSjkvK4EycnJ8aX0Ku2aJvNix8rKvBurPvCHRkOMiMgVpyGKZ-h08xfn13Oq0MhIlF6KviKsjJO6xiK1Wl06T-pf7jPnTJNtq-I83ScEORm8w63MMW3HzzC6NweGvIRoprdUWg=w1920-h1080-k-no"
)

cd images/downloaded
counter=1
for url in "${urls[@]}"; do
  echo "Downloading image $counter..."
  curl -L -o "cafe-$counter.jpg" "$url" 2>/dev/null
  counter=$((counter + 1))
done
echo "Downloaded ${#urls[@]} images"
