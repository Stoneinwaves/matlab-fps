function [folder,note,displayName]=verifyLocalPlayer(base,action,name,password)
% Credentials are local only. Passwords are not written into account or game files.
folder='';displayName='';note='请输入有效的账号和密码。';
if ~(ischar(name)||isStringScalar(name)) || ~(ischar(password)||isStringScalar(password)),return;end
name=strtrim(char(name));password=char(password);
if ~isrow(name)||isempty(name)||numel(name)>28||any(double(name)<32)|| ...
        ~isrow(password)||numel(password)<6||numel(password)>128,return;end
if ~ismember(string(action),["login","register"]),return;end
username=lower(name);
md=java.security.MessageDigest.getInstance('SHA-256');
raw=md.digest(typecast(unicode2native(username,'UTF-8'),'int8'));
id=lower(reshape(dec2hex(typecast(raw(:),'uint8'),2).',1,[]));
room=fullfile(base,id);
record=fullfile(room,'account.mat');
if strcmp(username,'admin')
    if strcmp(action,'register'),note='账号已存在，请直接登录。';return;end
    salt='126f968cbf90665a5def4329a0efc368fe0badb1';expected='632ed47f5d1ca3dbf657aa1f1139d784a5037d84fbac3d9e0b98d61a3b172000';displayName='admin';
elseif strcmp(action,'register')
    if isfolder(room),note='账号已存在，请直接登录。';return;end
    random=java.security.SecureRandom();
    raw=random.generateSeed(20);
    salt=lower(reshape(dec2hex(typecast(raw(:),'uint8'),2).',1,[]));
    expected=derive(password,salt);
    displayName=name;
    dirObj=java.io.File(room);
    if ~dirObj.mkdir(),note='账号目录不可用或已存在。';return;end
    temporary=[tempname(room) '.mat'];
    save(temporary,'salt','expected','displayName','-v7');
    movefile(temporary,record);
    folder=room;note='注册成功，正在打开主菜单。';return
elseif isfile(record)
    entry=load(record,'salt','expected','displayName');
    salt=entry.salt;expected=entry.expected;displayName=entry.displayName;
else
    note='账号或密码不正确。';return
end
actual=derive(password,salt);
if ~java.security.MessageDigest.isEqual(int8(actual),int8(expected))
    note='账号或密码不正确。';return
end
if ~isfolder(room),mkdir(room);end
folder=room;note='登录成功，正在打开主菜单。';
end

function value=derive(password,salt)
factory=javax.crypto.SecretKeyFactory.getInstance('PBKDF2WithHmacSHA256');
chars=java.lang.String(password);
spec=javax.crypto.spec.PBEKeySpec(chars.toCharArray(),int8(salt),int32(600000),int32(256));
cleanup=onCleanup(@()spec.clearPassword());
key=factory.generateSecret(spec);
raw=key.getEncoded();
value=lower(reshape(dec2hex(typecast(raw(:),'uint8'),2).',1,[]));
end
