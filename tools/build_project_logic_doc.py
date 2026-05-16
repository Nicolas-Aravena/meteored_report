from pathlib import Path

from docx import Document
from docx.enum.text import WD_ALIGN_PARAGRAPH
from docx.enum.table import WD_TABLE_ALIGNMENT, WD_CELL_VERTICAL_ALIGNMENT
from docx.oxml import OxmlElement
from docx.oxml.ns import qn
from docx.shared import Inches, Pt, RGBColor


ROOT = Path(__file__).resolve().parents[1]
OUT_DIR = ROOT / "docs"
OUT_DOCX = OUT_DIR / "guia_logica_meteored_report.docx"


def set_cell_shading(cell, fill):
    tc_pr = cell._tc.get_or_add_tcPr()
    shd = OxmlElement("w:shd")
    shd.set(qn("w:fill"), fill)
    tc_pr.append(shd)


def set_cell_text(cell, text, bold=False):
    cell.text = ""
    paragraph = cell.paragraphs[0]
    run = paragraph.add_run(text)
    run.bold = bold
    run.font.size = Pt(9)
    cell.vertical_alignment = WD_CELL_VERTICAL_ALIGNMENT.CENTER


def add_table(document, headers, rows, widths):
    table = document.add_table(rows=1, cols=len(headers))
    table.alignment = WD_TABLE_ALIGNMENT.CENTER
    table.style = "Table Grid"
    table.autofit = False

    for i, header in enumerate(headers):
        cell = table.rows[0].cells[i]
        set_cell_text(cell, header, bold=True)
        set_cell_shading(cell, "E8EEF5")
        cell.width = widths[i]

    for row in rows:
        cells = table.add_row().cells
        for i, value in enumerate(row):
            set_cell_text(cells[i], value)
            cells[i].width = widths[i]

    document.add_paragraph()
    return table


def add_code_block(document, code):
    paragraph = document.add_paragraph()
    paragraph.style = document.styles["Normal"]
    paragraph_format = paragraph.paragraph_format
    paragraph_format.left_indent = Inches(0.2)
    paragraph_format.space_after = Pt(8)
    run = paragraph.add_run(code)
    run.font.name = "Consolas"
    run._element.rPr.rFonts.set(qn("w:eastAsia"), "Consolas")
    run.font.size = Pt(9)
    run.font.color.rgb = RGBColor(31, 58, 95)


def add_bullets(document, items):
    for item in items:
        paragraph = document.add_paragraph(style="List Bullet")
        paragraph.add_run(item)


def configure_styles(document):
    section = document.sections[0]
    section.top_margin = Inches(1)
    section.bottom_margin = Inches(1)
    section.left_margin = Inches(1)
    section.right_margin = Inches(1)

    styles = document.styles
    normal = styles["Normal"]
    normal.font.name = "Calibri"
    normal._element.rPr.rFonts.set(qn("w:eastAsia"), "Calibri")
    normal.font.size = Pt(11)
    normal.paragraph_format.space_after = Pt(6)
    normal.paragraph_format.line_spacing = 1.25

    title = styles["Title"]
    title.font.name = "Calibri"
    title.font.size = Pt(22)
    title.font.bold = True
    title.font.color.rgb = RGBColor(11, 37, 69)
    title.paragraph_format.space_after = Pt(6)

    for style_name, size, color in [
        ("Heading 1", 16, RGBColor(46, 116, 181)),
        ("Heading 2", 13, RGBColor(46, 116, 181)),
        ("Heading 3", 12, RGBColor(31, 77, 120)),
    ]:
        style = styles[style_name]
        style.font.name = "Calibri"
        style._element.rPr.rFonts.set(qn("w:eastAsia"), "Calibri")
        style.font.size = Pt(size)
        style.font.bold = True
        style.font.color.rgb = color
        style.paragraph_format.space_before = Pt(10)
        style.paragraph_format.space_after = Pt(5)


