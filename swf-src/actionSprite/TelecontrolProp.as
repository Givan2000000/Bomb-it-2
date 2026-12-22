package actionSprite
{
   import flash.events.Event;
   
   public class TelecontrolProp extends AbstractWeapon
   {
      
      private var _bomb:Bomb;
      
      public function TelecontrolProp(param1:Game, param2:int, param3:int)
      {
         super(param1,param2,param3);
         _totalUseNum = 1;
         _currentUseNum = 0;
      }
      
      override protected function init(param1:int, param2:int) : void
      {
         super.init(param1,param2);
         this.addEventListener("haveBlast",bombHaveBlastHandle);
      }
      
      override internal function changeStage(param1:AbstractRobot) : void
      {
         _showWeaponMcNum = 8;
         super.changeStage(param1);
         _robot = param1;
         param1.weaponObj = this;
         param1.setWeaponMc("telecontrol");
         if(param1 as AIRobot)
         {
            param1.bombHandleSurrogate = useWeapon;
         }
         else
         {
            param1.initBombHandle();
         }
      }
      
      internal function remoteUse() : void
      {
         useWeapon();
      }
      
      override protected function changeUseNum() : void
      {
         super.changeUseNum();
         _showWeaponMcNum = 9;
         _showWeaponMc.gotoAndStop(_showWeaponMcNum);
      }
      
      override protected function useWeapon() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < _robot.bombArr.length)
         {
            if(_robot.bombArr[_loc1_] as TelecontrolBomb)
            {
               _robot.bombArr[_loc1_].dispatchEvent(new Event("_Blast"));
               return;
            }
            _loc1_++;
         }
         if(_map.ifNull(_robot.xGrid,_robot.yGrid))
         {
            _bomb = new TelecontrolBomb(_game,_robot,this);
            _robot.bombArr.push(_bomb);
            changeUseNum();
         }
      }
      
      private function bombHaveBlastHandle(param1:Event) : void
      {
         if(_currentUseNum >= _totalUseNum)
         {
            if(robot.weaponObj == this)
            {
               robot.initWeapon();
            }
         }
      }
      
      override protected function setNum() : void
      {
         _propNum = 17;
      }
   }
}

