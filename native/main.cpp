// Bomb It 2 nativo (etapa 1): C++/SDL2, sem emulador. Grade 23x15, até 4 gamepads.
#include <SDL.h>
#include <cstdlib>
#include <cmath>
#include <vector>
#include <algorithm>

const int W=23,H=15,C=30,OX=90;
struct Player{float x,y;int dx=0,dy=1;bool alive=false;SDL_GameController*pad=nullptr;bool a=false,rb=false;};
struct Bomb{int x,y,owner;float t=2.5f,fly=1,fx=0,fy=0;};
int grid[H][W];          // 0 livre, 1 pedra, 2 caixa
float fire[H][W],over=0;
Player pl[4];std::vector<Bomb>bombs;

bool inside(int x,int y){return x>=0&&y>=0&&x<W&&y<H;}
int bombAt(int x,int y){for(size_t i=0;i<bombs.size();i++)if(bombs[i].x==x&&bombs[i].y==y&&bombs[i].fly>=1)return i;return -1;}
bool freeCell(int x,int y){return inside(x,y)&&!grid[y][x]&&bombAt(x,y)<0;}

void reset(){
  bombs.clear();over=0;
  const int sx[4]={1,W-2,1,W-2},sy[4]={1,H-2,H-2,1};
  for(int y=0;y<H;y++)for(int x=0;x<W;x++){
    fire[y][x]=0;
    grid[y][x]=(!x||!y||x==W-1||y==H-1||(x%2==0&&y%2==0))?1:(rand()%100<60?2:0);
  }
  for(int i=0;i<4;i++){
    for(int y=sy[i]-2;y<=sy[i]+2;y++)for(int x=sx[i]-2;x<=sx[i]+2;x++)
      if(inside(x,y)&&grid[y][x]==2&&abs(x-sx[i])+abs(y-sy[i])<=2)grid[y][x]=0;
    pl[i].x=sx[i];pl[i].y=sy[i];pl[i].alive=i==0||pl[i].pad;
  }
}

// arremesso (mesma regra da branch arremesso)
void throwBomb(const Player&p){
  int x=lround(p.x),y=lround(p.y),dx=p.dx,dy=p.dy,i=bombAt(x,y),from=2;
  if(i<0){
    i=bombAt(x+dx,y+dy);
    if(i<0||!inside(x+2*dx,y+2*dy)||!grid[y+2*dy][x+2*dx])return;
  }
  int tx=-1,ty=-1;
  for(int n=from;inside(x+dx*n,y+dy*n);n++)if(freeCell(x+dx*n,y+dy*n)){tx=x+dx*n;ty=y+dy*n;break;}
  if(tx<0&&freeCell(x+dx,y+dy)){tx=x+dx;ty=y+dy;}
  if(tx<0)return;
  Bomb&b=bombs[i];b.fx=b.x;b.fy=b.y;b.x=tx;b.y=ty;b.fly=0;
}

void explode(size_t i){
  Bomb b=bombs[i];bombs.erase(bombs.begin()+i);fire[b.y][b.x]=.5f;
  const int d[4][2]={{1,0},{-1,0},{0,1},{0,-1}};
  for(auto&v:d)for(int n=1;n<=2;n++){
    int x=b.x+v[0]*n,y=b.y+v[1]*n;
    if(!inside(x,y)||grid[y][x]==1)break;
    fire[y][x]=.5f;
    int j=bombAt(x,y);if(j>=0)bombs[j].t=0;
    if(grid[y][x]==2){grid[y][x]=0;break;}
  }
}

void movePlayer(Player&p,int dx,int dy,float s){
  if(!dx&&!dy)return;
  p.dx=dx;p.dy=dy;
  // alinha no corredor antes de andar
  float &side=dx?p.y:p.x, &pos=dx?p.x:p.y;
  float off=roundf(side)-side;
  if(fabsf(off)>.001f){side+=off>0?std::min(s,off):std::max(-s,off);return;}
  int dir=dx+dy,cx=lround(p.x),cy=lround(p.y);
  float next=pos+dir*s,center=dx?cx:cy;
  if(!freeCell(cx+dx,cy+dy)&&(next-center)*dir>0)next=center;
  pos=next;
}

