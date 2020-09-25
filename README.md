# README

This README would normally document whatever steps are necessary to get the
application up and running.

#### __Updates__
- 2020/08/04 Project started
- 2020/09/15 Deployed Staging Server

---
### __System Requirement__
  - __Backend__
    - Ruby version: *2.7.0*
    - Rails version: *6.0.3.2*
    - Main Database: *mysql:8.0.21*

---
### __System dependencies__
  - __[Docker](https://www.docker.com/) Environment__
      - Docker
      - Docker Compose

---
### __Server Environments__
  - __Development Server__
    - URL : [https://genoplan.mango-byte.com/](`https://genoplan.mango-byte.com/`)
  - __Staging Server__
    - URL : [http://54.255.9.53/](`http://54.255.9.53/`)
  - __Production Server__
    - URL : `xxx.xxx.xxx.xxx`

---
### __Configurations__
  
  __Rails__  
    `/config/environments/production.rb` file are for production environment.
    `/config/environments/staging.rb` files are for staging environment.
    `/config/environments/development.rb` files are for development and local environment.

  __.ENV__  
    `.env.production` files are for production environment.  
    `.env.staging` files are for staging environment.  
    `.env.development` files are for development environment.  
    `.env.local` files are for local environment.  

  __Docker__  
    There are several ways to deploy Rails projects but we recommend using __Docker__ and __Docker Compose__.  
    Go to [Docker](https://docs.docker.com/install/) for docker installation.  
    Go to [Docker Compose](https://docs.docker.com/compose/install/) for docker compose installation.  

  __Server__  
    `/config/puma.rb` is a configuration file for puma server.(Production only)  
    Take a look at [Puma](https://github.com/puma/puma) for more details.
    if you want to use <b>Nginx</b>,
    Please take a look at [Nginx](https://github.com/puma/puma/blob/master/docs/nginx.md) for more details.  

  __SSL__  
    There are several ways to setup SSL, in this project we are using [Let'sEncrypt](https://letsencrypt.org/)

---
### __Docker commands__
```ruby
##### Build Docker Images #####

# __for production__
docker-compose build
# __for staging__
docker-compose -f docker-compose.stage.yml build
# __for development__
docker-compose -f docker-compose.dev.yml build
# __for local__
docker-compose -f docker-compose.local.yml build
```

```ruby
##### Create Database #####

# __for production__
docker-compose run --rm api rake db:create
# __for staging__
docker-compose -f docker-compose.stage.yml run --rm api rake db:create
# __for development__
docker-compose -f docker-compose.dev.yml run --rm api rake db:create
# __for local__
docker-compose -f docker-compose.local.yml run --rm api rake db:create
```

```ruby
##### Initialize Database #####

# __for production__
docker-compose run --rm api rake db:migrate
docker-compose run --rm api rake db:seed
# __for staging__
docker-compose -f docker-compose.stage.yml run --rm api rake db:migrate
docker-compose -f docker-compose.stage.yml run --rm api rake db:seed
# __for development__
docker-compose -f docker-compose.dev.yml run --rm api rake db:migrate
docker-compose -f docker-compose.dev.yml run --rm api rake db:seed
# __for local__
docker-compose -f docker-compose.local.yml run --rm api rake db:migrate
docker-compose -f docker-compose.local.yml run --rm api rake db:seed


```

```ruby
##### Run Docker Containers #####

# __for production__
docker-compose up -d
# __for staging__
docker-compose -f docker-compose.stage.yml up -d
# __for development__
docker-compose -f docker-compose.dev.yml up -d
# __for local__
docker-compose -f docker-compose.local.yml up -d
```

---
### __DELAYED・CRON JOBS__
Make sure Cron is installed and running.
This project is using [whenever gem](https://github.com/javan/whenever) to monitor [Delayed_job](https://github.com/collectiveidea/delayed_job) process.
Run command `bundle exec whenever --update-crontab` to register scheduled jobs to cron.

There are 2 delayed jobs will be scheduled in this project. 

- RenewPromoCodeJob '0 * * * *'
- RemovePromoCodeJob '0 22 * * *'


```ruby
##### Generate swagger.yml #####

# __for development or test ONLY__
docker-compose -f docker-compose.local.yml run --rm api rails rswag RAILS_ENV=test
```

---
### __SWAGGER__
※SWAGGER is only for testing purpose on Development or Test Environment

```ruby
##### Generate swagger.yml #####

# __for development or test ONLY__
docker-compose -f docker-compose.local.yml run --rm api rails rswag RAILS_ENV=test
```
