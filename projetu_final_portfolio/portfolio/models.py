from django.db import models

# Create your models here.

class Profile(models.Model):
    full_name = models.CharField(max_length=150)
    photo = models.ImageField(upload_to='profile/')
    title = models.CharField(max_length=150)
    short_intro = models.TextField()
    biography = models.TextField()
    birth_date = models.DateField(blank=True, null=True)
    birth_place = models.CharField(max_length=150)
    email = models.EmailField()
    phone = models.CharField(max_length=30)
    about_description = models.TextField()

    def __str__(self):
        return self.full_name


class Education(models.Model):
    institution = models.CharField(max_length=200)
    level = models.CharField(max_length=100)
    start_year = models.IntegerField()
    end_year = models.CharField(max_length=20)

    def __str__(self):
        return f"{self.level} - {self.institution}"


class Skill(models.Model):
    name = models.CharField(max_length=100)
    proficiency = models.IntegerField(default=80)

    def __str__(self):
        return self.name


class Project(models.Model):
    title = models.CharField(max_length=200)
    description = models.TextField()
    image = models.ImageField(upload_to='projects/', blank=True, null=True)
    technology = models.CharField(max_length=200)
    project_link = models.URLField(blank=True, null=True)

    def __str__(self):
        return self.title


class Experience(models.Model):
    company = models.CharField(max_length=200)
    position = models.CharField(max_length=150)
    start_date = models.DateField()
    end_date = models.DateField(blank=True, null=True)
    description = models.TextField()

    def __str__(self):
        return f"{self.position} - {self.company}"


class ContactMessage(models.Model):
    name = models.CharField(max_length=150)
    email = models.EmailField()
    subject = models.CharField(max_length=200)
    message = models.TextField()
    created_at = models.DateTimeField(auto_now_add=True)

    def __str__(self):
        return f"{self.subject} ({self.name})"