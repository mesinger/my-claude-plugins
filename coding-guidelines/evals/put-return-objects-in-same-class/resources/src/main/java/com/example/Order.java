package com.example;

import java.util.List;

public record Order(String id, List<Item> items) {
}
