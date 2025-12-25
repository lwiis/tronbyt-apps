# aassuming first part of locale is enough to determine weekdays
# if there are regional differences, that should be at mosdt what the first day of the week is
# which is irrelevant because the time.weekday functinon returns 0=SUN, 1=MON, ..., 6=SAT
WEEKDAYS = {
    "en": ["SUN", "MON", "TUE", "WED", "THU", "FRI", "SAT"],
    "pt": ["DOM", "SEG", "TER", "QUA", "QUI", "SEX", "SAB"],
    # more...
}

# Map formatted weekday names → numeric values
WEEKDAY_INDEX = {
    "Sun": 0,
    "Mon": 1,
    "Tue": 2,
    "Wed": 3,
    "Thu": 4,
    "Fri": 5,
    "Sat": 6,
}

def weekday_from_date(date):
    # time.format("Mon") always returns English abbreviated weekday
    dow_str = date.format("Mon")  # e.g. "Tue"
    return WEEKDAY_INDEX.get(dow_str, 0)  # default to Sunday if unknown

def weekday_label(date, locale):
    """
    Convenience: return the localised short label (e.g. 'LUN', 'MAR', 'TUE')
    for a given date string and locale like 'en-GB', 'es-ES'.
    Falls back to English if locale or language not supported.
    """

    # Normalise locale → language code, default to 'en'
    lang = (locale or "en-us").split("-")[0].lower()
    dow = weekday_from_date(date)

    names = WEEKDAYS.get(lang, WEEKDAYS["en"])
    return names[dow]
