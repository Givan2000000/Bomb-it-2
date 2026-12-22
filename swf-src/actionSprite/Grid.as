package actionSprite
{
   import flash.display.Sprite;
   
   public class Grid extends Sprite
   {
      
      private var _player:Player;
      
      private var _box:Box;
      
      private var _springBoard:SpringBoard;
      
      private var _fire:Boolean;
      
      private var _other:Number;
      
      private var _fixedBox:Number;
      
      private var _tramcar:Tramcar;
      
      private var _transmittal:Transmittal;
      
      private var _prop:AbstractProp;
      
      private var _fixedBoxMc:int;
      
      private var _null:Number;
      
      private var _robot:Array;
      
      private var _midBox:int;
      
      private var _floorCol:uint;
      
      private var _bomb:Bomb;
      
      private var _quickSand:QuickSand;
      
      private var _unfixedBox:Number;
      
      private var _resistance:Number;
      
      public function Grid()
      {
         super();
         init();
      }
      
      private function init() : void
      {
         _robot = new Array();
         _null = 0;
         _other = 0;
         unfixedBox = 0;
         _fixedBox = 0;
         _resistance = 0.6;
         _midBox = -1;
      }
      
      public function get other() : Number
      {
         return _other;
      }
      
      public function get ifCol() : Boolean
      {
         if(_springBoard == null && _quickSand == null && this.ifNull && this.prop == null)
         {
            return true;
         }
         return false;
      }
      
      public function get quickSand() : QuickSand
      {
         return _quickSand;
      }
      
      public function clearColor() : void
      {
         graphics.clear();
         _player.colorNum = 0;
         _floorCol = 0;
         _player = null;
      }
      
      public function get transmittal() : Transmittal
      {
         return _transmittal;
      }
      
      public function get fire() : Boolean
      {
         return _fire;
      }
      
      public function set other(param1:Number) : void
      {
         _other = param1;
      }
      
      public function set bomb(param1:Bomb) : void
      {
         _bomb = param1;
      }
      
      public function get resistance() : Number
      {
         return _resistance;
      }
      
      public function deleTramcar() : void
      {
         _tramcar = null;
      }
      
      public function get unfixedBox() : Number
      {
         return _unfixedBox;
      }
      
      public function set quickSand(param1:QuickSand) : void
      {
         _quickSand = param1;
      }
      
      public function deleProp() : void
      {
         _prop = null;
      }
      
      public function get prop() : AbstractProp
      {
         return _prop;
      }
      
      public function set fixedBoxMc(param1:int) : void
      {
         _fixedBoxMc = param1;
      }
      
      public function get tramcar() : Tramcar
      {
         return _tramcar;
      }
      
      public function set fixedBox(param1:Number) : void
      {
         _fixedBox = param1;
      }
      
      public function get ifNull() : Boolean
      {
         if(_box == null && _bomb == null && _tramcar == null)
         {
            return true;
         }
         return false;
      }
      
      public function get item() : AbstractItem
      {
         if(_box != null)
         {
            return _box;
         }
         if(_bomb != null)
         {
            return _bomb;
         }
         if(_tramcar != null)
         {
            return _tramcar;
         }
         return null;
      }
      
      public function set fire(param1:Boolean) : void
      {
         _fire = param1;
      }
      
      public function drawFloor(param1:int, param2:int, param3:int, param4:uint, param5:Sprite, param6:Player) : void
      {
         if(param4 != _floorCol && _springBoard == null && _quickSand == null)
         {
            graphics.clear();
            graphics.beginFill(param4,1);
            graphics.drawRect(param1,param2,param3,param3);
            graphics.endFill();
            param5.addChild(this);
            _floorCol = param4;
            if(_player == null)
            {
               _player = param6;
               _player.colorNum += 1;
            }
            else
            {
               --_player.colorNum;
               _player = param6;
               _player.colorNum += 1;
            }
         }
      }
      
      public function set resistance(param1:Number) : void
      {
         _resistance = param1;
      }
      
      public function set allNull(param1:Number) : void
      {
         _null = param1;
      }
      
      public function set box(param1:Box) : void
      {
         _box = param1;
      }
      
      public function set unfixedBox(param1:Number) : void
      {
         _unfixedBox = param1;
      }
      
      public function get bomb() : Bomb
      {
         return _bomb;
      }
      
      public function setRobot(param1:AbstractRobot) : void
      {
         _robot.push(param1);
      }
      
      public function get fixedBoxMc() : int
      {
         return _fixedBoxMc;
      }
      
      public function get fixedBox() : Number
      {
         return _fixedBox;
      }
      
      public function set springBoard(param1:SpringBoard) : void
      {
         _springBoard = param1;
      }
      
      public function getRobot() : Array
      {
         return _robot;
      }
      
      public function get allNull() : Number
      {
         return _null;
      }
      
      public function set prop(param1:AbstractProp) : void
      {
         _prop = param1;
      }
      
      public function deleRobot(param1:AbstractRobot) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < _robot.length)
         {
            if(param1 == _robot[_loc2_])
            {
               _robot.splice(_loc2_,1);
               return;
            }
            _loc2_++;
         }
      }
      
      public function get box() : Box
      {
         return _box;
      }
      
      public function set tramcar(param1:Tramcar) : void
      {
         _tramcar = param1;
      }
      
      public function set midBox(param1:int) : void
      {
         _midBox = param1;
      }
      
      public function get springBoard() : SpringBoard
      {
         return _springBoard;
      }
      
      public function get floorCol() : uint
      {
         return _floorCol;
      }
      
      public function get player() : Player
      {
         return _player;
      }
      
      public function set transmittal(param1:Transmittal) : void
      {
         _transmittal = param1;
      }
      
      public function deleItem() : void
      {
         _box = null;
         _bomb = null;
      }
      
      public function get midBox() : int
      {
         return _midBox;
      }
   }
}

