package actionSprite
{
   import flash.utils.Dictionary;
   
   // luva branca: chuta a bomba ao empurrar e arremessa com o RB
   public class BombShoes extends AbstractProp
   {
      
      private static var _holders:Dictionary = new Dictionary(true);
      
      private var _kickSpeed:int;
      
      private var _robot:AbstractRobot;
      
      public function BombShoes(param1:Game, param2:int, param3:int)
      {
         super(param1,param2,param3);
         _kickSpeed = 7;
      }
      
      // chamada pela tecla de arremesso do jogador
      internal static function tryThrow(robot:AbstractRobot) : void
      {
         var glove:BombShoes = _holders[robot] as BombShoes;
         if(glove != null && robot.vehicle == "")
         {
            glove.throwFrom(robot);
         }
      }
      
      private function kickBomb(param1:int, param2:int) : void
      {
         var _loc3_:int = 0;
         var _loc4_:Function = null;
         var _loc5_:Bomb = null;
         // com um bloco logo depois não há o que chutar; a bomba fica parada para o RB arremessar
         var nx:int = param1 + (_robot.robotDirect == "_Right" ? 1 : (_robot.robotDirect == "_Left" ? -1 : 0));
         var ny:int = param2 + (_robot.robotDirect == "_Down" ? 1 : (_robot.robotDirect == "_Up" ? -1 : 0));
         if(inside(nx,ny) && _map.getBox(nx,ny) != null)
         {
            return;
         }
         if(_map.getBomb(param1,param2) != null)
         {
            _loc5_ = _map.getBomb(param1,param2);
            switch(_robot.robotDirect)
            {
               case "_Up":
                  _loc4_ = _loc5_.upAfoul;
                  _loc3_ = -_kickSpeed;
                  break;
               case "_Down":
                  _loc4_ = _loc5_.downAfoul;
                  _loc3_ = _kickSpeed;
                  break;
               case "_Left":
                  _loc4_ = _loc5_.leftAfoul;
                  _loc3_ = -_kickSpeed;
                  break;
               case "_Right":
                  _loc4_ = _loc5_.rightAfoul;
                  _loc3_ = _kickSpeed;
            }
            _loc5_.shootFuncDeputize = _loc4_;
            _loc5_.shootSpeed = _loc3_;
            _loc5_.kicker = _robot;
            switch(_robot.robotDirect)
            {
               case "_Up":
                  _loc5_.setFlyDirect(0,-1);
                  break;
               case "_Down":
                  _loc5_.setFlyDirect(0,1);
                  break;
               case "_Left":
                  _loc5_.setFlyDirect(-1,0);
                  break;
               case "_Right":
                  _loc5_.setFlyDirect(1,0);
            }
            _map.deleBomb(param1,param2);
            _loc5_.engineArr.splice(0);
            _loc5_.startFly();
         }
      }
      
      override internal function changeStage(param1:AbstractRobot) : void
      {
         super.changeStage(param1);
         _holders[param1] = this;
         if(param1.vehicle == "")
         {
            param1.hitMove.hitHandleArr = kickBomb;
         }
         param1.propDelay = this;
         param1.footMcNum = 2;
         param1.setFootMc();
         _robot = param1;
      }
      
      // arremessa a bomba da casa à frente por cima do(s) bloco(s) que vier(em) depois dela
      private function throwFrom(robot:AbstractRobot) : void
      {
         var dx:int = 0;
         var dy:int = 0;
         switch(robot.robotDirect)
         {
            case "_Up":
               dy = -1;
               break;
            case "_Down":
               dy = 1;
               break;
            case "_Left":
               dx = -1;
               break;
            case "_Right":
               dx = 1;
         }
         var x:int = robot.xGrid + dx;
         var y:int = robot.yGrid + dy;
         if(!inside(x,y))
         {
            return;
         }
         var bomb:Bomb = _map.getBomb(x,y);
         if(bomb == null || !inside(x + dx,y + dy) || _map.getBox(x + dx,y + dy) == null)
         {
            return;
         }
         if(freeCell(x + dx,y + dy,dx,dy) == 0)
         {
            return;
         }
         fly(bomb,x,y,dx,dy);
      }
      
      private function inside(x:int, y:int) : Boolean
      {
         return x >= 0 && y >= 0 && x < _map.mapWid && y < _map.mapHei;
      }
      
      // distância até a primeira casa livre depois dos blocos (0 = não há onde cair)
      private function freeCell(x:int, y:int, dx:int, dy:int) : int
      {
         var n:int = 1;
         while(inside(x + dx * (n - 1),y + dy * (n - 1)))
         {
            if(_map.ifNull(x + dx * (n - 1),y + dy * (n - 1)))
            {
               return n;
            }
            n++;
         }
         return 0;
      }
      
      private function fly(bomb:Bomb, startX:int, startY:int, dx:int, dy:int) : void
      {
         var wid:int = _game.gridWid;
         var fromX:Number = startX * wid;
         var fromY:Number = startY * wid;
         var cells:int = freeCell(startX + dx,startY + dy,dx,dy);
         var frame:int = 0;
         var total:int = 8 + cells * 2;
         var step:Function = null;
         step = function():void
         {
            var t:Number = NaN;
            var more:int = 0;
            var toX:int = startX + dx * cells;
            var toY:int = startY + dy * cells;
            frame = frame + 1;
            t = Math.min(frame / total,1);
            bomb.xPos = fromX + (toX * wid - fromX) * t;
            bomb.yPos = fromY + (toY * wid - fromY) * t - Math.sin(Math.PI * t) * wid;
            if(t < 1)
            {
               return;
            }
            // a casa de destino pode ter sido ocupada durante o voo
            if(!_map.ifNull(toX,toY))
            {
               more = freeCell(toX + dx,toY + dy,dx,dy);
               if(more > 0)
               {
                  fromX = toX * wid;
                  fromY = toY * wid;
                  startX = toX;
                  startY = toY;
                  cells = more;
                  frame = 0;
                  total = 8 + more * 2;
                  return;
               }
            }
            bomb.xPos = toX * wid;
            bomb.yPos = toY * wid;
            bomb.resetEngine();
            bomb.resetMap();
            bomb.setCell(toX,toY);
            bomb.resetDisplay();
         };
         _map.deleBomb(startX,startY);
         bomb.engineArr.splice(0);
         bomb.engineArr.push(step);
         bomb.toTopLayer();
      }
      
      override protected function setNum() : void
      {
         _propNum = 6;
      }
   }
}

