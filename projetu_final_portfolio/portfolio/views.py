from django.shortcuts import render

from django.contrib import messages
from django.shortcuts import redirect, render
from .models import Profile, Education, Skill, Project, Experience, ContactMessage


def home(request):
    if request.method == 'POST':
        name = request.POST.get('name', '').strip()
        email = request.POST.get('email', '').strip()
        subject = request.POST.get('subject', '').strip()
        message = request.POST.get('message', '').strip()

        if name and email and subject and message:
            ContactMessage.objects.create(
                name=name,
                email=email,
                subject=subject,
                message=message,
            )
            messages.success(request, 'Mensajen haruka ho susesu! Obrigadu barak ba ita-nia kontaktu.')
            return redirect('/#contact')
        else:
            messages.error(request, 'Favór ida prienxe hotu kampu mensajen dauluk.')

    profile = Profile.objects.first()
    educations = Education.objects.order_by('-start_year')
    skills = Skill.objects.order_by('-proficiency')
    projects = Project.objects.order_by('-id')
    experiences = Experience.objects.order_by('-start_date')

    context = {
        'profile': profile,
        'educations': educations,
        'skills': skills,
        'projects': projects,
        'experiences': experiences,
    }
    return render(request, 'portfolio/home.html', context)
