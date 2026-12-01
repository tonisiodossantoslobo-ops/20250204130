from profile import Profile

from django.contrib import admin
from .models import Profile, Education, Skill, Project, Experience, ContactMessage
    
# Register your models here.


@admin.register(Profile)
class ProfileAdmin(admin.ModelAdmin):
    list_display = ('full_name', 'title', 'email', 'phone', 'birth_place')
    search_fields = ('full_name', 'title', 'email')


@admin.register(Education)
class EducationAdmin(admin.ModelAdmin):
    list_display = ('level', 'institution', 'start_year', 'end_year')
    list_filter = ('level',)
    search_fields = ('institution', 'level')


@admin.register(Skill)
class SkillAdmin(admin.ModelAdmin):
    list_display = ('name', 'proficiency')
    search_fields = ('name',)


@admin.register(Project)
class ProjectAdmin(admin.ModelAdmin):
    list_display = ('title', 'technology', 'project_link')
    search_fields = ('title', 'technology', 'description')


@admin.register(Experience)
class ExperienceAdmin(admin.ModelAdmin):
    list_display = ('position', 'company', 'start_date', 'end_date')
    search_fields = ('position', 'company')


@admin.register(ContactMessage)
class ContactMessageAdmin(admin.ModelAdmin):
    list_display = ('subject', 'name', 'email', 'created_at')
    search_fields = ('name', 'email', 'subject', 'message')
    readonly_fields = ('name', 'email', 'subject', 'message', 'created_at')