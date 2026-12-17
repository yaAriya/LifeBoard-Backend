package enums;

public enum Language {
    ENGLISH("English"),
    RUSSIAN("Russian"),
    SPANISH("Spanish"),
    FRENCH("French");

    private final String value;

    Language(String value) {
        this.value = value;
    }

    public String getValue() {
        return value;
    }
}
