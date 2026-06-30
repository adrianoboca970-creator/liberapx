# LiberaPX

<img src="readme_photos/infinitepx_sc4.png" height="300">

LiberaPX is a clone of 500px, a website for photographers to showcase their portfolio to others.

A fork of [InfinitePX](https://github.com/Cris415/infinitePX) rebranded as **LiberaPX**.

## Features

- Users can select and upload a photo
  - Add a title and description to the photo
- Users can search or create tags and them to a post
- Users can follow other users and view their photos in their home page
- Users can view photos posted by all users in the Discover page
- The latest photos are at the top of the feed
- Users have a profile where their photos are displayed

## Technologies

**Frontend**

- React/Redux, Javascript, Webpack

  - Manage information and create an interactive interface.

- SCSS/HTML
  - Structure information on the page for usability and attractiveness.

**Backend**

- Ruby on Rails

  - Manage user authentication
  - Secure user passwords with BCrypt
  - Enable API to deliver post and user data to frontend

- PostgreSQL
  - Store posts and user information

**Deployment**

> **Note:** This is a Ruby on Rails + PostgreSQL application. Vercel **does not support Rails apps** (no Ruby runtime, no PostgreSQL, no long-running server processes). The recommended deployment targets are:
>
> - **Render** (a `bin/render-build.sh` script is already included)
> - **Railway**
> - **Fly.io**
> - **Heroku**

## Local Development

```bash
bundle install
npm install
rails db:setup
rails server
```

In another terminal:

```bash
npm run webpack
```

Visit `http://localhost:3000`.
