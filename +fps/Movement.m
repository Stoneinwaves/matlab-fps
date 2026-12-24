classdef Movement
    % Source-style horizontal friction and directional acceleration.
    % m/s units; caller subdivides dt (<=.016s recommended).
    methods (Static)
        function velocity=velocity(current,wish,dt,grounded,walking,crouched,definition,scoped)
            if nargin<8,scoped=false;end
            velocity=reshape(current,1,2);wish=reshape(wish,1,2);
            dt=max(0,min(.05,dt));
            maxSpeed=definition.MaxSpeed;
            if scoped,maxSpeed=min(maxSpeed,definition.ScopedSpeed);end
            if walking,maxSpeed=min(maxSpeed,definition.WalkingSpeed);end
            duck=max(0,min(1,double(crouched)));
            maxSpeed=maxSpeed+(min(maxSpeed,definition.CrouchSpeed)-maxSpeed)*duck;
            magnitude=norm(wish);wishSpeed=maxSpeed*min(1,magnitude);
            if magnitude>1e-8,direction=wish/magnitude;else,direction=[0 0];end
            if grounded
                speed=norm(velocity);
                if speed>.001
                    control=max(speed,2.0);drop=control*5.2*dt;
                    velocity=velocity*max(0,speed-drop)/speed;
                else,velocity(:)=0;end
                addSpeed=wishSpeed-dot(velocity,direction);
                accelerationSpeed=max(wishSpeed,definition.MaxSpeed);
                if addSpeed>0,velocity=velocity+direction*min(addSpeed,5.5*dt*accelerationSpeed);end
            elseif magnitude>1e-8
                airCap=min(.75,wishSpeed);
                addSpeed=airCap-dot(velocity,direction);
                if addSpeed>0,velocity=velocity+direction*min(addSpeed,12*dt*wishSpeed);end
            end
            if norm(velocity)<1e-5,velocity(:)=0;end
        end
    end
end
