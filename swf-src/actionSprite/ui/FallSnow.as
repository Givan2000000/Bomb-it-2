package actionSprite.ui
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.TimerEvent;
   import flash.geom.ColorTransform;
   import flash.utils.Timer;
   import flash.utils.getDefinitionByName;
   
   public class FallSnow extends Sprite
   {
      
      private var _container:Sprite;
      
      private var _directArr:Array;
      
      private var _colorArr:Array;
      
      private var _snowMcArr:Array;
      
      private var _myTimer:Timer;
      
      private var _mainContainer:Sprite;
      
      public function FallSnow(param1:Sprite)
      {
         super();
         _mainContainer = param1;
         init();
      }
      
      private function init() : void
      {
         _container = new Sprite();
         _snowMcArr = new Array();
         _directArr = new Array(1,-1);
         _colorArr = new Array(10089983,16777113,16711782,6736998,26367,11796326);
         _mainContainer.addChild(_container);
         _myTimer = new Timer(250);
         _myTimer.addEventListener("timer",timerHandle);
         _myTimer.start();
         this.addEventListener(Event.ENTER_FRAME,enterFrameHandle);
      }
      
      internal function deleSnow() : void
      {
         this.removeEventListener(Event.ENTER_FRAME,enterFrameHandle);
         _mainContainer.removeChild(_container);
         _myTimer.stop();
         _myTimer = null;
      }
      
      private function creatSnow() : void
      {
         var _loc1_:Class = null;
         var _loc2_:MovieClip = null;
         var _loc3_:ColorTransform = null;
         var _loc4_:Number = NaN;
         _loc1_ = getDefinitionByName("fallSnow") as Class;
         _loc2_ = MovieClip(new _loc1_());
         _loc3_ = new ColorTransform();
         _loc3_.color = _colorArr[Math.floor(Math.random() * _colorArr.length)];
         _loc2_.transform.colorTransform = _loc3_;
         _loc2_.x = Math.random() * (600 + UiManager.wideDx);
         _loc2_.y = Math.random() * 20;
         _loc2_.rotation = Math.random() * 180;
         _loc4_ = Math.random();
         _loc2_.scaleX = _loc4_;
         _loc2_.scaleY = _loc4_;
         _container.addChild(_loc2_);
         _snowMcArr.push(_loc2_);
      }
      
      private function timerHandle(param1:TimerEvent) : void
      {
         creatSnow();
      }
      
      internal function reAddDisPlay() : void
      {
         _mainContainer.addChild(_container);
      }
      
      private function enterFrameHandle(param1:Event) : void
      {
         var _loc2_:MovieClip = null;
         for each(_loc2_ in _snowMcArr)
         {
            ++_loc2_.y;
            _loc2_.x += Math.random() * 2 * _directArr[Math.floor(Math.random() * _directArr.length)];
            if(_loc2_.y > 450 || _loc2_.x > 600 + UiManager.wideDx || _loc2_.y < 0)
            {
               _container.removeChild(_loc2_);
               _snowMcArr.splice(_snowMcArr.indexOf(_loc2_),1);
            }
         }
      }
   }
}

