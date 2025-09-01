#include <SFML/Graphics.hpp>

int main() {
    sf::RenderWindow window(sf::VideoMode(800, 600), "SFML OK");
    sf::CircleShape circle(80.f);
    circle.setPosition(200.f, 150.f);

    while (window.isOpen()) {
        sf::Event e;
        while (window.pollEvent(e)) {
            if (e.type == sf::Event::Closed) window.close();
        }
        window.clear();
        window.draw(circle);
        window.display();
    }
    return 0;
}