void update(float dt){
  int alive=0,playing=0;
  for(int i=0;i<4;i++){
    Player&p=pl[i];if(!p.alive)continue;
    int dx=0,dy=0;bool a=false,rb=false;
    const Uint8*k=SDL_GetKeyboardState(nullptr);
    if(p.pad){
      auto btn=[&](SDL_GameControllerButton b){return SDL_GameControllerGetButton(p.pad,b);};
      int ax=SDL_GameControllerGetAxis(p.pad,SDL_CONTROLLER_AXIS_LEFTX),ay=SDL_GameControllerGetAxis(p.pad,SDL_CONTROLLER_AXIS_LEFTY);
      dx=(btn(SDL_CONTROLLER_BUTTON_DPAD_RIGHT)||ax>16000)-(btn(SDL_CONTROLLER_BUTTON_DPAD_LEFT)||ax<-16000);
      dy=(btn(SDL_CONTROLLER_BUTTON_DPAD_DOWN)||ay>16000)-(btn(SDL_CONTROLLER_BUTTON_DPAD_UP)||ay<-16000);
      a=btn(SDL_CONTROLLER_BUTTON_A);rb=btn(SDL_CONTROLLER_BUTTON_RIGHTSHOULDER);
    }else if(i==0){
      dx=k[SDL_SCANCODE_RIGHT]-k[SDL_SCANCODE_LEFT];dy=k[SDL_SCANCODE_DOWN]-k[SDL_SCANCODE_UP];
      a=k[SDL_SCANCODE_SPACE];rb=k[SDL_SCANCODE_Q];
    }
    if(dx)dy=0;
    movePlayer(p,dx,dy,4*dt);
    int x=lround(p.x),y=lround(p.y);
    bool mine=false;for(auto&b:bombs)mine|=b.owner==i;
    if(a&&!p.a&&!mine&&bombAt(x,y)<0)bombs.push_back({x,y,i});
    if(rb&&!p.rb)throwBomb(p);
    p.a=a;p.rb=rb;
  }
  for(auto&b:bombs){if(b.fly<1)b.fly+=dt*3;else b.t-=dt;}
  for(size_t i=0;i<bombs.size();){if(bombs[i].t<=0&&bombs[i].fly>=1){explode(i);i=0;}else i++;}
  for(auto&row:fire)for(float&f:row)f=std::max(0.f,f-dt);
  for(auto&p:pl){
    if(p.alive&&fire[lround(p.y)][lround(p.x)]>0)p.alive=false;
    alive+=p.alive;playing+=p.pad!=nullptr;
  }
  if(alive<=(playing>1?1:0)){over+=dt;if(over>2)reset();}
}

void box(SDL_Renderer*r,float x,float y,int s,int R,int G,int B){
  SDL_Rect q{OX+int(x*C)+(C-s)/2,int(y*C)+(C-s)/2,s,s};
  SDL_SetRenderDrawColor(r,R,G,B,255);SDL_RenderFillRect(r,&q);
}
void draw(SDL_Renderer*r){
  const int col[4][3]={{60,150,255},{255,100,170},{90,210,80},{255,160,40}};
  SDL_SetRenderDrawColor(r,20,30,60,255);SDL_RenderClear(r);
  for(int y=0;y<H;y++)for(int x=0;x<W;x++){
    int g=grid[y][x];
    box(r,x,y,30,225,195,130);
    if(g==1)box(r,x,y,28,110,115,130);
    if(g==2)box(r,x,y,26,170,100,50);
    if(fire[y][x]>0)box(r,x,y,28,255,220,40);
  }
  for(auto&b:bombs){
    float t=std::min(b.fly,1.f),x=b.x,y=b.y;
    if(t<1){x=b.fx+(b.x-b.fx)*t;y=b.fy+(b.y-b.fy)*t-sinf(t*3.14159f);}
    box(r,x,y,20,25,25,25);box(r,x,y,6,255,60,40);
  }
  for(int i=0;i<4;i++)if(pl[i].alive){
    box(r,pl[i].x,pl[i].y,22,col[i][0],col[i][1],col[i][2]);
    box(r,pl[i].x+pl[i].dx*.25f,pl[i].y+pl[i].dy*.25f,7,255,255,255);
  }
  SDL_RenderPresent(r);
}

int main(int,char**){
  SDL_Init(SDL_INIT_VIDEO|SDL_INIT_GAMECONTROLLER);
  SDL_Window*w=SDL_CreateWindow("Bomb It 2",0,0,1920,1080,SDL_WINDOW_FULLSCREEN);
  SDL_Renderer*r=SDL_CreateRenderer(w,-1,SDL_RENDERER_PRESENTVSYNC);
  if(!r)r=SDL_CreateRenderer(w,-1,0);
  SDL_RenderSetLogicalSize(r,780,450);
  srand(SDL_GetTicks());reset();
  Uint32 last=SDL_GetTicks();bool run=true;int frames=0;
  while(run){
    SDL_Event e;
    while(SDL_PollEvent(&e)){
      if(e.type==SDL_QUIT)run=false;
      if(e.type==SDL_CONTROLLERDEVICEADDED){
        for(auto&p:pl)if(!p.pad){p.pad=SDL_GameControllerOpen(e.cdevice.which);reset();break;}
      }
      if(e.type==SDL_CONTROLLERDEVICEREMOVED)for(auto&p:pl)
        if(p.pad&&SDL_JoystickInstanceID(SDL_GameControllerGetJoystick(p.pad))==e.cdevice.which){SDL_GameControllerClose(p.pad);p.pad=nullptr;}
    }
    for(auto&p:pl)if(p.pad&&SDL_GameControllerGetButton(p.pad,SDL_CONTROLLER_BUTTON_BACK)&&SDL_GameControllerGetButton(p.pad,SDL_CONTROLLER_BUTTON_START))run=false;
    Uint32 now=SDL_GetTicks();update(std::min((now-last)/1000.f,.05f));last=now;
    draw(r);SDL_Delay(2);
    if(getenv("SMOKE")&&++frames>60)run=false;
  }
  SDL_Quit();
}
