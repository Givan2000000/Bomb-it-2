package actionSprite
{
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.text.TextField;
   import flash.utils.getDefinitionByName;
   
   public class AbstractWeapon extends AbstractProp
   {
      
      protected var _totalUseNum:int;
      
      protected var _playPos:Array;
      
      protected var _weaponName:String;
      
      protected var _robot:AbstractRobot;
      
      protected var _currentUseNum:int;
      
      protected var _weaponTimesMc:MovieClip;
      
      protected var _showWeaponMc:MovieClip;
      
      protected var _timesNum:TextField;
      
      protected var _showWeaponMcNum:int;
      
      public function AbstractWeapon(param1:Game, param2:int, param3:int)
      {
         super(param1,param2,param3);
      }
      
      internal function get robotDirect() : String
      {
         return _robot.robotDirect;
      }
      
      internal function initUseNum() : void
      {
         _currentUseNum = 0;
      }
      
      internal function get weaponPlay() : MovieClip
      {
         return _robot.weaponPlay;
      }
      
      protected function addWeaponProp() : void
      {
         if(_game.gameMode == "kill")
         {
            robot.weaponPropArr.push(this);
         }
      }
      
      override internal function changeStage(param1:AbstractRobot) : void
      {
         super.changeStage(param1);
         _robot = param1;
         addWeaponProp();
         setWeaponTimesMc();
      }
      
      protected function changeUseNum() : void
      {
         var _loc2_:int = int(_currentUseNum + 1);
         _currentUseNum = _loc2_;
         _timesNum.text = String(_totalUseNum - _currentUseNum);
      }
      
      protected function useWeapon() : void
      {
         var _loc1_:String = null;
         var _loc2_:Class = null;
         clearTelecontrolBomb();
         _loc1_ = String(_weaponName + robotDirect + "_Play");
         _loc2_ = getDefinitionByName(_loc1_) as Class;
         weaponPlay = MovieClip(new _loc2_());
         weaponPlay.x = _playPos[robotDirect][0];
         weaponPlay.y = _playPos[robotDirect][1];
         robot.stopStage();
         robot.inEngineArr.push(countWeaponPlay);
         changeUseNum();
      }
      
      protected function setWeaponTimesMc() : void
      {
         var ClassReference:Class = null;
         if(robot.weaponObj != null)
         {
            try
            {
               robot.weaponObj.weaponTimesMc.parent.removeChild(robot.weaponObj.weaponTimesMc);
            }
            catch(e:Error)
            {
            }
         }
         ClassReference = getDefinitionByName("showTimes") as Class;
         _weaponTimesMc = MovieClip(new ClassReference());
         _weaponTimesMc.x = robot.mc.x;
         _weaponTimesMc.y = robot.mc.y - 35;
         _timesNum = _weaponTimesMc.getChildByName("timesNum") as TextField;
         _timesNum.text = String(_totalUseNum - _currentUseNum);
         _showWeaponMc = _weaponTimesMc.getChildByName("showWeaponMc") as MovieClip;
         _showWeaponMc.gotoAndStop(_showWeaponMcNum);
      }
      
      protected function clearTelecontrolBomb() : void
      {
         var _loc1_:int = 0;
         if(_robot as PersonRobot)
         {
            return;
         }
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
      }
      
      internal function get robot() : AbstractRobot
      {
         return _robot;
      }
      
      internal function get weaponTimesMc() : MovieClip
      {
         return _weaponTimesMc;
      }
      
      internal function set weaponPlay(param1:MovieClip) : void
      {
         _robot.weaponPlay = param1;
      }
      
      internal function set totalUseNum(param1:int) : void
      {
         _totalUseNum = param1;
      }
      
      protected function countWeaponPlay() : void
      {
      }
   }
}

