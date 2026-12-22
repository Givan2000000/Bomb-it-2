package actionSprite
{
   import flash.display.MovieClip;
   import flash.filters.BitmapFilter;
   import flash.filters.BitmapFilterQuality;
   import flash.filters.BitmapFilterType;
   import flash.filters.GlowFilter;
   import flash.filters.GradientGlowFilter;
   import flash.utils.getDefinitionByName;
   import flash.utils.getTimer;
   
   public class InvincibilityProp extends AbstractProp
   {
      
      private var _mcPlay:MovieClip;
      
      private var _filerColor:Array;
      
      private var _colortime:int;
      
      private var _invincibilityTime:int;
      
      private var _filerAlpha:Number;
      
      private var _filerStr:Array;
      
      private var _robot:AbstractRobot;
      
      private var _filter:BitmapFilter;
      
      private var _pauseInvincibility:Boolean;
      
      private var _time:int;
      
      private var _elapsed:Number;
      
      private var _lastTick:int;
      
      private var _keepBurst:Boolean;
      
      private var _totalTime:int;
      
      private var _step:int;
      
      private var _randomChangeArr:Array;
      
      public function InvincibilityProp(param1:Game, param2:int, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function init(param1:int, param2:int) : void
      {
         super.init(param1,param2);
         _time = 0;
         _invincibilityTime = 10;
         _filerAlpha = 0.8;
         _filerColor = new Array(16711680,16744192,16776960,8388352,65280,65407,65535,32767,255,8323327,16711935,16711807,16711680);
         _filerStr = new Array(0,20,40,60,80,100,120,140,160,180,200,220,240);
         _colortime = 0;
         _step = 5;
         _randomChangeArr = new Array(2,-2,4,-4);
      }
      
      internal function get mcPlay() : MovieClip
      {
         return _mcPlay;
      }
      
      override internal function changeStage(param1:AbstractRobot) : void
      {
         var _loc2_:String = null;
         var _loc3_:Class = null;
         if(param1.itemMc.numChildren != 0)
         {
            MovieClip(param1.itemMc.getChildAt(0)).gotoAndPlay(1);
         }
         else
         {
            _keepBurst = param1.mcFilter != null;
            if(param1.mcFilter != null)
            {
               param1.mcFilter.deleCountInvincibility();
            }
            _loc2_ = String("invincibityPlay");
            _loc3_ = getDefinitionByName(_loc2_) as Class;
            _mcPlay = MovieClip(new _loc3_());
            param1.itemMc.addChild(_mcPlay);
            param1.setItemMc();
            param1.inEngineArr.push(countMcPlay);
            _robot = param1;
            _totalTime = _invincibilityTime * _game.frameRate;
            _game.soundManager.creatSound("InvincibilitySound");
         }
      }
      
      private function countInvincibility() : void
      {
         var _loc1_:Array = null;
         var _loc2_:Array = null;
         var _loc3_:int = 0;
         var _loc4_:Array = null;
         var _loc5_:int = getTimer();
         var _loc7_:int = _loc5_ - _lastTick;
         _lastTick = _loc5_;
         if(_loc7_ > 250)
         {
            _loc7_ = 250;
         }
         _elapsed += _loc7_;
         if(_elapsed > _invincibilityTime * 1000)
         {
            _robot.ifBurst = true;
            _robot.mcFilter = null;
            _robot.mc.filters = [];
            _robot.inEngineArr.splice(_robot.inEngineArr.lastIndexOf(countInvincibility),1);
            _time = 0;
         }
         else
         {
            _robot.ifBurst = false;
            _colortime += _step;
            if(_colortime > 15)
            {
               _colortime = 0;
               _filerColor.push(_filerColor.shift());
            }
            _loc1_ = new Array();
            _loc2_ = new Array();
            _loc3_ = 0;
            while(_loc3_ < _filerStr.length)
            {
               _loc1_[_loc3_] = _filerStr[_loc3_] + _colortime;
               _loc2_[_loc3_] = _filerAlpha;
               _loc3_++;
            }
            _loc4_ = new Array();
            _filter = new GlowFilter(uint(_filerColor[int(_elapsed / 90) % _filerColor.length]),1,16,16,3,BitmapFilterQuality.MEDIUM,false,false);
            _loc4_.push(filter);
            _robot.mc.filters = _loc4_;
            var _loc6_:int = int(_time + 1);
            _time = _loc6_;
            if(_map.getRobot(_robot.xGrid,_robot.yGrid).length != 0)
            {
               _loc3_ = 0;
               while(_loc3_ < _map.getRobot(_robot.xGrid,_robot.yGrid).length)
               {
                  if(_map.getRobot(_robot.xGrid,_robot.yGrid)[_loc3_] != _robot && _map.getRobot(_robot.xGrid,_robot.yGrid)[_loc3_].ifBurst == true)
                  {
                     if(_map.getRobot(_robot.xGrid,_robot.yGrid)[_loc3_].ifDead())
                     {
                        _robot.bombRobotScore();
                     }
                  }
                  _loc3_++;
               }
            }
         }
      }
      
      internal function pauseInvincibilityEffect() : void
      {
         _robot.inEngineArr.splice(_robot.inEngineArr.lastIndexOf(countInvincibility),1);
         _pauseInvincibility = true;
      }
      
      internal function get filter() : BitmapFilter
      {
         return _filter;
      }
      
      internal function restartInvincibilityEffect() : void
      {
         if(_pauseInvincibility == true)
         {
            _lastTick = getTimer();
            _robot.inEngineArr.push(countInvincibility);
            _pauseInvincibility = false;
         }
      }
      
      internal function deleCountInvincibility() : void
      {
         var _loc1_:int = _robot.inEngineArr.lastIndexOf(countMcPlay);
         if(_loc1_ >= 0)
         {
            _robot.inEngineArr.splice(_loc1_,1);
         }
         _loc1_ = _robot.inEngineArr.lastIndexOf(countInvincibility);
         if(_loc1_ >= 0)
         {
            _robot.inEngineArr.splice(_loc1_,1);
         }
      }
      
      private function countMcPlay() : void
      {
         if(_keepBurst)
         {
            _robot.ifBurst = false;
         }
         if(_mcPlay.currentFrame == _mcPlay.totalFrames)
         {
            _robot.itemMc.removeChild(_mcPlay);
            _robot.inEngineArr.splice(_robot.inEngineArr.lastIndexOf(countMcPlay),1);
            _robot.ifBurst = false;
            _elapsed = 0;
            _lastTick = getTimer();
            _robot.inEngineArr.push(countInvincibility);
            _robot.mcFilter = this;
         }
      }
      
      internal function set time(param1:int) : void
      {
         _time = param1;
      }
      
      override protected function setNum() : void
      {
         _propNum = 7;
      }
   }
}

