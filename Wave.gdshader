shader_type canvas_item;

uniform float strenght = 8.0;
uniform float speed = 2.0;

void vertex() {
        VERTEX.y += sin(TIME * speed) * strenght;
}
