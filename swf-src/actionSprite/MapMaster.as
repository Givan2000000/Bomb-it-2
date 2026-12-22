package actionSprite
{
   import flash.events.TimerEvent;
   import flash.geom.Point;
   import flash.utils.Timer;
   import flash.utils.getDefinitionByName;
   
   public class MapMaster
   {
      
      private var _row:int;
      
      private var _propType:Class;
      
      private var _map:Map;
      
      private var _intervalCreatFrame:int;
      
      private var _propTotal:int;
      
      private var _nullArr:Array;
      
      private var _propProb:Number;
      
      private var _intervalCreatTime:int;
      
      private var _propArr:Array;
      
      private var _diffeNum:int;
      
      private var _coinFirstNum:int;
      
      private var _currentCoinNum:int;
      
      private var _startTimer:Timer;
      
      private var _game:Game;
      
      private var _propCurrent:int;
      
      private var _vehicleNum:int;
      
      private var _coinProb:Number;
      
      private var _propKind:int;
      
      private var _beginNum:int;
      
      public function MapMaster(param1:Game)
      {
         super();
         _game = param1;
         init();
      }
      
      internal function set propArr(param1:Array) : void
      {
         _propArr = param1;
      }
      
      internal function get propArr() : Array
      {
         return _propArr;
      }
      
      public function setNull(param1:int, param2:int, param3:Number) : void
      {
         _map.setNull(param1,param2,param3);
      }
      
      private function newBox(param1:int, param2:int, param3:int, param4:Boolean) : void
      {
         var _loc5_:Box = null;
         _loc5_ = new Box(_game,param1,param2,param3);
         _loc5_.xGrid = param2;
         _loc5_.yGrid = param3;
         _loc5_.ifBurst = param4;
      }
      
      private function init() : void
      {
         _propKind = 3;
         _map = _game.mapSite;
         _propTotal = 32;
         _vehicleNum = 4;
         _propCurrent = 0;
         _propProb = 0.6;
         _coinProb = 0.3;
         _coinFirstNum = 5;
         _currentCoinNum = _coinFirstNum;
         _intervalCreatFrame = 0;
         _intervalCreatTime = 6;
         _diffeNum = Math.random() * (5 - 3 + 1);
         _nullArr = new Array();
         propType = "CoinProp";
      }
      
      private function creatRow(param1:int, param2:int, param3:Array) : void
      {
         var _loc4_:int = 0;
         var _loc5_:Number = NaN;
         _loc4_ = 0;
         while(_loc4_ < _map.mapWid)
         {
            if(_map.getMidBox(_loc4_,param1) == 3)
            {
               newBox(_beginNum + 8,_loc4_,param1,false);
            }
            else if(_map.getMidBox(_loc4_,param1) == 2)
            {
               newBox(_beginNum + 8,_loc4_,param1,false);
               setBoxVis(_loc4_,param1,false);
            }
            else
            {
               _loc5_ = Math.random();
               if(_loc5_ > _map.getNull(_loc4_,param1) && _loc5_ < _map.getFixedBox(_loc4_,param1) + _map.getNull(_loc4_,param1))
               {
                  if(_map.getFixedBoxMc(_loc4_,param1) == -1)
                  {
                     newBox(setRadomNum(2,_beginNum + 5,0),_loc4_,param1,false);
                  }
                  else
                  {
                     newBox(_beginNum + 5 + _map.getFixedBoxMc(_loc4_,param1),_loc4_,param1,false);
                  }
               }
               else if(_loc5_ > _map.getFixedBox(_loc4_,param1) + _map.getNull(_loc4_,param1) && _loc5_ < _map.getFixedBox(_loc4_,param1) + _map.getUnfixedBox(_loc4_,param1) + _map.getNull(_loc4_,param1))
               {
                  newBox(setRadomNum(3,_beginNum,param2),_loc4_,param1,true);
               }
               else if(!(_loc4_ == 1 && param1 == 1 || _loc4_ == _map.mapWid - 2 && param1 == 1 || _loc4_ == 1 && param1 == 13 || _loc4_ == _map.mapWid - 2 && param1 == 13))
               {
                  if(_map.ifNull(_loc4_,param1))
                  {
                     param3.push(new Point(_loc4_,param1));
                  }
               }
            }
            _loc4_++;
         }
         var _loc7_:int = int(_row + 1);
         _row = _loc7_;
      }
      
      internal function get propCurrent() : int
      {
         return _propCurrent;
      }
      
      internal function get propTotal() : int
      {
         return _propTotal;
      }
      
      private function newProp(param1:int, param2:int) : void
      {
         new _propType(_game,param1,param2);
      }
      
      public function setFixedProb(param1:int, param2:int, param3:Number, param4:int = -1) : void
      {
         _map.setFixedBox(param1,param2,param3);
         _map.setFixedBoxMc(param1,param2,param4);
      }
      
      internal function set propCurrent(param1:int) : void
      {
         _propCurrent += param1;
      }
      
      internal function set propProb(param1:Number) : void
      {
         _propProb = param1;
      }
      
      public function creatBoxs() : void
      {
         _row = 0;
         creatRow(_row,_diffeNum,_nullArr);
         _startTimer = new Timer(160);
         _startTimer.addEventListener("timer",timerHandle);
         _startTimer.start();
      }
      
      public function setUnfixedProb(param1:int, param2:int, param3:Number) : void
      {
         _map.setUnfixedBox(param1,param2,param3);
      }
      
      private function creatCoin(param1:Array) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Point = null;
         _loc2_ = 0;
         while(_loc2_ < _coinFirstNum)
         {
            if(param1.length > 0)
            {
               _loc3_ = param1[Math.floor(Math.random() * param1.length)];
               param1.splice(param1.indexOf(_loc3_),1);
               newProp(_loc3_.x,_loc3_.y);
            }
            _loc2_++;
         }
         _game.control.addEngine(intervalCreatCoin);
      }
      
      private function timerHandleOver() : void
      {
         _row = 0;
         _startTimer.stop();
         _startTimer = null;
         _game.mapLoadComplete();
      }
      
      internal function set propTotal(param1:int) : void
      {
         _propTotal += param1;
      }
      
      public function setOtherProb(param1:int, param2:int, param3:Number) : void
      {
         _map.setOther(param1,param2,param3);
      }
      
      private function timerHandle(param1:TimerEvent) : void
      {
         var _loc2_:int = 0;
         if(_row < _game.mapSite.mapHei)
         {
            creatRow(_row,_diffeNum,_nullArr);
         }
         else
         {
            if(_game.gameMode == "collect")
            {
               creatCoin(_nullArr);
            }
            else if(_game.gameMode == "arcade")
            {
               if(_game.gameDiff == "easy")
               {
                  _loc2_ = 0;
                  while(_loc2_ < _game.playerNum)
                  {
                     new NombrilProp(_game,_game.robotPosArr[_loc2_][0],_game.robotPosArr[_loc2_][1]);
                     _loc2_++;
                  }
               }
            }
            timerHandleOver();
         }
      }
      
      public function set beginNum(param1:int) : void
      {
         _beginNum = param1;
      }
      
      private function setRadomNum(param1:int, param2:int, param3:int) : int
      {
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:Number = NaN;
         _loc4_ = 1 / param1;
         _loc5_ = Math.random();
         _loc6_ = 1 + param3;
         _loc8_ = _loc4_;
         while(_loc8_ < 1.2)
         {
            if(_loc5_ < _loc8_)
            {
               _loc7_ = param2;
               break;
            }
            if(_loc5_ > _loc8_ && _loc5_ < _loc8_ + _loc4_)
            {
               _loc7_ = param2 + _loc6_;
               break;
            }
            _loc6_++;
            _loc8_ += _loc4_;
         }
         return _loc7_;
      }
      
      internal function get propProb() : Number
      {
         return _propProb;
      }
      
      internal function get vehicleNum() : int
      {
         return _vehicleNum;
      }
      
      public function setBoxVis(param1:int, param2:int, param3:Boolean) : void
      {
         _map.getBox(param1,param2).setVisible(param3);
      }
      
      public function setMidBox(param1:int, param2:int, param3:Boolean = false) : void
      {
         setNull(param1,param2,1);
         if(param3)
         {
            _map.setMidBox(param1,param2,3);
         }
         else
         {
            _map.setMidBox(param1,param2,2);
         }
      }
      
      private function intervalCreatCoin() : void
      {
         var _loc1_:Array = null;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:Point = null;
         if(_intervalCreatFrame > _game.frameRate * _intervalCreatTime)
         {
            _intervalCreatFrame = 0;
            _loc1_ = new Array();
            _loc2_ = 0;
            while(_loc2_ < _map.mapWid)
            {
               _loc3_ = 0;
               while(_loc3_ < _map.mapHei)
               {
                  if(_map.ifNull(_loc2_,_loc3_) && _map.getProp(_loc2_,_loc3_) == null)
                  {
                     _loc1_.push(new Point(_loc2_,_loc3_));
                  }
                  _loc3_++;
               }
               _loc2_++;
            }
            if(_loc1_.length > 0)
            {
               _loc4_ = _loc1_[Math.floor(Math.random() * _loc1_.length)];
               newProp(_loc4_.x,_loc4_.y);
               var _loc6_:int = int(_currentCoinNum + 1);
               _currentCoinNum = _loc6_;
            }
         }
         else
         {
            _loc6_ = int(_intervalCreatFrame + 1);
            _intervalCreatFrame = _loc6_;
         }
      }
      
      public function set propType(param1:String) : void
      {
         var _loc2_:String = null;
         _loc2_ = String("actionSprite." + param1);
         _propType = getDefinitionByName(_loc2_) as Class;
      }
      
      internal function set vehicleNum(param1:int) : void
      {
         _vehicleNum = param1;
      }
   }
}

