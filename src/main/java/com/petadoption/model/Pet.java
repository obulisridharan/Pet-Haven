package com.petadoption.model;

public class Pet {
    private long id;
    private String name, species, breed, description, imageUrl;
    private int ageYears;
    private boolean available;

    public Pet(long id, String name, String species, String breed, int ageYears,
               String description, String imageUrl, boolean available) {
        this.id=id; this.name=name; this.species=species; this.breed=breed;
        this.ageYears=ageYears; this.description=description; this.imageUrl=imageUrl;
        this.available=available;
    }
    public long getId(){return id;}
    public String getName(){return name;}
    public String getSpecies(){return species;}
    public String getBreed(){return breed;}
    public int getAgeYears(){return ageYears;}
    public String getDescription(){return description;}
    public String getImageUrl(){return imageUrl;}
    public boolean isAvailable(){return available;}
}
