from pathlib import Path

from reportlab.lib import colors
from reportlab.lib.enums import TA_CENTER, TA_LEFT
from reportlab.lib.pagesizes import letter
from reportlab.lib.styles import ParagraphStyle, getSampleStyleSheet
from reportlab.lib.units import inch
from reportlab.platypus import (
    SimpleDocTemplate,
    Paragraph,
    Spacer,
    Table,
    TableStyle,
    PageBreak,
    Preformatted,
)


DOWNLOADS = Path.home() / "Downloads"
OUT_PDF = DOWNLOADS / "guia_logica_meteored_report.pdf"


def styles():
    base = getSampleStyleSheet()
    return {
        "title": ParagraphStyle(
            "TitleCustom",
            parent=base["Title"],
            fontName="Helvetica-Bold",
            fontSize=20,
            leading=24,
            alignment=TA_CENTER,
            textColor=colors.HexColor("#0B2545"),
            spaceAfter=8,
        ),
        "subtitle": ParagraphStyle(
            "SubtitleCustom",
            parent=base["Normal"],
            fontName="Helvetica-Oblique",
            fontSize=10,
            leading=14,
            alignment=TA_CENTER,
            textColor=colors.HexColor("#555555"),
            spaceAfter=16,
        ),
        "h1": ParagraphStyle(
            "Heading1Custom",
            parent=base["Heading1"],
            fontName="Helvetica-Bold",
            fontSize=15,
            leading=19,
            textColor=colors.HexColor("#2E74B5"),
            spaceBefore=12,
            spaceAfter=6,
        ),
        "h2": ParagraphStyle(
            "Heading2Custom",
            parent=base["Heading2"],
            fontName="Helvetica-Bold",
            fontSize=12,
            leading=15,
            textColor=colors.HexColor("#1F4D78"),
            spaceBefore=8,
            spaceAfter=4,
        ),
        "body": ParagraphStyle(
            "BodyCustom",
            parent=base["BodyText"],
            fontName="Helvetica",
            fontSize=10,
            leading=14,
            alignment=TA_LEFT,
            spaceAfter=6,
        ),
        "bullet": ParagraphStyle(
            "BulletCustom",
            parent=base["BodyText"],
            fontName="Helvetica",
            fontSize=10,
            leading=14,
            leftIndent=16,
            firstLineIndent=-8,
            spaceAfter=3,
        ),
        "code": ParagraphStyle(
            "CodeCustom",
            parent=base["Code"],
            fontName="Courier",
            fontSize=8.5,
            leading=11,
            textColor=colors.HexColor("#1F3A5F"),
            backColor=colors.HexColor("#F4F6F9"),
            borderColor=colors.HexColor("#DADCE0"),
            borderWidth=0.5,
            borderPadding=6,
            spaceAfter=8,
        ),
        "table": ParagraphStyle(
            "TableCustom",
            parent=base["BodyText"],
            fontName="Helvetica",
            fontSize=8,
            leading=10,
        ),
        "table_header": ParagraphStyle(
            "TableHeaderCustom",
            parent=base["BodyText"],
            fontName="Helvetica-Bold",
            fontSize=8,
            leading=10,
        ),
    }


def p(text, style):
    return Paragraph(text, style)


def bullet(text, style):
    return Paragraph(f"- {text}", style)


def code(text, style):
    return Preformatted(text, style)


def table(headers, rows, widths, style_map):
    data = [[p(h, style_map["table_header"]) for h in headers]]
    for row in rows:
        data.append([p(str(cell), style_map["table"]) for cell in row])

    tbl = Table(data, colWidths=widths, repeatRows=1)
    tbl.setStyle(
        TableStyle(
            [
                ("BACKGROUND", (0, 0), (-1, 0), colors.HexColor("#E8EEF5")),
                ("GRID", (0, 0), (-1, -1), 0.35, colors.HexColor("#B8C4D1")),
                ("VALIGN", (0, 0), (-1, -1), "MIDDLE"),
                ("LEFTPADDING", (0, 0), (-1, -1), 5),
                ("RIGHTPADDING", (0, 0), (-1, -1), 5),
                ("TOPPADDING", (0, 0), (-1, -1), 4),
                ("BOTTOMPADDING", (0, 0), (-1, -1), 4),
            ]
        )
    )
    return tbl


