#ifndef GEM_H
#define GEM_H

class Gem{
    private:
        int type;
        int spriteX;
        int spriteY;
        
    public:
    Gem(int pType, int pSpriteX,int pSpriteY);
    ~Gem();
};

#endif