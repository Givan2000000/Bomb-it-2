package actionSprite
{
   import flash.display.Stage;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   
   public class Person extends Dominate
   {
      
      protected var _RightStage:Boolean;
      
      protected var _rightKey:int;
      
      protected var _bombKey:int;
      
      protected var _remoteKey:int;
      
      protected var _throwKey:int;
      
      protected var _throwStage:Boolean;
      
      protected var _remoteStage:Boolean;
      
      protected var _downKey:int;
      
      protected var _countNum:int;
      
      protected var _LeftStage:Boolean;
      
      protected var _leftKey:int;
      
      protected var _listenerStage:Stage;
      
      protected var _upKey:int;
      
      protected var _UpStage:Boolean;
      
      protected var _DownStage:Boolean;
      
      public function Person(param1:Stage, param2:Control, param3:PersonRobot)
      {
         super();
         _listenerStage = param1;
         _control = param2;
         _robot = param3;
         init();
      }
      
      private function pauseDownHandle(param1:KeyboardEvent) : void
      {
         if(_robot != null)
         {
            switch(param1.keyCode)
            {
               case _leftKey:
                  _robot.funcDelay = _robot.moveLeft;
                  break;
               case _upKey:
                  _robot.funcDelay = _robot.moveUp;
                  break;
               case _rightKey:
                  _robot.funcDelay = _robot.moveRight;
                  break;
               case _downKey:
                  _robot.funcDelay = _robot.moveDown;
            }
         }
      }
      
      protected function init() : void
      {
         _robot.command = this;
         _remoteKey = -1;
         _throwKey = -1;
         _throwStage = false;
         _remoteStage = false;
         _UpStage = false;
         _DownStage = false;
         _LeftStage = false;
         _RightStage = false;
         _countNum = 0;
         _control.addBrickExp(startWork);
      }
      
      override internal function startListener() : void
      {
         _remoteStage = false;
         _throwStage = false;
         _listenerStage.addEventListener(KeyboardEvent.KEY_DOWN,DownHandle);
         _listenerStage.addEventListener(KeyboardEvent.KEY_UP,UpHandle);
      }
      
      public function get robot() : PersonRobot
      {
         return PersonRobot(_robot);
      }
      
      internal function set rightKey(param1:int) : void
      {
         _rightKey = param1;
      }
      
      override internal function pauseControl() : void
      {
         pasueListener();
         _listenerStage.addEventListener(KeyboardEvent.KEY_DOWN,pauseDownHandle);
         _listenerStage.addEventListener(KeyboardEvent.KEY_UP,pauseUpHandle);
      }
      
      protected function DownHandle(param1:KeyboardEvent) : void
      {
         if(_robot != null)
         {
            switch(param1.keyCode)
            {
               case _leftKey:
                  if(!_LeftStage)
                  {
                     _control.moveLeft(_robot);
                     _LeftStage = true;
                  }
                  break;
               case _upKey:
                  if(!_UpStage)
                  {
                     _control.moveUp(_robot);
                     _UpStage = true;
                  }
                  break;
               case _rightKey:
                  if(!_RightStage)
                  {
                     _control.moveRight(_robot);
                     _RightStage = true;
                  }
                  break;
               case _downKey:
                  if(!_DownStage)
                  {
                     _control.moveDown(_robot);
                     _DownStage = true;
                  }
                  break;
               case _bombKey:
                  _control.bomb(_robot);
                  break;
               case _throwKey:
                  if(!_throwStage)
                  {
                     _throwStage = true;
                     PlaneProp.tryThrow(_robot);
                  }
                  break;
               case _remoteKey:
                  if(!_remoteStage)
                  {
                     _remoteStage = true;
                     remoteBomb();
                  }
            }
         }
      }
      
      override internal function pasueListener() : void
      {
         _listenerStage.removeEventListener(KeyboardEvent.KEY_DOWN,DownHandle);
         _listenerStage.removeEventListener(KeyboardEvent.KEY_UP,UpHandle);
         clearMoveStage();
      }
      
      protected function startWork() : void
      {
         if(_countNum > 10)
         {
            _countNum = 0;
            startListener();
            _control.minBrickExp(startWork);
         }
         else
         {
            var _loc2_:int = int(_countNum + 1);
            _countNum = _loc2_;
         }
      }
      
      internal function set leftKey(param1:int) : void
      {
         _leftKey = param1;
      }
      
      override internal function startControl() : void
      {
         startListener();
         _listenerStage.removeEventListener(KeyboardEvent.KEY_DOWN,pauseDownHandle);
         _listenerStage.removeEventListener(KeyboardEvent.KEY_UP,pauseUpHandle);
      }
      
      internal function set upKey(param1:int) : void
      {
         _upKey = param1;
      }
      
      private function pauseUpHandle(param1:KeyboardEvent) : void
      {
         var _loc2_:Function = null;
         if(_robot != null)
         {
            switch(param1.keyCode)
            {
               case _leftKey:
                  _loc2_ = _robot.moveLeft;
                  break;
               case _upKey:
                  _loc2_ = _robot.moveUp;
                  break;
               case _rightKey:
                  _loc2_ = _robot.moveRight;
                  break;
               case _downKey:
                  _loc2_ = _robot.moveDown;
            }
            if(_loc2_ == _robot.funcDelay)
            {
               _robot.funcDelay = _robot.moveStop;
            }
         }
      }
      
      internal function set bombKey(param1:int) : void
      {
         _bombKey = param1;
      }
      
      internal function set throwKey(param1:int) : void
      {
         _throwKey = param1;
      }
      
      internal function set remoteKey(param1:int) : void
      {
         _remoteKey = param1;
      }
      
      private function remoteBomb() : void
      {
         var _loc2_:int = 0;
         while(_loc2_ < _robot.bombArr.length)
         {
            if(_robot.bombArr[_loc2_] as TelecontrolBomb)
            {
               _robot.bombArr[_loc2_].dispatchEvent(new Event("_Blast"));
               return;
            }
            _loc2_++;
         }
         var _loc1_:TelecontrolProp = _robot.weaponObj as TelecontrolProp;
         if(_loc1_ != null)
         {
            _loc1_.remoteUse();
         }
      }
      
      internal function set downKey(param1:int) : void
      {
         _downKey = param1;
      }
      
      protected function UpHandle(param1:KeyboardEvent) : void
      {
         if(_robot != null)
         {
            switch(param1.keyCode)
            {
               case _leftKey:
                  _LeftStage = false;
                  _control.moveStop(_robot,"_Left");
                  break;
               case _upKey:
                  _UpStage = false;
                  _control.moveStop(_robot,"_Up");
                  break;
               case _rightKey:
                  _RightStage = false;
                  _control.moveStop(_robot,"_Right");
                  break;
               case _downKey:
                  _DownStage = false;
                  _control.moveStop(_robot,"_Down");
                  break;
               case _remoteKey:
                  _remoteStage = false;
                  break;
               case _throwKey:
                  _throwStage = false;
            }
         }
      }
      
      private function clearMoveStage() : void
      {
         _UpStage = false;
         _DownStage = false;
         _LeftStage = false;
         _RightStage = false;
      }
   }
}