def build_pdf():
    DOWNLOADS.mkdir(exist_ok=True)
    s = styles()
    story = []

    story.append(p("Guia de logica del proyecto Meteored Report", s["title"]))
    story.append(
        p(
            "Resumen de archivos, providers, capas Domain/Infrastructure y llamada a Visual Crossing",
            s["subtitle"],
        )
    )
    story.append(
        p(
            "Esta guia explica como esta organizada la app Flutter y como viaja una solicitud de clima "
            "desde una pantalla hasta la API de Visual Crossing. Esta pensada para leer el proyecto sin "
            "perderse entre providers, repositorios, datasources, modelos y mappers.",
            s["body"],
        )
    )

    story.append(p("1. Idea general del proyecto", s["h1"]))
    story.append(
        p(
            "La app usa una arquitectura por capas. Presentation contiene pantallas y providers; "
            "Domain define reglas y contratos; Infrastructure sabe como hablar con servicios externos.",
            s["body"],
        )
    )
    for item in [
        "Presentation: muestra la UI y pide datos usando Riverpod.",
        "Domain: define entidades y contratos abstractos, sin depender de Dio ni de JSON.",
        "Infrastructure: implementa esos contratos, llama a la API y convierte JSON a entidades.",
        "Config: guarda configuracion como rutas, tema y variables de entorno.",
    ]:
        story.append(bullet(item, s["bullet"]))

    story.append(p("2. Flujo completo de la llamada", s["h1"]))
    story.append(
        p(
            "La pantalla no llama directamente a Dio. Consulta un provider, ese provider usa un repositorio, "
            "el repositorio delega en un datasource y el datasource llama a Visual Crossing.",
            s["body"],
        )
    )
    story.append(
        code(
            "TimeDaysScreen\n"
            "  -> currentWeatherProvider('pitrufquen')\n"
            "  -> weatherRepositoryProvider\n"
            "  -> WeatherRepositoryImpl\n"
            "  -> DatasourceVisualCrossing\n"
            "  -> Visual Crossing API\n"
            "  -> WeatherResponse / CurrentWeather / DailyWeather / HourlyWeather\n"
            "  -> WeatherMapper\n"
            "  -> Weather\n"
            "  -> UI muestra temperatura, viento y humedad",
            s["code"],
        )
    )

    story.append(p("3. Archivos principales", s["h1"]))
    story.append(
        table(
            ["Archivo", "Que hace", "Por que importa"],
            [
                ["lib/main.dart", "Carga .env, ProviderScope y MaterialApp.router.", "ProviderScope permite usar Riverpod en toda la app."],
                ["lib/config/router/app_router.dart", "Define rutas con GoRouter.", "GoRouter decide que pantalla construir."],
                ["lib/config/constants/environment.dart", "Lee THE_WEATHER_KEY desde .env.", "Evita escribir la API key en el codigo."],
                ["android/app/src/main/AndroidManifest.xml", "Declara el permiso INTERNET.", "Sin este permiso Android puede bloquear red."],
                ["pubspec.yaml", "Declara dio, dotenv, riverpod y go_router.", "Flutter descarga y habilita estas librerias."],
            ],
            [1.65 * inch, 2.25 * inch, 2.1 * inch],
            s,
        )
    )
    story.append(Spacer(1, 8))

    story.append(p("4. Capa Domain", s["h1"]))
    story.append(
        p(
            "Domain es la capa limpia. No deberia saber de Dio, endpoints, JSON ni Visual Crossing. "
            "Solo define que datos usa la app y que operaciones necesita.",
            s["body"],
        )
    )
    story.append(
        table(
            ["Archivo", "Funcion"],
            [
                ["domain/entities/weather.dart", "Define Weather, DailyWeather y HourlyWeather."],
                ["domain/datasources/weather_datasource.dart", "Contrato abstracto: getNowWeather({location})."],
                ["domain/repositories/weather_repository.dart", "Contrato del repositorio usado por la app."],
            ],
            [2.4 * inch, 3.6 * inch],
            s,
        )
    )

    story.append(p("5. Capa Infrastructure", s["h1"]))
    story.append(
        p(
            "Infrastructure contiene detalles tecnicos: Dio, URL de Visual Crossing, modelos JSON y mapper.",
            s["body"],
        )
    )
    story.append(
        table(
            ["Archivo", "Funcion"],
            [
                ["datasource_visual_crossing.dart", "Usa Dio para llamar al endpoint Timeline de Visual Crossing."],
                ["weather_repository_impl.dart", "Implementa WeatherRepository y delega al datasource."],
                ["weather_mapper.dart", "Convierte WeatherResponse a Weather."],
                ["response_weather.dart", "Representa la respuesta general: currentConditions y days."],
                ["current_weather_model.dart", "Lee temp, humidity, windspeed, pressure, icon, etc."],
                ["daily_weather_model.dart", "Lee cada dia del pronostico y sus horas."],
                ["hourly_weather_model.dart", "Lee cada hora: datetime, temp, humidity y conditions."],
            ],
            [2.25 * inch, 3.75 * inch],
            s,
        )
    )

    story.append(PageBreak())
    story.append(p("6. Providers de Riverpod", s["h1"]))
    story.append(
        p(
            "Riverpod sirve para compartir estado y dependencias sin pasarlas manualmente por constructores. "
            "En clima hay un provider que crea el repositorio y un FutureProvider que ejecuta la llamada.",
            s["body"],
        )
    )
    story.append(
        table(
            ["Provider", "Tipo", "Que entrega"],
            [
                ["weatherRepositoryProvider", "Provider", "WeatherRepositoryImpl con DatasourceVisualCrossing."],
                ["currentWeatherProvider", "FutureProvider.family<Weather, String>", "Recibe una ubicacion y devuelve un Future con Weather."],
                ["isDarkmodeProvider / selectedColorProvider", "StateProvider", "Guardan estado simple del tema."],
            ],
            [1.9 * inch, 1.9 * inch, 2.2 * inch],
            s,
        )
    )
    story.append(Spacer(1, 8))
    story.append(
        code(
            "final currentWeatherProvider = FutureProvider.family<Weather, String>((ref, location) {\n"
            "  final weatherRepository = ref.watch(weatherRepositoryProvider);\n"
            "  return weatherRepository.getNowWeather(location: location);\n"
            "});",
            s["code"],
        )
    )
    for item in [
        "FutureProvider se usa porque la API responde en el futuro.",
        "family permite pasar un parametro: la ubicacion.",
        "ref.watch(weatherRepositoryProvider) obtiene el repositorio registrado.",
        "getNowWeather(location: location) inicia la llamada real.",
    ]:
        story.append(bullet(item, s["bullet"]))

    story.append(p("7. Pantalla que consume el clima", s["h1"]))
    story.append(
        p(
            "time_days_screen.dart contiene un ConsumerWidget. Es como un StatelessWidget, pero recibe WidgetRef "
            "para leer providers.",
            s["body"],
        )
    )
    story.append(
        code(
            "final weatherAsync = ref.watch(currentWeatherProvider('pitrufquen'));\n\n"
            "return weatherAsync.when(\n"
            "  data: (weather) => ...,       // hay datos\n"
            "  loading: () => ...,           // esta cargando\n"
            "  error: (error, stackTrace) => ... // fallo la llamada\n"
            ");",
            s["code"],
        )
    )
    story.append(
        p(
            "weatherAsync es un AsyncValue<Weather>. Por eso se usa .when: Riverpod separa loading, data y error.",
            s["body"],
        )
    )

    story.append(p("8. Como funciona la llamada HTTP", s["h1"]))
    story.append(
        code(
            "baseUrl: https://weather.visualcrossing.com/VisualCrossingWebServices/rest/services/timeline\n"
            "queryParameters:\n"
            "  key: Environment.theWeatherKey\n"
            "  unitGroup: metric\n"
            "  contentType: json\n\n"
            "GET /pitrufquen",
            s["code"],
        )
    )
    story.append(
        p(
            "Visual Crossing devuelve JSON. WeatherResponse.fromJson(response.data) lo lee y WeatherMapper "
            "lo transforma en Weather, que es el objeto limpio que usa la UI.",
            s["body"],
        )
    )

    story.append(p("9. Modelos vs entidades", s["h1"]))
    story.append(
        table(
            ["Concepto", "Donde vive", "Explicacion simple"],
            [
                ["Modelo", "Infrastructure", "Copia la forma del JSON externo."],
                ["Entidad", "Domain", "Representa lo que tu app necesita."],
                ["Mapper", "Infrastructure", "Traduce de modelo externo a entidad interna."],
            ],
            [1.25 * inch, 1.35 * inch, 3.4 * inch],
            s,
        )
    )

    story.append(p("10. Errores comunes", s["h1"]))
    for item in [
        "Si aparece getNowPlaying, es codigo antiguo de MoviesDB. Debe ser getNowWeather.",
        "Si aparece _NativeSocket.lookup, normalmente es red, DNS, emulador o debugger.",
        "Si Android no conecta, revisa INTERNET en AndroidManifest.xml y reinicia con flutter clean.",
        "Si la API responde 401 o 403, revisa THE_WEATHER_KEY en .env.",
        "Si la UI no muestra datos, revisa el estado error de weatherAsync.when.",
    ]:
        story.append(bullet(item, s["bullet"]))

    story.append(p("11. Como agregar otra ubicacion", s["h1"]))
    story.append(
        code(
            "ref.watch(currentWeatherProvider('temuco'));\n"
            "ref.watch(currentWeatherProvider('santiago,chile'));\n"
            "ref.watch(currentWeatherProvider('pitrufquen'));",
            s["code"],
        )
    )

    story.append(p("12. Checklist mental", s["h1"]))
    for item in [
        "Empieza en la pantalla: que provider lee?",
        "Abre el provider: que repositorio usa?",
        "Abre el repositorio: a que datasource delega?",
        "Abre el datasource: que endpoint llama?",
        "Abre el modelo: como lee el JSON?",
        "Abre el mapper: como convierte a Weather?",
        "Vuelve a la UI: que campos muestra?",
    ]:
        story.append(bullet(item, s["bullet"]))

    story.append(p("13. Glosario rapido", s["h1"]))
    story.append(
        table(
            ["Palabra", "Significado"],
            [
                ["Widget", "Pieza visual de Flutter: pantalla, boton, lista, texto, etc."],
                ["Provider", "Objeto de Riverpod que entrega datos, estado o dependencias."],
                ["Future", "Resultado que llegara despues, como una llamada HTTP."],
                ["AsyncValue", "En Riverpod representa loading, data o error."],
                ["Repository", "Capa que ofrece operaciones de datos a la app."],
                ["Datasource", "Capa que sabe de donde sacar los datos concretos."],
                ["Mapper", "Traductor entre JSON/modelos externos y entidades internas."],
                ["Entity", "Objeto importante para la app, independiente de la API externa."],
            ],
            [1.45 * inch, 4.55 * inch],
            s,
        )
    )

    doc = SimpleDocTemplate(
        str(OUT_PDF),
        pagesize=letter,
        rightMargin=0.75 * inch,
        leftMargin=0.75 * inch,
        topMargin=0.75 * inch,
        bottomMargin=0.75 * inch,
        title="Guia de logica Meteored Report",
    )
    doc.build(story)
    print(OUT_PDF)


if __name__ == "__main__":
    build_pdf()
