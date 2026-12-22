package actionSprite
{
   import actionSprite.ui.UiManager;
   import flash.display.Sprite;
   
   public class Map
   {
      
      private var _mapArr:Array;
      
      private var _mapHei:int;
      
      private var _game:Game;
      
      private var _mapWid:int;
      
      public function Map(param1:Game)
      {
         super();
         _game = param1;
         init();
      }
      
      public function getItem(param1:int, param2:int) : AbstractItem
      {
         return _mapArr[param1][param2].item;
      }
      
      private function init() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:Grid = null;
         _mapWid = 17 + UiManager.mapExtra;
         _mapHei = 15;
         _mapArr = new Array();
         _loc1_ = 0;
         while(_loc1_ < _mapWid)
         {
            _mapArr[_loc1_] = new Array();
            _loc2_ = 0;
            while(_loc2_ < _mapHei)
            {
               _loc3_ = new Grid();
               _mapArr[_loc1_][_loc2_] = _loc3_;
               _loc2_++;
            }
            _loc1_++;
         }
      }
      
      public function getBox(param1:int, param2:int) : Box
      {
         return _mapArr[param1][param2].box;
      }
      
      internal function clearColor(param1:int, param2:int) : void
      {
         _mapArr[param1][param2].clearColor();
      }
      
      public function get mapHei() : int
      {
         return _mapHei;
      }
      
      public function getBomb(param1:int, param2:int) : Bomb
      {
         return _mapArr[param1][param2].bomb;
      }
      
      internal function setNull(param1:int, param2:int, param3:Number) : void
      {
         _mapArr[param1][param2].allNull = param3;
      }
      
      internal function getFixedBoxMc(param1:int, param2:int) : int
      {
         return _mapArr[param1][param2].fixedBoxMc;
      }
      
      internal function addProp(param1:int, param2:int, param3:AbstractProp) : void
      {
         _mapArr[param1][param2].prop = param3;
      }
      
      internal function setTramcar(param1:int, param2:int, param3:Tramcar) : void
      {
         _mapArr[param1][param2].tramcar = param3;
      }
      
      public function getSpringBoard(param1:int, param2:int) : SpringBoard
      {
         return _mapArr[param1][param2].springBoard;
      }
      
      public function getFire(param1:int, param2:int) : Boolean
      {
         return _mapArr[param1][param2].fire;
      }
      
      internal function getFixedBox(param1:int, param2:int) : Number
      {
         return _mapArr[param1][param2].fixedBox;
      }
      
      public function ifCol(param1:int, param2:int) : Boolean
      {
         return _mapArr[param1][param2].ifCol;
      }
      
      public function getRobot(param1:int, param2:int) : Array
      {
         return _mapArr[param1][param2].getRobot();
      }
      
      internal function getResistance(param1:int, param2:int) : Number
      {
         return _mapArr[param1][param2].resistance;
      }
      
      public function setRobot(param1:int, param2:int, param3:AbstractRobot) : void
      {
         _mapArr[param1][param2].setRobot(param3);
      }
      
      internal function setFire(param1:int, param2:int, param3:Boolean) : void
      {
         _mapArr[param1][param2].fire = param3;
      }
      
      internal function setFixedBox(param1:int, param2:int, param3:Number) : void
      {
         _mapArr[param1][param2].fixedBox = param3;
      }
      
      internal function getTramcar(param1:int, param2:int) : Tramcar
      {
         return _mapArr[param1][param2].tramcar;
      }
      
      public function getColor(param1:int, param2:int) : uint
      {
         return _mapArr[param1][param2].floorCol;
      }
      
      internal function deleProp(param1:int, param2:int) : void
      {
         _mapArr[param1][param2].deleProp();
      }
      
      internal function setFixedBoxMc(param1:int, param2:int, param3:int) : void
      {
         _mapArr[param1][param2].fixedBoxMc = param3;
      }
      
      public function getTransmittal(param1:int, param2:int) : Transmittal
      {
         return _mapArr[param1][param2].transmittal;
      }
      
      internal function setResistance(param1:int, param2:int, param3:Number) : void
      {
         _mapArr[param1][param2].resistance = param3;
      }
      
      public function ifNull(param1:int, param2:int) : Boolean
      {
         var _loc3_:Boolean = false;
         if(param1 < 0 || param1 > _mapWid - 1 || param2 < 0 || param2 > _mapHei - 1)
         {
            return false;
         }
         return Boolean(_mapArr[param1][param2].ifNull);
      }
      
      internal function getUnfixedBox(param1:int, param2:int) : Number
      {
         return _mapArr[param1][param2].unfixedBox;
      }
      
      internal function drawFloor(param1:int, param2:int, param3:int, param4:uint, param5:Sprite, param6:Player) : void
      {
         _mapArr[param1][param2].drawFloor(param1 * _game.gridWid + _game.excursionX,param2 * _game.gridWid + _game.excursionY,param3,param4,param5,param6);
      }
      
      internal function setOther(param1:int, param2:int, param3:Number) : void
      {
         _mapArr[param1][param2].other = param3;
      }
      
      internal function deleTramcar(param1:int, param2:int) : void
      {
         _mapArr[param1][param2].deleTramcar();
      }
      
      internal function setUnfixedBox(param1:int, param2:int, param3:Number) : void
      {
         _mapArr[param1][param2].unfixedBox = param3;
      }
      
      internal function addItem(param1:AbstractItem, param2:int, param3:int) : void
      {
         if(param1 as Box)
         {
            _mapArr[param2][param3].box = param1;
         }
         else if(param1 as AbstractProp)
         {
            _mapArr[param2][param3].prop = param1;
         }
         else if(param1 as QuickSand)
         {
            _mapArr[param2][param3].quickSand = param1;
         }
         else if(param1 as SpringBoard)
         {
            _mapArr[param2][param3].springBoard = param1;
         }
         else if(param1 as Transmittal)
         {
            _mapArr[param2][param3].transmittal = param1;
         }
         param1.xPos = param2 * _game.gridWid;
         param1.yPos = param3 * _game.gridWid;
      }
      
      public function get mapWid() : int
      {
         return _mapWid;
      }
      
      public function deleRobot(param1:int, param2:int, param3:AbstractRobot) : void
      {
         _mapArr[param1][param2].deleRobot(param3);
      }
      
      public function getProp(param1:int, param2:int) : AbstractProp
      {
         return _mapArr[param1][param2].prop;
      }
      
      internal function getOther(param1:int, param2:int) : Number
      {
         return _mapArr[param1][param2].other;
      }
      
      public function getQuickSand(param1:int, param2:int) : QuickSand
      {
         return _mapArr[param1][param2].quickSand;
      }
      
      internal function getMidBox(param1:int, param2:int) : int
      {
         return _mapArr[param1][param2].midBox;
      }
      
      public function addBomb(param1:int, param2:int, param3:Bomb) : void
      {
         _mapArr[param1][param2].bomb = param3;
      }
      
      internal function deleteItem(param1:int, param2:int) : void
      {
         _mapArr[param1][param2].deleItem();
      }
      
      internal function getPlayer(param1:int, param2:int) : Player
      {
         return _mapArr[param1][param2].player;
      }
      
      internal function setMidBox(param1:int, param2:int, param3:int) : void
      {
         _mapArr[param1][param2].midBox = param3;
      }
      
      internal function deleBomb(param1:int, param2:int) : void
      {
         _mapArr[param1][param2].bomb = null;
      }
      
      internal function getNull(param1:int, param2:int) : Number
      {
         return _mapArr[param1][param2].allNull;
      }
   }
}

