classdef PoseSurface < handle
    properties (SetAccess=private)
        Handle
        Native=false
        Indices
        Texture=[]
    end
    methods
        function obj=PoseSurface(parent,mesh,vertices,texture)
            obj.Indices=reshape(double(mesh.Faces'),1,[]);
            try
                if nargin<4 || isempty(texture),texture=fps.PoseSurface.texture(mesh.Image);end
                obj.Texture=texture;
                h=matlab.graphics.primitive.world.TriangleStrip('Parent',parent,'Visible','off', ...
                    'HitTest','off','PickableParts','none');
                h.VertexData=single(vertices(obj.Indices,:)');h.StripData=uint32(1:3:numel(obj.Indices)+1);
                h.ColorType='texturemapped';h.ColorBinding='interpolated';h.Texture=texture;h.ColorData=mesh.UV;
                obj.Handle=h;obj.Native=true;
            catch
                if exist('h','var') && isgraphics(h),delete(h);end
                obj.Handle=patch('Parent',parent,'Vertices',vertices,'Faces',mesh.Faces, ...
                    'FaceVertexCData',double(mesh.Colors)/255,'FaceColor','flat','EdgeColor','none', ...
                    'Visible','off','HitTest','off','PickableParts','none');
            end
        end
        function vertices(obj,v)
            if obj.Native,obj.Handle.VertexData=single(v(obj.Indices,:)');else,obj.Handle.Vertices=v;end
        end
    end
    methods (Static)
        function t=texture(rgb)
            rgba=cat(3,rgb,255*ones(size(rgb,1),size(rgb,2),'uint8'));
            t=matlab.graphics.primitive.world.Texture('CData',permute(rgba,[3 2 1]));t.SamplingFilter='linear';
        end
    end
end
