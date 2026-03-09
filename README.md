# Mini Wallet Backend – Ruby on Rails
Por: [mang4746](https://gitlab.com/mang4746)

![Ruby](https://img.shields.io/badge/Ruby-3.4-red?logo=ruby&logoColor=white)

![Rails](https://img.shields.io/badge/Rails-8.1.2-cc0000?logo=rubyonrails&logoColor=white)

![PostgreSQL](https://img.shields.io/badge/PostgreSQL-Database-336791?logo=postgresql&logoColor=white)

![JWT](https://img.shields.io/badge/Auth-JWT-black?logo=jsonwebtokens&logoColor=white)

![RSpec](https://img.shields.io/badge/Test-RSpec-red?logo=rspec&logoColor=white)

![Docker](https://img.shields.io/badge/Deploy-Docker-2496ED?logo=docker&logoColor=white)

Mini Wallet Backend es una API REST desarrollada en Ruby on Rails que gestiona la lógica de negocio para una aplicación tipo wallet cripto/fiat, el cual permite:

- Registro y login
- Visualización de balances (FIAT y CRYPTO)
- Consulta de precios
- Simulación y confirmación de exchanges
- Historial de transacciones con paginación y filtros

Esta API es consumida por el frontend desarrollado en React: `https://gitlab.com/app-mini-wallet/mini-wallet-frontend-react`


## Stack

-   **Ruby on Rails 8**
-   **PostgreSQL**
-   Autenticación con **JWT**
-   Paginación con **Kaminari**
-   Testing con **RSpec**
-   Cache con `Rails.cache`
-   Variables de entorno con **dotenv**
-   Manejo de CORS con `rack-cors`

## Autenticación

Se implementa autenticación basada en **JWT (JSON Web Tokens)**:
-   Login genera un token firmado.
-   El token debe enviarse en los headers:
 `Authorization: Bearer <token>`
-   Los endpoints están protegidos mediante un `before_action :authorize_request`.
-   El endpoint `/health` es público.

El servicio encargado de generar y validar tokens es: 

    app/services/json_web_token.rb


## Arquitectura Backend

El backend sigue una arquitectura basada en:

**1. Controllers delgados**

Solo reciben request y delegan lógica a services.

**2. Service Layer**

Toda la lógica de negocio vive en:

    app/services/exchange/

Ejemplo:
-   `CreateExchange`
-   `ConfirmExchange`
-   `RejectExchange`
-   `ListExchanges`

Esto permite:
-   Separación de responsabilidades
-   Testing aislado
-   Código más mantenible

**3. Serializers**

Se utiliza un serializer específico para exchanges:

    app/serializers/exchange/currency_exchange_serializer.rb

Para controlar exactamente qué se expone al frontend.

**4. Manejo estandarizado de respuestas**

Todas las respuestas del backend siguen un formato unificado mediante:

    app/lib/http_response.rb

Ejemplo de respuesta exitosa:

    {  
     "success": true,  
     "code": 200,  
     "message": "OK",  
     "data": {...}  
    }

Ejemplo de error:

    {  
     "success": false,  
     "code": 422,  
     "message": "Saldo insuficiente",  
     "errors": null  
    }

Esto permite:
-   Manejo consistente de errores
-   Mejor integración frontend
-   Testing más claro

## Exchange (Core del proyecto)

El flujo del exchange está dividido en 3 servicios:
-   `CreateExchange` → crea exchange en estado `pending`
-   `ConfirmExchange` → mueve balances y marca como `completed`
-   `RejectExchange` → marca como `rejected`

Estados soportados:
-   `pending`
-   `completed`
-   `rejected`

Se validan:
-   Balance suficiente
-   Precisión decimal según moneda
-   Monedas distintas
-   Transacciones dentro de una transacción DB
    
## Integración API Externa (Pricing)

El proyecto consulta precios en tiempo real desde una API externa.
Servicio responsable:

    app/services/pricing/price_provider.rb

### Cache Implementado

Se utiliza `Rails.cache` para evitar llamadas innecesarias:

    Rails.cache.fetch("pricing_rates", expires_in:  5.minute) do  
      response  =  Net::HTTP.get(URI(API_URL))  
      JSON.parse(response)  
    end

Esto:
-   Reduce carga externa
-   Mejora performance
-   Evita depender constantemente del API externo
    

## Testing

Se utilizó **RSpec**.
Tipos de tests implementados:
-   Model specs
-   Service specs (especial foco en Exchange)
-   Request specs (endpoints protegidos y flujos reales)

Para correr los tests:

    bundle exec rspec


## Estructura Principal Backend

    app/  
     ├── controllers/  
     ├── models/  
     ├── services/  
     ├── serializers/  
     ├── lib/

Se aplica separación clara por dominios (`exchange`, `auth`, `pricing`, etc.).


## Decisiones Técnicas

1. Arquitectura basada en **Service Layer** para separar lógica de negocio de controllers.
2. Flujo de Exchange dividido en servicios independientes (Create, Confirm, Reject).
3. Uso de **transacciones DB** para garantizar consistencia financiera.
4. Autenticación **JWT stateless** para desacoplar frontend y backend.
5. Formato de respuesta unificado para consistencia en la API.
6. Uso de **serializers** para controlar el contrato expuesto.
7. Implementación de **cache** para optimizar consultas de pricing.
8. Testing en múltiples niveles: models, services y requests.


##  Setup – Entorno Development

**1. Clonar repositorio**

    git clone https://gitlab.com/app-mini-wallet/mini-wallet-backend-rails.git 
    cd mini-wallet-backend-rails

**2. Instalar dependencias**

    bundle install

**3. Variables de entorno**

Copiar archivo:

    cp .env.example .env

Configurar:

    PORT=3000
    FRONTEND_URL=http://localhost:5173
    PRICING_API_URL=https://api.de.precios.com
    JWT_SECRET=mi_clave_super_segura
    JWT_EXPIRATION=2h

**4.  Base de datos**

    rails db:create  
    rails db:migrate  
    rails db:seed    

**5. Ejecutar servidor**

    rails server



## Setup – Entorno Production (DOCKER)

**1. Verificar instalación:**

    docker --version  
    docker compose version

**2.  Clonar repositorio**

    git clone https://gitlab.com/app-mini-wallet/mini-wallet-backend-rails.git 
    cd mini-wallet-backend-rails

**5.  Generar SECRET_KEY_BASE**

    rails secret


Y colocarlo en docker-compose.yml:

    SECRET_KEY_BASE=valor_generado

**6.  Configuración docker-compose.yml**
    
Debes modificar estas variables según tu entorno real:

    POSTGRES_USER  
    POSTGRES_PASSWORD  
    POSTGRES_DB  
    DATABASE_URL  
    SECRET_KEY_BASE  
    FRONTEND_URL
    PRICING_API_URL
    JWT_SECRET
    JWT_EXPIRATION

**7.  Construir y levantar el entorno producción**

    docker compose up --build -d

La app quedará disponible en:

    http://localhost:3000

**8.  Ejecutar migraciones en Producción**
    
Si es primera vez que levantas el proyecto o no se ejecutaron las migraciones y sedeers debes correr:

    docker compose run web rails db:migrate
    docker compose run web rails db:seed

## Usuarios Demo

Después de ejecutar:

    rails db:seed

Se crean automáticamente los siguientes usuarios de prueba:

    #Usuario 1
    Email: miguel@example.com  
    Username: miguel
    #Usuario 2
    Email: maria@example.com  
    Username: maria
    #Usuario 3
    Email: pepito@example.com  
    Username: pepito
    
    Password para todos: Wallet-2026


## Deploy Demo Backend

Se puede visualizar en [mini-wallet-backend](https://mini-wallet-backend-rails.onrender.com/health) 