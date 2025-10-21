class StringUtils {
  static String capitalize(String name) {
    List<String> split = name.split(" ");
    String formattedName = "";

    for (int i = 0; i < split.length; i++) {
      if (split[i].isNotEmpty) {
        formattedName +=
            "${split[i][0].toUpperCase()}${split[i].substring(1).toLowerCase()} ";
      }
    }
    return formattedName;
  }

  static String formatStatus(String status) {
    return status == "1" ? "Capturado" : "No capturado";
  }
}
