package actionSprite
{
   import flash.events.Event;
   
   public class TelecontrolBomb extends Bomb
   {
      
      private var _telecontrol:AbstractWeapon;
      
      public function TelecontrolBomb(param1:Game, param2:BombAdder, param3:AbstractWeapon)
      {
         _telecontrol = param3;
         super(param1,param2);
      }
      
      override protected function blastHandle(param1:Event) : void
      {
         _game.soundManager.creatSound("bomb");
         blast();
         _robot.deleteBomb(this);
         _game.control.minBomb(bombEngine);
         _telecontrol.dispatchEvent(new Event("haveBlast"));
      }
      
      override internal function resetEngine() : void
      {
         _engineArr = new Array(takeCount,bombTrans,bombPos);
      }
      
      override protected function takeCount() : void
      {
         if(_time > _blastTime)
         {
            _game.soundManager.creatSound("bomb");
            blast();
            _game.control.minBomb(bombEngine);
            _robot.deleteBomb(this);
            _telecontrol.dispatchEvent(new Event("haveBlast"));
         }
         else
         {
            var _loc2_:int = int(_time + 1);
            _time = _loc2_;
         }
      }
      
      override protected function setBombMc() : void
      {
         _bombMc = "bomb1";
      }
      
      override protected function blastMode() : void
      {
         _time = 0;
         _blastTime = int.MAX_VALUE;
         _engineArr = new Array(takeCount,bombTrans,bombPos);
      }
      
      override protected function addBombSound() : void
      {
         _game.soundManager.creatSound("addTeleBomb");
      }
   }
}

