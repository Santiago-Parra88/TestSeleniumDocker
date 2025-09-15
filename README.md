# Instalacion del driver EN LA MAQUINA LOCAL

Se tiene que instalar segun la version de chrome que se tenga instalada en la maquina local

### Download a specific ChromeDriver version.
npx @puppeteer/browsers install chromedriver@140.0.7339.81


### Se corre el driver chrome en el puerto
### linux
chromedriver --port=9515 --allowed-origins='*' --allowed-ips='172.18.0.2' &
### windows
chromedriver --port=9515 --allowed-origins='*'
chromedriver --port=9515 --allowed-origins=* --whitelisted-ips=172.18.5.46


### Download a specific ChromeDriver version.
npx @puppeteer/browsers install chromedriver@122.0.6261.112
npx @puppeteer/browsers install chromedriver@140.0.7339.81
### reinstalar vesion chromedriver
npx @puppeteer/browsers uninstall chromedriver@140.0.7339.81

### Re
chromedriver.exe --version

140.0.7339.81
npm install -g chromedriver@122

npx @puppeteer/browsers list

### Se corre el driver chrome en el puerto
### linux
chromedriver --port=9515 --allowed-origins='*' --allowed-ips='' &
### Windows
chromedriver --port=9515 --allowed-origins=* --allowed-ips=

### Ejecutar Docker
docker compose up --build   

### Detener docker
docker compose down -v 