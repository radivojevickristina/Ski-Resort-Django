from django.conf import settings


def openweather(request):
    """Makes the OpenWeatherMap API key available in templates."""
    return {"OPENWEATHER_API_KEY": settings.OPENWEATHER_API_KEY}
