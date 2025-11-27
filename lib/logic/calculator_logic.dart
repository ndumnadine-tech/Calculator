class CalculatorLogic {
  // Static method to perform calculations
  static String calculate(double num1, double num2, String operation) {
    switch (operation) {
      case "+":
        return (num1 + num2).toString();
      case "-": //This is for subtration
        return (num1 - num2).toString();
      case "×":
        return (num1 * num2).toString();
      case "÷":
        return num2 != 0 ? (num1 / num2).toString() : "Error: Division by zero";
      default:
        return "Error: Invalid operation"; //JUST TO PUSH
    }
  } //g
}
