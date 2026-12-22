package actionSprite.mapData
{
   import actionSprite.AbstractMapSet;
   import actionSprite.Game;
   import actionSprite.MapMaster;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.geom.Matrix;
   import actionSprite.ui.UiManager;
   import flash.display.MovieClip;
   import flash.utils.getDefinitionByName;
   
   public class Center extends AbstractMapSet
   {
      
      private var _mapData:CenterMapData;
      
      public function Center(param1:MapMaster, param2:Game)
      {
         _mapData = new CenterMapData(param1,param2);
         super(param1,param2);
         init();
      }
      
      private function init() : void
      {
         var _loc1_:Class = null;
         var _loc2_:MovieClip = null;
         var _loc3_:BitmapData = null;
         var _loc4_:Bitmap = null;
         _mapMaster.beginNum = 51;
         _loc1_ = getDefinitionByName("BackGround_Center") as Class;
         _loc2_ = new _loc1_();
         _loc4_ = UiManager.wideBitmap(_loc2_,640,480,240,270);
         _container.addChild(_loc4_);
         _container.x = _game.excursionX;
         _container.y = _game.excursionY;
         _mapData.data();
         _mapMaster.creatBoxs();
         trace("mapok............");
      }
   }
}

