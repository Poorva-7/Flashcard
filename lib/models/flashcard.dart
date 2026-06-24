enum FlashcardCategory {
  java,
  operatingSystem,
  generalKnowledge,
}

const Map<FlashcardCategory, String> categoryNames = {
  FlashcardCategory.java: 'Java',
  FlashcardCategory.operatingSystem: 'Operating System',
  FlashcardCategory.generalKnowledge: 'General Knowledge',
};

class Flashcard {
  final String question;
  final String answer;
  final FlashcardCategory category;

  Flashcard({
    required this.question,
    required this.answer,
    required this.category,
  });
}

final List<Map<String, String>> initialFlashcards = [
  // Operating System (10)
  {
    "question": "What is an operating system?",
    "answer": "System software that manages hardware and software resources for computer programs.",
    "category": FlashcardCategory.operatingSystem.name,
  },
  {
    "question": "What is a process?",
    "answer": "A program in execution, representing the basic unit of work in an OS.",
    "category": FlashcardCategory.operatingSystem.name,
  },
  {
    "question": "What is virtual memory?",
    "answer": "A memory management technique that uses disk space to extend available RAM.",
    "category": FlashcardCategory.operatingSystem.name,
  },
  {
    "question": "What is a deadlock?",
    "answer": "A situation where processes wait indefinitely for resources held by each other.",
    "category": FlashcardCategory.operatingSystem.name,
  },
  {
    "question": "What is CPU scheduling?",
    "answer": "Selecting and executing processes to maximize CPU utilization and responsiveness.",
    "category": FlashcardCategory.operatingSystem.name,
  },
  {
    "question": "What is a file system?",
    "answer": "A method to store, organize, and manage files on storage devices.",
    "category": FlashcardCategory.operatingSystem.name,
  },
  {
    "question": "What is paging?",
    "answer": "A memory scheme that divides memory into fixed-size blocks for efficient allocation.",
    "category": FlashcardCategory.operatingSystem.name,
  },
  {
    "question": "What is a semaphore?",
    "answer": "A synchronization variable used to control access to shared resources in concurrent systems.",
    "category": FlashcardCategory.operatingSystem.name,
  },
  {
    "question": "What is thrashing?",
    "answer": "A condition where the OS spends more time swapping pages than executing actual processes.",
    "category": FlashcardCategory.operatingSystem.name,
  },
  {
    "question": "What is fragmentation?",
    "answer": "Wasted memory space between allocated blocks that cannot be used effectively.",
    "category": FlashcardCategory.operatingSystem.name,
  },
  // Java Programming (10)
  {
    "question": "What is JVM?",
    "answer": "Java Virtual Machine executes Java bytecode and enables platform independence.",
    "category": FlashcardCategory.java.name,
  },
  {
    "question": "What is method overloading?",
    "answer": "Multiple methods with same name but different parameters in the same class.",
    "category": FlashcardCategory.java.name,
  },
  {
    "question": "What is constructor overloading?",
    "answer": "Having multiple constructors with different parameter lists in a class.",
    "category": FlashcardCategory.java.name,
  },
  {
    "question": "What is inheritance?",
    "answer": "A mechanism where a class acquires properties and behaviors of another class.",
    "category": FlashcardCategory.java.name,
  },
  {
    "question": "What is polymorphism?",
    "answer": "The ability of an object to take many forms, typically through method overriding.",
    "category": FlashcardCategory.java.name,
  },
  {
    "question": "What is an interface?",
    "answer": "A reference type containing method signatures that a class must implement.",
    "category": FlashcardCategory.java.name,
  },
  {
    "question": "What is the final keyword?",
    "answer": "A keyword that prevents modification of classes, methods, or variables.",
    "category": FlashcardCategory.java.name,
  },
  {
    "question": "What is an exception?",
    "answer": "An event that disrupts normal program flow, handled using try-catch blocks.",
    "category": FlashcardCategory.java.name,
  },
  {
    "question": "What is garbage collection?",
    "answer": "Automatic memory management that reclaims memory used by unreachable objects.",
    "category": FlashcardCategory.java.name,
  },
  {
    "question": "What is a static method?",
    "answer": "A method that belongs to the class rather than any object instance.",
    "category": FlashcardCategory.java.name,
  },
  // General Knowledge (10)
  {
    "question": "What is the capital of France?",
    "answer": "Paris.",
    "category": FlashcardCategory.generalKnowledge.name,
  },
  {
    "question": "Who invented the telephone?",
    "answer": "Alexander Graham Bell.",
    "category": FlashcardCategory.generalKnowledge.name,
  },
  {
    "question": "What is the largest planet in our solar system?",
    "answer": "Jupiter.",
    "category": FlashcardCategory.generalKnowledge.name,
  },
  {
    "question": "Who wrote Romeo and Juliet?",
    "answer": "William Shakespeare.",
    "category": FlashcardCategory.generalKnowledge.name,
  },
  {
    "question": "What is the currency of Japan?",
    "answer": "Japanese Yen.",
    "category": FlashcardCategory.generalKnowledge.name,
  },
  {
    "question": "What is the tallest mountain on Earth?",
    "answer": "Mount Everest.",
    "category": FlashcardCategory.generalKnowledge.name,
  },
  {
    "question": "Which country gifted the Statue of Liberty?",
    "answer": "France.",
    "category": FlashcardCategory.generalKnowledge.name,
  },
  {
    "question": "What is the fastest land animal?",
    "answer": "Cheetah.",
    "category": FlashcardCategory.generalKnowledge.name,
  },
  {
    "question": "Who painted the Mona Lisa?",
    "answer": "Leonardo da Vinci.",
    "category": FlashcardCategory.generalKnowledge.name,
  },
  {
    "question": "What is the chemical symbol for gold?",
    "answer": "Au.",
    "category": FlashcardCategory.generalKnowledge.name,
  },
];
