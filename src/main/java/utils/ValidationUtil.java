/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package utils;

/**
 *
 * @author Dang Thanh Liem - CE190697
 */
public class ValidationUtil {

    public static String isValidVNPhone(String input) {
        if (input == null) {
            return "invalidPhone";
        }
        String normalized = input.replaceAll("[^\\d+]", ""); // bỏ khoảng trắng, dấu gạch…
        if (!normalized.matches("^(?:\\+84|0)(?:3|5|7|8|9)\\d{8}$")) {
            return "invalidPhone";
        }
        return "";
    }

    public static String isValidAddress(String input) {
        if (input == null) {
            return "invalidAddress";
        }
        String s = input.trim();
        if (s.isEmpty()) {
            return "invalidAddress";
        }

        // đếm số từ có chứa ít nhất một ký tự chữ (Unicode)
        String[] words = s.split("\\s+");
        int letterWords = 0;
        for (String w : words) {
            if (w.matches(".*\\p{L}+.*")) {
                letterWords++;
            }
            if (letterWords >= 2) {
                return "";
            }
        }
        return "invalidAddress";
    }

}
