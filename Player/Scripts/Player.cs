using Godot;
using System;

public partial class Player : CharacterBody2D
{
	public const float Speed = 150.0f;

	public void GetInput()
	{
		Vector2 inputDirection = Input.GetVector("left", "right", "up", "down");
		Velocity = inputDirection * Speed; 
	}

	public override void _PhysicsProcess(double delta)
	{
		GetInput();
		MoveAndSlide();
	} 
}
