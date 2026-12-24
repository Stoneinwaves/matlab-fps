function catalog = weaponCatalog(mode)
% Public Valve weapon-data guided parameters; native MATLAB adaptation.
% See 开发记录/手感重构_20261113/武器研究.md for provenance and limitations.
base = struct('Id','','Name','','Category','','Price',0,'Capacity',0, ...
    'Reserve',0,'ReloadTime',0,'Interval',0,'Automatic',false, ...
    'BodyDamage',0,'HeadMultiplier',4,'Spread',0,'AimSpread',0, ...
    'MoveSpread',0,'BurstSpread',0,'PitchRecoil',0,'AimFov',55, ...
    'MeshKey','M16','ModelStatus','Shared reference mesh', ...
    'MaxSpeed',0,'WalkingSpeed',0,'CrouchSpeed',0,'ScopedSpeed',0, ...
    'InaccuracyStand',0,'InaccuracyCrouch',0,'InaccuracyMove',0, ...
    'InaccuracyJump',0,'InaccuracyFire',0,'ScopedStand',0,'ScopedCrouch',0, ...
    'RecoveryStand',0,'RecoveryCrouch',0,'RecoveryStandFinal',0,'RecoveryCrouchFinal',0, ...
    'RecoveryStart',2,'RecoveryEnd',5,'RangeModifier',1,'ArmorRatio',1, ...
    'RecoilPattern',zeros(30,2),'RecoilRecovery',8,'RecoilHold',0.11,'RecoilSeed',0);
catalog = repmat(base,1,4);
catalog(1) = fill(base,'usp','USP-S','Pistol',200,12,48,2.17,0.17,false,35,0.0015,0.01387,0.052,0.0049,0.00368,0.09448,240,0.349532,0.291277,0.349532,0.291277,0.91,1.01,5426);
catalog(2) = fill(base,'ak','AK-47','Rifle',2700,30,90,2.43,0.10,true,36,0.0006,0.17506,0.0078,0.00641,0.00481,0.14076,215,0.368,0.305257,0.506,0.419728,0.98,1.55,223);
catalog(3) = fill(base,'m4','M4A1-S','Rifle',2900,20,80,3.10,0.10,true,38,0.0005,0.09288,0.007,0.0049,0.0041,0.0997,225,0.338941,0.2421,0.466044,0.332888,0.94,1.40,38965);
catalog(4) = fill(base,'awp','AWP','Sniper',4750,5,30,3.70,1.455,false,115,0.0002,0.17648,0.05385,0.0808,0.0606,0.13383,200,0.34539,0.24671,0.34539,0.24671,0.99,1.95,4100);
catalog(1).RecoveryStart=3;catalog(1).RecoveryEnd=10;
catalog(1).RecoilHold=0.05;
catalog(3).HeadMultiplier=3.475;
catalog(4).ScopedStand=0.002;catalog(4).ScopedCrouch=0.0015;
catalog(4).ScopedSpeed=100*0.025;catalog(4).AimFov=16;
catalog(4).AimSpread=catalog(4).Spread+catalog(4).ScopedStand;
catalog(4).RecoilHold=0.08;
% Fixed practice spray curves in degrees [pitch,yaw]. They are authored
% approximations, not a claim to reproduce Valve's undisclosed RNG table.
akPitch=[.65 1.35 2.15 3.05 4.00 4.90 5.70 6.35 6.85 7.25 7.60 7.85 8.05 8.25 8.45 8.60 8.72 8.85 8.98 9.10 9.20 9.30 9.40 9.50 9.58 9.66 9.74 9.82 9.90 10.0];
akYaw=[0 -.05 .10 -.12 .05 .25 .65 1.10 1.55 1.80 1.45 .90 .25 -.45 -1.20 -1.90 -2.35 -2.60 -2.40 -2.0 -1.4 -.75 -.05 .65 1.25 1.75 2.10 2.20 1.90 1.45];
m4Pitch=[.45 .95 1.60 2.25 2.95 3.60 4.15 4.60 4.95 5.22 5.45 5.65 5.85 6.02 6.18 6.32 6.45 6.58 6.70 6.82];
m4Yaw=[0 -.04 .08 -.12 .05 .20 .50 .90 1.20 1.10 .70 .20 -.40 -1.0 -1.45 -1.60 -1.30 -.80 -.10 .55];
% Deliberate tuning for the current input/camera: stronger AK climb and
% lateral changes. The public magnitude guides the distinction from M4;
% these curves remain project approximations, not Valve's spray generator.
catalog(2).RecoilPattern=[1.25*akPitch(:) 1.50*akYaw(:)]*pi/180;
catalog(2).RecoilHold=.16;
catalog(3).RecoilPattern=[m4Pitch(:) m4Yaw(:)]*pi/180;
catalog(1).RecoilPattern=[(.55+(0:11)*.20)' zeros(12,1)]*pi/180;
catalog(4).RecoilPattern=[3.8 0;4.0 -.12;4.15 .12;4.2 -.1;4.3 .1]*pi/180;
if nargin>0 && strcmp(mode,'models')
    keys={'USP','AK','M4','AWP'};
    for k=1:4
        catalog(k).MeshKey=keys{k};catalog(k).ModelStatus='Imported OBJ; reduced mesh with simple materials';
    end
end
end

function d=fill(d,id,name,category,price,capacity,reserve,reload,interval,automatic,damage,spread,move,fire,stand,crouch,jump,speed,recoverStand,recoverCrouch,recoverStandFinal,recoverCrouchFinal,rangeModifier,armor,seed)
d.Id=id;d.Name=name;d.Category=category;d.Price=price;d.Capacity=capacity;
d.Reserve=reserve;d.ReloadTime=reload;d.Interval=interval;d.Automatic=automatic;
d.BodyDamage=damage;d.Spread=spread;d.AimSpread=spread+stand;d.MoveSpread=move;
d.BurstSpread=fire;d.PitchRecoil=.01;d.InaccuracyStand=stand;
d.InaccuracyCrouch=crouch;d.InaccuracyMove=move;d.InaccuracyJump=jump;
d.InaccuracyFire=fire;d.ScopedStand=stand;d.ScopedCrouch=crouch;
d.MaxSpeed=speed*.025;d.ScopedSpeed=d.MaxSpeed;
d.WalkingSpeed=d.MaxSpeed*.52;d.CrouchSpeed=d.MaxSpeed*.34;
d.RecoveryStand=recoverStand;d.RecoveryCrouch=recoverCrouch;
d.RecoveryStandFinal=recoverStandFinal;d.RecoveryCrouchFinal=recoverCrouchFinal;
d.RangeModifier=rangeModifier;d.ArmorRatio=armor;d.RecoilSeed=seed;
end
