package com.ecommerce.dto;

import lombok.Data;

import javax.validation.constraints.NotBlank;
import javax.validation.constraints.Size;

@Data
public class CategoryDTO {
    private Long id;

    @NotBlank
    @Size(min = 3, max = 100)
    private String name;

    private String description;
}
