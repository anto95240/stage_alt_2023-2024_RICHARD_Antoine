<template>
  <div class="home-container bg-lightgreen rounded-4 d-flex p-0">
    <div class="home-welcome rounded-4 bg-white">
      <h3>Bienvenue</h3>
    </div>
    <div class="home-actions d-flex flex-column gap-5">
      <button type="button" class="btn btnHome text-white rounded-3" @click="navigateToLogin('student')">Étudiant</button>
      <button type="button" class="btn btnHome text-white rounded-3" @click="navigateToLogin('teacher')">Intervenant</button>
    </div>        
  </div>
</template>

<script>
export default {
  name: 'HomePage',
  mounted() {
    document.title = 'Home | EduCool'
  },
  methods: {
    navigateToLogin(role) {
      this.$router.push({ name: 'LoginPage', params: { role } });
    }
  }
}
</script>

<style scoped>
.home-container {
  width: min(600px, calc(100% - 2rem));
  min-height: 300px;
  margin: clamp(2rem, 12vh, 8rem) auto;
}

.bg-lightgreen { 
  background-color: var(--auth-background);
}

.home-welcome {
  flex: 1;
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 2rem;
  box-shadow: 0px 0px 10px 2px rgba(0, 0, 0, 0.25);
}

.home-actions {
  flex: 1;
  justify-content: center;
  padding: 2rem;
}

.btnHome:hover{
    background-color: #115e59;
}

.btnHome{
    width: 100%;
    background-color: #0f766e;
    border-color: #0f766e;
    box-shadow: 4px 4px 4px rgba(0, 0, 0, 0.25);
}

@media (max-width: 576px) {
  .home-container {
    flex-direction: column;
  }

  .home-welcome,
  .home-actions {
    width: 100%;
  }

  .home-welcome {
    min-height: 140px;
  }
}
</style>
