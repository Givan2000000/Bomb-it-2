package actionSprite
{
   import flash.geom.Point;
   
   public class SpringBoard extends AbstractLandform
   {
      
      private var _speed:int;
      
      public function SpringBoard(param1:Game, param2:int, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function init(param1:int, param2:int) : void
      {
         super.init(param1,param2);
         _speed = 5;
      }
      
      private function xExcursionDispose(param1:AbstractRobot, param2:Point) : String
      {
         if(param1.xPos - param1.xGrid * _gridWid > 0)
         {
            param2.x = -1;
         }
         else if(param1.xPos - param1.xGrid * _gridWid < 0)
         {
            param2.x = 1;
         }
         else
         {
            param2.x = 0;
         }
         return "y";
      }
      
      private function yExcursionDispose(param1:AbstractRobot, param2:Point) : String
      {
         if(param1.yPos - param1.yGrid * _gridWid > 0)
         {
            param2.y = -1;
         }
         else if(param1.yPos - param1.yGrid * _gridWid < 0)
         {
            param2.y = 1;
         }
         else
         {
            param2.y = 0;
         }
         return "x";
      }
      
      override protected function setMc() : void
      {
         super.setMc();
         _mc.gotoAndStop(40);
      }
      
      // Quem chama marca o robô como "jump" mesmo sem salto; inEngineArr roda depois, no mesmo quadro,
      // e devolve o estado para o trampolim voltar a funcionar.
      private function cancelJump(robot:AbstractRobot) : void
      {
         var restore:Function = null;
         restore = function():void
         {
            if(robot.state == "jump")
            {
               robot.state = null;
            }
            robot.inEngineArr.splice(robot.inEngineArr.indexOf(restore),1);
         };
         robot.inEngineArr.push(restore);
      }
      
      internal function robotJump(param1:String, param2:AbstractRobot) : Array
      {
         var _loc3_:Point = null;
         var _loc4_:Point = null;
         var _loc5_:String = null;
         _loc3_ = new Point();
         _loc4_ = new Point();
         if(Boolean(_map.getItem(param2.xGrid + (param1 == "_Left" ? -2 : (param1 == "_Right" ? 2 : 0)),param2.yGrid + (param1 == "_Up" ? -2 : (param1 == "_Down" ? 2 : 0))) as Box))
         {
            // Destino ocupado por bloco: não salta (senão o robô fica preso dentro dele).
            cancelJump(param2);
            return new Array(null,null,null);
         }
         param2.changeRobotMc("_Jump");
         switch(param1)
         {
            case "_Up":
               _loc3_.x = param2.xGrid;
               _loc3_.y = param2.yGrid - 2;
               _loc4_.y = -_speed;
               _loc5_ = xExcursionDispose(param2,_loc4_);
               break;
            case "_Down":
               _loc3_.x = param2.xGrid;
               _loc3_.y = param2.yGrid + 2;
               _loc4_.y = _speed;
               _loc5_ = xExcursionDispose(param2,_loc4_);
               break;
            case "_Left":
               _loc3_.x = param2.xGrid - 2;
               _loc3_.y = param2.yGrid;
               _loc4_.x = -_speed;
               _loc5_ = yExcursionDispose(param2,_loc4_);
               break;
            case "_Right":
               _loc3_.x = param2.xGrid + 2;
               _loc3_.y = param2.yGrid;
               _loc4_.x = _speed;
               _loc5_ = yExcursionDispose(param2,_loc4_);
         }
         return new Array(_loc3_,_loc4_,_loc5_);
      }
   }
}

