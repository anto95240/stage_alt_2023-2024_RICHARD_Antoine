<template>
  <main class="logout-page">
    <section class="logout-card">
      <h1>Déconnexion réussie</h1>
      <p>Vous êtes maintenant déconnecté.</p>
      <button class="btn btnLogout rounded-3" type="button" @click="navigateToHome">Retour à l'accueil</button>
    </section>
  </main>
</template>

<script>
  export default {
    name: 'LogOut',
    props: ['role'],
    mounted() {
      document.title = 'Logout | EduCool'
    },
    methods: {
      navigateToHome() {
        this.$router.push({ name: 'HomePage', params: { role: this.role } });
      }
    }
  }
</script>

<style scoped>
.logout-page {
  display: grid;
  min-height: 100vh;
  padding: 1.5rem;
  place-items: center;
}

.logout-card {
  width: min(32rem, 100%);
  padding: clamp(2rem, 6vw, 3.5rem);
  border: 1px solid #a9d8b8;
  border-radius: 1rem;
  background: var(--auth-background);
  box-shadow: 0 0.75rem 2rem rgb(18 48 71 / 12%);
  color: #1f2937;
  text-align: center;
}

.logout-card h1 {
  margin-bottom: 0.75rem;
  font-size: clamp(1.5rem, 5vw, 2rem);
}

.logout-card p {
  margin-bottom: 1.5rem;
}

.btnLogout {
  border-color: #0f766e;
  background: #0f766e;
  color: #ffffff;
}

.btnLogout:hover,
.btnLogout:focus-visible {
  border-color: #115e59;
  background: #115e59;
  color: #ffffff;
}
</style>
