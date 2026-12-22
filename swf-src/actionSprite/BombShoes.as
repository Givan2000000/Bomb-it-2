package actionSprite
{
   public class BombShoes extends AbstractProp
   {
      
      private var _kickSpeed:int;
      
      private var _robot:AbstractRobot;
      
      public function BombShoes(param1:Game, param2:int, param3:int)
      {
         super(param1,param2,param3);
         _kickSpeed = 7;
      }
      
      private function kickBomb(param1:int, param2:int) : void
      {
         var _loc3_:int = 0;
         var _loc4_:Function = null;
         var _loc5_:Bomb = null;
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
         if(param1.vehicle == "")
         {
            param1.hitMove.hitHandleArr = kickBomb;
         }
         param1.propDelay = this;
         param1.footMcNum = 2;
         param1.setFootMc();
         _robot = param1;
      }
      
      override protected function setNum() : void
      {
         _propNum = 6;
      }
   }
}

