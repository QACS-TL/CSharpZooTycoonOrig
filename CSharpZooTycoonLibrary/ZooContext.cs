using Microsoft.EntityFrameworkCore;

namespace CSharpZooTycoonLibrary
{
    public class ZooContext : DbContext
    {
        public DbSet<Animal> Animals { get; set; }

        protected override void OnModelCreating(ModelBuilder modelBuilder)
        {
            modelBuilder.Entity<Animal>()
                .HasDiscriminator<string>("AnimalType")
                .HasValue<Dog>("Dog")
                .HasValue<Cat>("Cat")
                .HasValue<Bird>("Bird");
        }

        protected override void OnConfiguring(DbContextOptionsBuilder options)
        {
            options.UseSqlServer("Data Source=(local);Initial Catalog=ZooTycoon;trusted_connection=true;Encrypt=False");
        }
    }
}
