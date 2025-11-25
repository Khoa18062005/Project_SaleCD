package Controller;

import java.util.List;

import Controller.LineItem;

public class Cart {
    private List<LineItem> items;
    public Cart(){
    }
    public Cart(List<LineItem> items){
        this.items = items;
    }
    public List<LineItem> getItems() {
        return items;
    }
    public void setItems(List<LineItem> items) {
        this.items = items;
    }
}