def build_document():
    OUT_DIR.mkdir(exist_ok=True)
    document = Document()
    configure_styles(document)

    title = document.add_paragraph(style="Title")
    title.alignment = WD_ALIGN_PARAGRAPH.CENTER
    title.add_run("Guia de logica del proyecto Meteored Report")

    subtitle = document.add_paragraph()
    subtitle.alignment = WD_ALIGN_PARAGRAPH.CENTER
    run = subtitle.add_run(
        "Resumen de archivos, providers, capas Domain/Infrastructure y llamada a Visual Crossing"
    )
    run.italic = True
    run.font.color.rgb = RGBColor(85, 85, 85)

    document.add_paragraph(
        "Esta guia explica como esta organizada la app Flutter y como viaja una solicitud de clima "
        "desde una pantalla hasta la API de Visual Crossing. La idea es que puedas leer el proyecto "
        "sin perderte entre providers, repositorios, datasources, modelos y mappers."
    )

    document.add_heading("1. Idea general del proyecto", level=1)
    document.add_paragraph(
        "La app usa una arquitectura por capas. Presentation contiene pantallas y providers; "
        "Domain define las reglas y contratos principales; Infrastructure sabe como hablar con "
        "servicios externos como Visual Crossing."
    )
    add_bullets(
        document,
        [
            "Presentation: muestra la UI y pide datos usando Riverpod.",
            "Domain: define entidades y contratos abstractos, sin depender de Dio ni de JSON.",
            "Infrastructure: implementa esos contratos, llama a la API y convierte JSON a entidades.",
            "Config: guarda configuracion como rutas, tema y variables de entorno.",
        ],
    )

    document.add_heading("2. Flujo completo de la llamada", level=1)
    document.add_paragraph(
        "Cuando la pantalla de clima necesita datos, no llama directamente a Dio. Primero consulta un provider. "
        "Ese provider usa un repositorio. El repositorio delega en un datasource. El datasource llama a Visual "
        "Crossing y el mapper transforma la respuesta JSON en una entidad Weather."
    )
    add_code_block(
        document,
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
    )

    document.add_heading("3. Archivos principales", level=1)
    add_table(
        document,
        ["Archivo", "Que hace", "Por que importa"],
        [
            (
                "lib/main.dart",
                "Carga .env, envuelve la app con ProviderScope y crea MaterialApp.router.",
                "ProviderScope permite que Riverpod funcione en toda la app.",
            ),
            (
                "lib/config/router/app_router.dart",
                "Define las rutas con GoRouter: home, humidity, time_days, wind, settings, etc.",
                "Cuando navegas, GoRouter decide que pantalla construir.",
            ),
            (
                "lib/config/constants/environment.dart",
                "Lee THE_WEATHER_KEY desde .env usando flutter_dotenv.",
                "Evita escribir la API key directamente en el codigo.",
            ),
            (
                "android/app/src/main/AndroidManifest.xml",
                "Declara el permiso INTERNET.",
                "Sin este permiso Android puede bloquear llamadas de red.",
            ),
            (
                "pubspec.yaml",
                "Declara dependencias: dio, flutter_dotenv, flutter_riverpod y go_router.",
                "Flutter descarga y habilita esas librerias desde aqui.",
            ),
        ],
        [Inches(1.75), Inches(2.4), Inches(2.35)],
    )

    document.add_heading("4. Capa Domain", level=1)
    document.add_paragraph(
        "Domain es la capa limpia. No deberia saber de Dio, endpoints, JSON ni Visual Crossing. "
        "Solo define que datos usa la app y que operaciones necesita."
    )
    add_table(
        document,
        ["Archivo", "Funcion"],
        [
            (
                "domain/entities/weather.dart",
                "Define Weather, DailyWeather y HourlyWeather. Son los objetos que la UI entiende.",
            ),
            (
                "domain/datasources/weather_datasource.dart",
                "Contrato abstracto: cualquier datasource debe tener getNowWeather({location}).",
            ),
            (
                "domain/repositories/weather_repository.dart",
                "Contrato abstracto del repositorio. La UI piensa en repositorios, no en APIs.",
            ),
        ],
        [Inches(2.45), Inches(4.05)],
    )
    document.add_paragraph(
        "Weather representa el clima actual mas pronostico diario y horario. Por ejemplo: temperature, "
        "humidity, windSpeed, conditions, dailyForecast y hourlyForecast."
    )

    document.add_heading("5. Capa Infrastructure", level=1)
    document.add_paragraph(
        "Infrastructure contiene los detalles tecnicos. Aqui si aparece Dio, la URL de Visual Crossing, "
        "los modelos que leen JSON y el mapper que convierte esos modelos al dominio."
    )
    add_table(
        document,
        ["Archivo", "Funcion"],
        [
            (
                "infrastructure/datasources/datasource_visual_crossing.dart",
                "Usa Dio para llamar al endpoint Timeline de Visual Crossing.",
            ),
            (
                "infrastructure/repositories/weather_repository_impl.dart",
                "Implementa WeatherRepository y delega la llamada al datasource.",
            ),
            (
                "infrastructure/mappers/weather_mapper.dart",
                "Convierte WeatherResponse y modelos internos a entidades Weather del dominio.",
            ),
            (
                "infrastructure/models/response_weather.dart",
                "Representa la respuesta general de Visual Crossing: latitude, longitude, description, currentConditions y days.",
            ),
            (
                "infrastructure/models/current_weather_model.dart",
                "Lee currentConditions: temp, feelslike, humidity, windspeed, pressure, icon, etc.",
            ),
            (
                "infrastructure/models/daily_weather_model.dart",
                "Lee cada dia del pronostico y sus horas.",
            ),
            (
                "infrastructure/models/hourly_weather_model.dart",
                "Lee cada hora: datetime, temp, humidity, windspeed, conditions e icon.",
            ),
        ],
        [Inches(2.55), Inches(3.95)],
    )

    document.add_heading("6. Providers de Riverpod", level=1)
    document.add_paragraph(
        "Riverpod sirve para compartir estado y dependencias sin pasarlas manualmente por constructores. "
        "En este proyecto hay dos ideas importantes: un provider que crea el repositorio y un FutureProvider "
        "que ejecuta la llamada asincrona de clima."
    )
    add_table(
        document,
        ["Provider", "Tipo", "Que entrega"],
        [
            (
                "weatherRepositoryProvider",
                "Provider",
                "Entrega una instancia de WeatherRepositoryImpl con DatasourceVisualCrossing.",
            ),
            (
                "currentWeatherProvider",
                "FutureProvider.family<Weather, String>",
                "Recibe una ubicacion y devuelve un Future con Weather.",
            ),
            (
                "isDarkmodeProvider / selectedColorProvider",
                "StateProvider",
                "Guardan estado simple del tema: modo oscuro y color elegido.",
            ),
        ],
        [Inches(2.1), Inches(1.9), Inches(2.5)],
    )
    document.add_paragraph("La parte mas importante de clima es esta:")
    add_code_block(
        document,
        "final currentWeatherProvider = FutureProvider.family<Weather, String>((ref, location) {\n"
        "  final weatherRepository = ref.watch(weatherRepositoryProvider);\n"
        "  return weatherRepository.getNowWeather(location: location);\n"
        "});",
    )
    add_bullets(
        document,
        [
            "FutureProvider se usa porque la API responde en el futuro, no inmediatamente.",
            "family permite pasar un parametro, en este caso la ubicacion.",
            "ref.watch(weatherRepositoryProvider) obtiene el repositorio registrado en Riverpod.",
            "getNowWeather(location: location) inicia la llamada real hacia la capa de datos.",
        ],
    )

    document.add_heading("7. Pantalla que consume el clima", level=1)
    document.add_paragraph(
        "time_days_screen.dart contiene un ConsumerWidget. Un ConsumerWidget es como un StatelessWidget, "
        "pero ademas recibe WidgetRef, que permite leer providers."
    )
    add_code_block(
        document,
        "final weatherAsync = ref.watch(currentWeatherProvider('pitrufquen'));\n\n"
        "return weatherAsync.when(\n"
        "  data: (weather) => ...,       // hay datos\n"
        "  loading: () => ...,           // esta cargando\n"
        "  error: (error, stackTrace) => ... // fallo la llamada\n"
        ");",
    )
    document.add_paragraph(
        "weatherAsync no es directamente Weather. Es un AsyncValue<Weather>. Por eso se usa .when: "
        "Riverpod te obliga a pensar en los tres estados normales de una llamada: cargando, exito y error."
    )

    document.add_heading("8. Como funciona la llamada HTTP", level=1)
    document.add_paragraph(
        "DatasourceVisualCrossing arma un cliente Dio con baseUrl y queryParameters. Luego getNowWeather "
        "codifica la ubicacion y hace un GET."
    )
    add_code_block(
        document,
        "baseUrl: https://weather.visualcrossing.com/VisualCrossingWebServices/rest/services/timeline\n"
        "queryParameters:\n"
        "  key: Environment.theWeatherKey\n"
        "  unitGroup: metric\n"
        "  contentType: json\n\n"
        "GET /pitrufquen",
    )
    document.add_paragraph(
        "Visual Crossing devuelve JSON. Ese JSON se parsea con WeatherResponse.fromJson(response.data). "
        "Despues WeatherMapper.weatherResponseToEntity lo transforma en Weather, que es el objeto limpio "
        "que la UI usa."
    )

    document.add_heading("9. Por que existen modelos y entidades", level=1)
    add_table(
        document,
        ["Concepto", "Donde vive", "Explicacion simple"],
        [
            (
                "Modelo",
                "Infrastructure",
                "Copia la forma del JSON externo. Si la API cambia nombres, cambian estos archivos.",
            ),
            (
                "Entidad",
                "Domain",
                "Representa lo que tu app necesita. Debe ser estable y facil de usar por la UI.",
            ),
            (
                "Mapper",
                "Infrastructure",
                "Traduce de modelo externo a entidad interna.",
            ),
        ],
        [Inches(1.5), Inches(1.45), Inches(3.55)],
    )

    document.add_heading("10. Errores comunes y como pensarlos", level=1)
    add_bullets(
        document,
        [
            "Si aparece getNowPlaying, es codigo antiguo de MoviesDB. Debe ser getNowWeather.",
            "Si aparece _NativeSocket.lookup, normalmente es red, DNS, emulador o debugger pausando en una excepcion interna.",
            "Si Android no conecta, revisa INTERNET en AndroidManifest.xml y reinicia con flutter clean.",
            "Si la API responde 401 o 403, revisa THE_WEATHER_KEY en .env.",
            "Si la UI no muestra datos, revisa el estado error de weatherAsync.when.",
        ],
    )

    document.add_heading("11. Como agregar otra ubicacion", level=1)
    document.add_paragraph(
        "La ubicacion se pasa como parametro al provider. Por ejemplo:"
    )
    add_code_block(
        document,
        "ref.watch(currentWeatherProvider('temuco'));\n"
        "ref.watch(currentWeatherProvider('santiago,chile'));\n"
        "ref.watch(currentWeatherProvider('pitrufquen'));",
    )
    document.add_paragraph(
        "Mas adelante podrias conectar este parametro a una caja de busqueda. La pantalla enviaria el texto "
        "al provider y Riverpod haria una nueva llamada."
    )

    document.add_heading("12. Checklist mental para leer el proyecto", level=1)
    add_bullets(
        document,
        [
            "Empieza en la pantalla: que provider lee?",
            "Luego abre el provider: que repositorio usa?",
            "Luego abre el repositorio: a que datasource delega?",
            "Luego abre el datasource: que endpoint llama?",
            "Luego abre el modelo: como lee el JSON?",
            "Luego abre el mapper: como convierte a Weather?",
            "Finalmente vuelve a la UI: que campos muestra?",
        ],
    )

    document.add_heading("13. Glosario rapido", level=1)
    add_table(
        document,
        ["Palabra", "Significado"],
        [
            ("Widget", "Pieza visual de Flutter: pantalla, boton, lista, texto, etc."),
            ("Provider", "Objeto de Riverpod que entrega datos, estado o dependencias."),
            ("Future", "Resultado que llegara despues, como una llamada HTTP."),
            ("AsyncValue", "En Riverpod representa loading, data o error."),
            ("Repository", "Capa que ofrece operaciones de datos a la app."),
            ("Datasource", "Capa que sabe de donde sacar los datos concretos."),
            ("Mapper", "Traductor entre JSON/modelos externos y entidades internas."),
            ("Entity", "Objeto importante para la app, independiente de la API externa."),
        ],
        [Inches(1.65), Inches(4.85)],
    )

    document.add_paragraph(
        "Consejo final: cuando te pierdas, sigue la cadena desde la pantalla hacia abajo. "
        "La app no salta magicamente a la API; cada paso tiene un archivo responsable."
    )

    document.save(OUT_DOCX)
    print(OUT_DOCX)


if __name__ == "__main__":
    build_document()
