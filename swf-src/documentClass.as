package
{
   import actionSprite.Loader;
   import actionSprite.ui.UiManager;
   import actionSprite.ui.language;
   import flash.display.MovieClip;
   import flash.utils.getDefinitionByName;
   
   [SWF(width="600",height="450",backgroundColor="#cccccc",frameRate="120")]
   public class documentClass extends MovieClip
   {
      
      public function documentClass()
      {
         super();
         init();
      }
      
      private function init() : void
      {
         var _loc1_:String = null;
         var _loc2_:Class = null;
         var _loc3_:MovieClip = null;
         stage.frameRate = 1000;
         language.Language = 1;
         _loc1_ = String("bgMasker");
         _loc2_ = getDefinitionByName(_loc1_) as Class;
         _loc3_ = MovieClip(new _loc2_());
         stage.showDefaultContextMenu = false;
         stage.scaleMode = "noScale";
         stage.stageFocusRect = false;
         stage.tabChildren = false;
         stop();
         new Loader(this);
      }
      
      public function initItem() : void
      {
         this.gotoAndStop(2);
         this.gotoAndStop(1);
         new UiManager(stage);
      }
   }
}

