// Text of the page that presents the find-problems agent skill
// (skills/find-problems/). It summarises the skill and links to it; the skill
// itself is the authority, so keep this page short and in step with it.
import type { Locale } from '.';

const en = {
  title: 'Find a problem worth proposing',
  lead: 'An AI agent can help you search for a problem, check that it fits and nobody has done it, and, if you want, write the proposal with you. You make every decision.',
  promptTitle: 'Tell your agent',
  prompt: 'Read skills/find-problems/SKILL.md in the Undone Science repository and follow it.',
  promptNote: 'Any agent that can search the web and run commands on your computer will do.',
  skillLink: 'Read the skill on GitHub',
  modesTitle: 'Two ways to start',
  modes: [
    ['You have a topic.', 'A field, a dataset, a paper, a cause you care about. The agent asks a few questions to narrow it down, then looks for the places where that topic keeps its data and its open questions. This usually works best.'],
    ['Surprise me.', 'The agent starts from sources that have given good problems before, such as published replication packages whose code no longer runs.'],
  ] as [string, string][],
  stepsTitle: 'What happens',
  steps: [
    'Interview: what interests you, what kind of work, what you can read and what your computer has.',
    'Search: candidates from papers, data repositories, citizen-science projects and public bodies.',
    'Screening: personal data, licences, whether it fits a standard computer, whether there is anything to check against.',
    'Prior art: searching that nobody has already done it, and writing down where.',
    'Contract sketch: how a machine could decide that a submission really solves it.',
  ],
  stop1: 'First stop. You get a short report with the best candidates, their sources and their risks, and you choose: build the proposal, write a suggestion instead, or stop.',
  steps2: [
    'Probe: a real solution must pass a draft verifier in the sandbox before anything is written up.',
    'Build: the proposal directory, its verifier and a failing example.',
    'Checks: repeated runs to measure how stable the numbers are, fake submissions that must fail, and a hostile review.',
  ],
  stop2: 'Second stop. You get the proposal and a plain report of what was checked. You decide whether to open the pull request.',
  needTitle: 'What you need',
  need: [
    ['To search and choose:', 'the agent and a web browser. About an evening.'],
    ['To build the proposal:', 'also Docker, Git, the GitHub command line and a GitHub account (see the setup on the Take part page), and several hours or days. You do not need to read code: the agent writes it and explains in plain words what each check does.'],
  ] as [string, string][],
  honestTitle: 'What to expect',
  honest: [
    'Most ideas fail the test of “a machine can decide when it is solved”. Finding no candidate is a valid, useful result.',
    'If the problem is good but building the verifier is too much, finish with a suggestion: it is a real contribution, and someone else can write the proposal.',
    'The agent never posts, comments or opens a pull request on its own. It prepares the text; you send it.',
  ],
  suggestLink: 'Suggest a problem in plain words',
  joinLink: 'Set up your agent',
  // Short texts used on other pages.
  cardLink: 'Let your agent help you find one',
  suggestHint: 'Not sure what to suggest? An AI agent can help you look.',
};

export type FindTexts = typeof en;

const es: FindTexts = {
  title: 'Encuentra un problema que merezca proponerse',
  lead: 'Un agente de IA puede ayudarte a buscar un problema, comprobar que encaja y que nadie lo ha hecho y, si quieres, redactar contigo la propuesta. Todas las decisiones son tuyas.',
  promptTitle: 'Dile a tu agente',
  prompt: 'Read skills/find-problems/SKILL.md in the Undone Science repository and follow it.',
  promptNote: 'Sirve cualquier agente que pueda buscar en la web y ejecutar órdenes en tu ordenador. Puedes hablarle en español: te contestará en tu idioma.',
  skillLink: 'Leer la skill en GitHub',
  modesTitle: 'Dos formas de empezar',
  modes: [
    ['Tienes un tema.', 'Un campo, unos datos, un artículo, una causa que te importa. El agente te hace unas preguntas para acotarlo y busca dónde guarda ese tema sus datos y sus preguntas abiertas. Suele ser lo que mejor funciona.'],
    ['Sorpréndeme.', 'El agente parte de fuentes que ya han dado buenos problemas, como paquetes de replicación publicados cuyo código ya no funciona.'],
  ],
  stepsTitle: 'Qué pasa',
  steps: [
    'Entrevista: qué te interesa, qué tipo de trabajo, qué sabes leer y qué tiene tu ordenador.',
    'Búsqueda: candidatos en artículos, repositorios de datos, proyectos de ciencia ciudadana y organismos públicos.',
    'Descarte: datos personales, licencias, si cabe en un ordenador normal, si hay algo con lo que comprobar el resultado.',
    'Antecedentes: comprobar que nadie lo ha hecho ya, y dejar escrito dónde se buscó.',
    'Esbozo del contrato: cómo podría decidir una máquina que una entrega lo resuelve de verdad.',
  ],
  stop1: 'Primera parada. Recibes un informe breve con los mejores candidatos, sus fuentes y sus riesgos, y eliges: construir la propuesta, escribir una sugerencia o parar.',
  steps2: [
    'Prueba: una solución real tiene que pasar un borrador del verificador en la sandbox antes de redactar nada.',
    'Construcción: el directorio de la propuesta, su verificador y un ejemplo que falla.',
    'Comprobaciones: ejecuciones repetidas para medir lo estables que son los números, entregas falsas que deben fallar y una revisión hostil.',
  ],
  stop2: 'Segunda parada. Recibes la propuesta y un informe en lenguaje llano de lo comprobado. Tú decides si se abre la pull request.',
  needTitle: 'Qué necesitas',
  need: [
    ['Para buscar y elegir:', 'el agente y un navegador. Más o menos una tarde.'],
    ['Para construir la propuesta:', 'además, Docker, Git, la línea de órdenes de GitHub y una cuenta de GitHub (mira la preparación en la página Participa), y varias horas o días. No hace falta que leas código: lo escribe el agente y te explica en lenguaje llano qué hace cada comprobación.'],
  ],
  honestTitle: 'Qué esperar',
  honest: [
    'La mayoría de las ideas no superan la prueba de que «una máquina pueda decidir cuándo está resuelto». No encontrar ningún candidato es un resultado válido y útil.',
    'Si el problema es bueno pero construir el verificador se te queda grande, termina con una sugerencia: es una contribución real, y otra persona puede redactar la propuesta.',
    'El agente nunca publica, comenta ni abre una pull request por su cuenta. Prepara el texto; lo envías tú.',
  ],
  suggestLink: 'Sugerir un problema con tus palabras',
  joinLink: 'Preparar tu agente',
  cardLink: 'Deja que tu agente te ayude a encontrar uno',
  suggestHint: '¿No sabes qué sugerir? Un agente de IA puede ayudarte a buscar.',
};

export const findTexts = (locale: Locale) => (locale === 'es' ? es : en);
