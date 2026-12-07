using Godot;
using System;

public partial class Animations : AnimatedSprite2D
{
    private string _lastDirection = "D";

    public override void _Process(double delta)
    {
        if (Input.IsActionPressed("right"))
        {
            _lastDirection = "R";
            FlipH = false;
            Play("run_R");
        }
    
        else if (Input.IsActionPressed("left"))
        {
            _lastDirection = "R";
            FlipH = true;
            Play("run_R");
        }
		
        else if (Input.IsActionPressed("up"))
        {
            _lastDirection = "U";
            FlipH = false;
            Play("run_U");
        }
        
        else if (Input.IsActionPressed("down"))
        {
            _lastDirection = "D";
            FlipH = false;
            Play("run_D");
        }
        else
        {
            Play("idle_" + _lastDirection); 
        }
    }
}