package actionSprite
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.utils.getDefinitionByName;
   
   public class Bomb extends AbstractMoveItem
   {
      
      private static var _normalBlastTime:int = 60;
      
      private var _player:Player;
      
      protected var _blastMc:String;
      
      protected var _blastArr:Array;
      
      protected var _hitMove:HitMove;
      
      protected var _bombMc:String;
      
      private var _shootSpeed:int;
      
      protected var _bombPow:int;
      
      protected var _engineArr:Array;
      
      protected var _currentX:int;
      
      protected var _blastTime:int;
      
      protected var _currentY:int;
      
      protected var _time:int;
      
      private var _shootFuncDeputize:Function;
      
      private var _kicker:AbstractRobot;
      
      private var _flyDx:int;
      
      private var _flyDy:int;
      
      protected var _continueTime:int;
      
      public function Bomb(param1:Game, param2:BombAdder)
      {
         _game = param1;
         super();
         _player = param2.player;
         init();
      }
      
      public static function get blastTime() : int
      {
         return _normalBlastTime;
      }
      
      internal function get hitMove() : HitMove
      {
         return _hitMove;
      }
      
      internal function rightAfoul(param1:int) : void
      {
         _hitMove.rightAfoul(param1);
      }
      
      protected function bombPos() : void
      {
         if(xGrid != _currentX || yGrid != _currentY)
         {
            _map.addBomb(xGrid,yGrid,this);
            _map.deleBomb(_currentX,_currentY);
            _currentX = xGrid;
            _currentY = yGrid;
         }
      }
      
      public function get bombPow() : int
      {
         return _bombPow;
      }
      
      protected function blastHandle(param1:Event) : void
      {
         _time = _blastTime + 1;
      }
      
      internal function resetEngine() : void
      {
         _engineArr = new Array(takeCount,bombTrans,bombPos);
      }
      
      override internal function resetDisplay() : void
      {
         _mainContainer.removeChild(_container);
         _mainContainer = _game.getDisArr(yGrid).getChildAt(2) as Sprite;
         _mainContainer.addChild(_container);
      }
      
      public function get robot() : AbstractRobot
      {
         return AbstractRobot(_robot);
      }
      
      internal function set shootFuncDeputize(param1:Function) : void
      {
         _shootFuncDeputize = param1;
      }
      
      internal function setCell(param1:int, param2:int) : void
      {
         _currentX = param1;
         _currentY = param2;
      }
      
      internal function toTopLayer() : void
      {
         _mainContainer.removeChild(_container);
         _mainContainer = _game.getDisArr(_map.mapHei - 1).getChildAt(2) as Sprite;
         _mainContainer.addChild(_container);
      }
      
      internal function startFly() : void
      {
         engineArr.push(kickedFly);
      }
      
      public function get leavingsTime() : int
      {
         var _loc1_:int = 0;
         return int(_blastTime - _time);
      }
      
      internal function ended() : void
      {
         if(_continueTime > 15)
         {
            _map.deleBomb(xGrid,yGrid);
            _mainContainer.removeChild(_container);
            _game.control.minBlast(this);
            deleFire();
         }
         var _loc2_:int = int(_continueTime + 1);
         _continueTime = _loc2_;
      }
      
      internal function get engineArr() : Array
      {
         return _engineArr;
      }
      
      protected function takeCount() : void
      {
         if(_time > _blastTime)
         {
            _game.soundManager.creatSound("bomb");
            blast();
            _game.control.minBomb(bombEngine);
            _robot.deleteBomb(this);
            --_robot.bombNum;
         }
         else
         {
            var _loc2_:int = int(_time + 1);
            _time = _loc2_;
         }
      }
      
      internal function set kicker(param1:AbstractRobot) : void
      {
         _kicker = param1;
      }
      
      internal function setFlyDirect(param1:int, param2:int) : void
      {
         _flyDx = param1;
         _flyDy = param2;
      }
      
      private function flyHitRobot() : AbstractRobot
      {
         var _loc1_:AbstractRobot = null;
         var _loc2_:Number = xPos + _flyDx * Math.abs(_shootSpeed);
         var _loc3_:Number = yPos + _flyDy * Math.abs(_shootSpeed);
         for each(_loc1_ in _game.robotArr)
         {
            if(_loc1_ != _kicker && _loc1_.state != "dead")
            {
               if(_loc2_ < _loc1_.xPos + _loc1_.itemWid && _loc2_ + itemWid > _loc1_.xPos && _loc3_ < _loc1_.yPos + _loc1_.itemHei && _loc3_ + itemHei > _loc1_.yPos)
               {
                  return _loc1_;
               }
            }
         }
         return null;
      }
      
      private function snapBeforeRobot(param1:AbstractRobot) : void
      {
         if(_flyDx > 0)
         {
            xPos = Math.floor((param1.xPos - itemWid) / _gridWid) * _gridWid;
         }
         else if(_flyDx < 0)
         {
            xPos = Math.ceil((param1.xPos + param1.itemWid) / _gridWid) * _gridWid;
         }
         else if(_flyDy > 0)
         {
            yPos = Math.floor((param1.yPos - itemHei) / _gridWid) * _gridWid;
         }
         else if(_flyDy < 0)
         {
            yPos = Math.ceil((param1.yPos + param1.itemHei) / _gridWid) * _gridWid;
         }
      }
      
      private function kickedFly() : void
      {
         _currentX = xGrid;
         _currentY = yGrid;
         var _hitRobot:AbstractRobot = flyHitRobot();
         if(_hitRobot != null)
         {
            snapBeforeRobot(_hitRobot);
            _hitMove.ifHit = true;
         }
         else
         {
            shootFunc();
         }
         if(_hitMove.ifHit == true)
         {
            engineArr.splice(engineArr.lastIndexOf(kickedFly),1);
            resetEngine();
            resetMap();
            _shootSpeed = 0;
            _shootFuncDeputize = null;
            _hitMove.ifHit = false;
         }
      }
      
      internal function set shootSpeed(param1:int) : void
      {
         _shootSpeed = param1;
      }
      
      protected function setBombMc() : void
      {
         _bombMc = "bomb0";
      }
      
      protected function setBlastMc() : void
      {
         _blastMc = "exp0";
      }
      
      protected function init() : void
      {
         _hitMove = new HitMove(this,_game);
         _ifBurst = true;
         setBombPow();
         xPos = _robot.xGrid * _gridWid;
         yPos = _robot.yGrid * _gridWid;
         setMapInfo();
         _continueTime = 0;
         _mainContainer = _game.getDisArr(yGrid).getChildAt(2) as Sprite;
         _mainContainer.addChild(_container);
         setBombMc();
         setBlastMc();
         creatMc();
         blastMode();
         _game.control.addBomb(bombEngine);
         _blastArr = new Array();
         addEventListener("_Blast",blastHandle);
         addBombSound();
      }
      
      protected function bombTrans() : void
      {
         if(_map.getTransmittal(xGrid,yGrid))
         {
            _map.getTransmittal(xGrid,yGrid).bombTrans(this);
         }
      }
      
      internal function upAfoul(param1:int) : void
      {
         _hitMove.upAfoul(param1);
      }
      
      protected function deleFire() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < _blastArr.length)
         {
            _map.setFire(_blastArr[_loc1_][0],_blastArr[_loc1_][1],false);
            _loc1_++;
         }
      }
      
      internal function leftAfoul(param1:int) : void
      {
         _hitMove.leftAfoul(param1);
      }
      
      override internal function motionEnd() : void
      {
         resetMap();
         _mainContainer = _game.getDisArr(yGrid);
         _mainContainer.addChild(_container);
         super.motionEnd();
      }
      
      protected function get _robot() : AbstractRobot
      {
         return _player.robot;
      }
      
      protected function setMapInfo() : void
      {
         _map.addBomb(xGrid,yGrid,this);
      }
      
      internal function downAfoul(param1:int) : void
      {
         _hitMove.downAfoul(param1);
      }
      
      internal function shootFunc() : void
      {
         _shootFuncDeputize(_shootSpeed);
      }
      
      internal function bombEngine() : void
      {
         var _loc1_:Function = null;
         for each(_loc1_ in _engineArr)
         {
            _loc1_();
         }
      }
      
      internal function resetMap() : void
      {
         _map.addBomb(xGrid,yGrid,this);
      }
      
      protected function setBombPow() : void
      {
         _bombPow = _robot.bombPow;
      }
      
      protected function blastMode() : void
      {
         _time = 0;
         _blastTime = _normalBlastTime;
         _engineArr = new Array(takeCount,bombTrans,bombPos);
      }
      
      protected function addBombSound() : void
      {
         _game.soundManager.creatSound("addBomb");
      }
      
      internal function blast() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = false;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:Array = null;
         var _loc8_:Class = null;
         var _loc9_:int = 0;
         var _loc10_:MovieClip = null;
         var _loc11_:AbstractRobot = null;
         var _loc12_:MovieClip = null;
         var _loc13_:Array = null;
         var _loc14_:MovieClip = null;
         var _loc15_:Array = null;
         var _loc16_:MovieClip = null;
         var _loc17_:Array = null;
         var _loc18_:MovieClip = null;
         var _loc19_:Array = null;
         removeEventListener("_Blast",blastHandle);
         if(_mc != null)
         {
            _mc.parent.removeChild(_mc);
         }
         _loc1_ = true;
         _loc2_ = true;
         _loc3_ = true;
         _loc4_ = true;
         _map.setFire(xGrid,yGrid,true);
         _loc7_ = new Array(xGrid,yGrid);
         _blastArr.push(_loc7_);
         if(_map.getProp(xGrid,yGrid) != null)
         {
            _map.getProp(xGrid,yGrid).deleProp();
         }
         else if(_map.getRobot(xGrid,yGrid) != null)
         {
            _loc5_ = int(_map.getRobot(xGrid,yGrid).length);
            for each(_loc11_ in _map.getRobot(xGrid,yGrid))
            {
               if(_loc11_.ifBurst)
               {
                  if(_loc11_ != _robot)
                  {
                     _robot.bombRobotScore();
                  }
                  else if(_loc11_ == _robot)
                  {
                     _robot.killSelf();
                  }
               }
            }
         }
         _loc8_ = getDefinitionByName(_blastMc) as Class;
         _loc9_ = 1;
         while(_loc9_ < _bombPow + 1)
         {
            if(_loc1_)
            {
               if(yGrid - _loc9_ > -1)
               {
                  if(_map.ifNull(xGrid,yGrid - _loc9_) || _map.getItem(xGrid,yGrid - _loc9_).ifBurst == true && !(_map.getItem(xGrid,yGrid - _loc9_) as Bomb))
                  {
                     _loc12_ = MovieClip(new _loc8_());
                     if(_loc9_ == _bombPow)
                     {
                        _loc12_.gotoAndStop(3);
                     }
                     else
                     {
                        _loc12_.gotoAndStop(2);
                     }
                     _loc12_.y = _mc.y - _loc9_ * _gridWid;
                     _loc12_.x = _mc.x;
                     _container.addChild(_loc12_);
                     _map.setFire(xGrid,yGrid - _loc9_,true);
                     _loc13_ = new Array(xGrid,yGrid - _loc9_);
                     _blastArr.push(_loc13_);
                  }
                  if(!_map.ifNull(xGrid,yGrid - _loc9_))
                  {
                     _loc1_ = false;
                     if(_map.getItem(xGrid,yGrid - _loc9_).ifBurst == true)
                     {
                        if(_map.getBox(xGrid,yGrid - _loc9_) as Box)
                        {
                           _map.getBox(xGrid,yGrid - _loc9_).deleteBox();
                           _map.deleteItem(xGrid,yGrid - _loc9_);
                           _robot.bombItemScore();
                        }
                        else if(_map.getBomb(xGrid,yGrid - _loc9_) as Bomb)
                        {
                           _map.getBomb(xGrid,yGrid - _loc9_).dispatchEvent(new Event("_Blast"));
                        }
                     }
                  }
                  else if(_map.getProp(xGrid,yGrid - _loc9_) != null)
                  {
                     if(_map.getProp(xGrid,yGrid - _loc9_).ifBurst == true)
                     {
                        _map.getProp(xGrid,yGrid - _loc9_).deleProp();
                     }
                  }
                  else if(_map.getRobot(xGrid,yGrid - _loc9_) != null)
                  {
                     _loc5_ = int(_map.getRobot(xGrid,yGrid - _loc9_).length);
                     _loc6_ = 0;
                     while(_loc6_ < _loc5_)
                     {
                        if(_map.getRobot(xGrid,yGrid - _loc9_)[_loc6_].ifBurst)
                        {
                           if(_map.getRobot(xGrid,yGrid - _loc9_)[_loc6_] != _robot)
                           {
                              _robot.bombRobotScore();
                           }
                           if(_map.getRobot(xGrid,yGrid - _loc9_)[_loc6_] == _robot)
                           {
                              _robot.killSelf();
                           }
                        }
                        _loc6_++;
                     }
                  }
               }
            }
            if(_loc2_)
            {
               if(yGrid + _loc9_ < _game.mapSite.mapHei)
               {
                  if(_map.ifNull(xGrid,yGrid + _loc9_) || _map.getItem(xGrid,yGrid + _loc9_).ifBurst == true && !(_map.getItem(xGrid,yGrid + _loc9_) as Bomb))
                  {
                     _loc14_ = MovieClip(new _loc8_());
                     if(_loc9_ == _bombPow)
                     {
                        _loc14_.gotoAndStop(9);
                     }
                     else
                     {
                        _loc14_.gotoAndStop(8);
                     }
                     _loc14_.y = _mc.y + _loc9_ * _gridWid;
                     _loc14_.x = _mc.x;
                     _container.addChild(_loc14_);
                     _map.setFire(xGrid,yGrid + _loc9_,true);
                     _loc15_ = new Array(xGrid,yGrid + _loc9_);
                     _blastArr.push(_loc15_);
                  }
                  if(!_map.ifNull(xGrid,yGrid + _loc9_))
                  {
                     _loc2_ = false;
                     if(_map.getItem(xGrid,yGrid + _loc9_).ifBurst == true)
                     {
                        if(_map.getBox(xGrid,yGrid + _loc9_) as Box)
                        {
                           _map.getBox(xGrid,yGrid + _loc9_).deleteBox();
                           _map.deleteItem(xGrid,yGrid + _loc9_);
                           _robot.bombItemScore();
                        }
                        else if(_map.getBomb(xGrid,yGrid + _loc9_) as Bomb)
                        {
                           _map.getBomb(xGrid,yGrid + _loc9_).dispatchEvent(new Event("_Blast"));
                        }
                     }
                  }
                  else if(_map.getProp(xGrid,yGrid + _loc9_) != null)
                  {
                     if(_map.getProp(xGrid,yGrid + _loc9_).ifBurst == true)
                     {
                        _map.getProp(xGrid,yGrid + _loc9_).deleProp();
                     }
                  }
                  else if(_map.getRobot(xGrid,yGrid + _loc9_) != null)
                  {
                     _loc5_ = int(_map.getRobot(xGrid,yGrid + _loc9_).length);
                     _loc6_ = 0;
                     while(_loc6_ < _loc5_)
                     {
                        if(_map.getRobot(xGrid,yGrid + _loc9_)[_loc6_].ifBurst)
                        {
                           if(_map.getRobot(xGrid,yGrid + _loc9_)[_loc6_] != _robot)
                           {
                              _robot.bombRobotScore();
                           }
                           if(_map.getRobot(xGrid,yGrid + _loc9_)[_loc6_] == _robot)
                           {
                              _robot.killSelf();
                           }
                        }
                        _loc6_++;
                     }
                  }
               }
            }
            if(_loc3_)
            {
               if(xGrid - _loc9_ > -1)
               {
                  if(_map.ifNull(xGrid - _loc9_,yGrid) || _map.getItem(xGrid - _loc9_,yGrid).ifBurst == true && !(_map.getItem(xGrid - _loc9_,yGrid) as Bomb))
                  {
                     _loc16_ = MovieClip(new _loc8_());
                     if(_loc9_ == _bombPow)
                     {
                        _loc16_.gotoAndStop(7);
                     }
                     else
                     {
                        _loc16_.gotoAndStop(6);
                     }
                     _loc16_.y = _mc.y;
                     _loc16_.x = _mc.x - _loc9_ * _gridWid;
                     _container.addChild(_loc16_);
                     _map.setFire(xGrid - _loc9_,yGrid,true);
                     _loc17_ = new Array(xGrid - _loc9_,yGrid);
                     _blastArr.push(_loc17_);
                  }
                  if(!_map.ifNull(xGrid - _loc9_,yGrid))
                  {
                     _loc3_ = false;
                     if(_map.getItem(xGrid - _loc9_,yGrid).ifBurst == true)
                     {
                        if(_map.getBox(xGrid - _loc9_,yGrid) as Box)
                        {
                           _map.getBox(xGrid - _loc9_,yGrid).deleteBox();
                           _map.deleteItem(xGrid - _loc9_,yGrid);
                           _robot.bombItemScore();
                        }
                        else if(_map.getBomb(xGrid - _loc9_,yGrid) as Bomb)
                        {
                           _map.getBomb(xGrid - _loc9_,yGrid).dispatchEvent(new Event("_Blast"));
                        }
                     }
                  }
                  else if(_map.getProp(xGrid - _loc9_,yGrid) != null)
                  {
                     if(_map.getProp(xGrid - _loc9_,yGrid).ifBurst == true)
                     {
                        _map.getProp(xGrid - _loc9_,yGrid).deleProp();
                     }
                  }
                  else if(_map.getRobot(xGrid - _loc9_,yGrid) != null)
                  {
                     _loc5_ = int(_map.getRobot(xGrid - _loc9_,yGrid).length);
                     _loc6_ = 0;
                     while(_loc6_ < _loc5_)
                     {
                        if(_map.getRobot(xGrid - _loc9_,yGrid)[_loc6_].ifBurst)
                        {
                           if(_map.getRobot(xGrid - _loc9_,yGrid)[_loc6_] != _robot)
                           {
                              _robot.bombRobotScore();
                           }
                           if(_map.getRobot(xGrid - _loc9_,yGrid)[_loc6_] == _robot)
                           {
                              _robot.killSelf();
                           }
                        }
                        _loc6_++;
                     }
                  }
               }
            }
            if(_loc4_)
            {
               if(xGrid + _loc9_ < _game.mapSite.mapWid)
               {
                  if(_map.ifNull(xGrid + _loc9_,yGrid) || _map.getItem(xGrid + _loc9_,yGrid).ifBurst == true && !(_map.getItem(xGrid + _loc9_,yGrid) as Bomb))
                  {
                     _loc18_ = MovieClip(new _loc8_());
                     if(_loc9_ == _bombPow)
                     {
                        _loc18_.gotoAndStop(5);
                     }
                     else
                     {
                        _loc18_.gotoAndStop(4);
                     }
                     _loc18_.y = _mc.y;
                     _loc18_.x = _mc.x + _loc9_ * _gridWid;
                     _container.addChild(_loc18_);
                     _map.setFire(xGrid + _loc9_,yGrid,true);
                     _loc19_ = new Array(xGrid + _loc9_,yGrid);
                     _blastArr.push(_loc19_);
                  }
                  if(!_map.ifNull(xGrid + _loc9_,yGrid))
                  {
                     _loc4_ = false;
                     if(_map.getItem(xGrid + _loc9_,yGrid).ifBurst == true)
                     {
                        if(_map.getBox(xGrid + _loc9_,yGrid) as Box)
                        {
                           _map.getBox(xGrid + _loc9_,yGrid).deleteBox();
                           _map.deleteItem(xGrid + _loc9_,yGrid);
                           _robot.bombItemScore();
                        }
                        else if(_map.getBomb(xGrid + _loc9_,yGrid) as Bomb)
                        {
                           _map.getBomb(xGrid + _loc9_,yGrid).dispatchEvent(new Event("_Blast"));
                        }
                     }
                  }
                  else if(_map.getProp(xGrid + _loc9_,yGrid) != null)
                  {
                     if(_map.getProp(xGrid + _loc9_,yGrid).ifBurst == true)
                     {
                        map.getProp(xGrid + _loc9_,yGrid).deleProp();
                     }
                  }
                  else if(_map.getRobot(xGrid + _loc9_,yGrid) != null)
                  {
                     _loc5_ = int(_map.getRobot(xGrid + _loc9_,yGrid).length);
                     _loc6_ = 0;
                     while(_loc6_ < _loc5_)
                     {
                        if(_map.getRobot(xGrid + _loc9_,yGrid)[_loc6_].ifBurst)
                        {
                           if(_map.getRobot(xGrid + _loc9_,yGrid)[_loc6_] != _robot)
                           {
                              _robot.bombRobotScore();
                           }
                           if(_map.getRobot(xGrid + _loc9_,yGrid)[_loc6_] == _robot)
                           {
                              _robot.killSelf();
                           }
                        }
                        _loc6_++;
                     }
                  }
               }
            }
            _loc9_++;
         }
         _loc10_ = MovieClip(new _loc8_());
         _loc10_.stop();
         _container.addChild(_loc10_);
         _game.control.addBlast(ended);
      }
      
      protected function creatMc() : void
      {
         var _loc1_:Class = null;
         _loc1_ = getDefinitionByName(_bombMc) as Class;
         _mc = MovieClip(new _loc1_());
         _container.addChild(_mc);
      }
   }
}

