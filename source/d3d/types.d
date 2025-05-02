/**
    Direct3D Common Types
*/
module d3d.types;
import nulib.system.win32.windef;

alias D3DCOLOR = DWORD; /// Packed RGB(A) color

alias D3DMATERIALHANDLE = DWORD;
alias LPD3DMATERIALHANDLE = D3DMATERIALHANDLE*;

alias D3DTEXTUREHANDLE = DWORD;
alias LPD3DTEXTUREHANDLE = D3DTEXTUREHANDLE*;

alias D3DMATRIXHANDLE = DWORD;
alias LPD3DMATRIXHANDLE = D3DMATRIXHANDLE*;

/**
    A color value
*/
struct D3DCOLORVALUE {
    float r;
    float g;
    float b;
    float a;
}
alias LPD3DCOLORVALUE = D3DCOLORVALUE*; /// ditto

/**
    A rectangle
*/
struct D3DRECT {
    int x1;
    int y1;
    int x2;
    int y2;
}
alias LPD3DRECT = D3DRECT*; /// ditto

/**
    A vector
*/
struct D3DVECTOR {
    float x;
    float y;
    float z;
}
alias LPD3DVECTOR = D3DVECTOR*; /// ditto

/**
    Homogeneous vertices
*/
struct D3DHVERTEX {

    /**
        Homogeneous clipping flags
    */
    DWORD dwFlags;
    float x;
    float y;
    float z;
}
alias LPD3DHVERTEX = D3DHVERTEX*; /// ditto

/**
    A matrix
*/
struct D3DMATRIX {
    union {
        struct {
            float        _11, _12, _13, _14;
            float        _21, _22, _23, _24;
            float        _31, _32, _33, _34;
            float        _41, _42, _43, _44;
        }
        float[4][4] m;
    }
}

struct D3DVIEWPORT {
    DWORD dwSize;
    DWORD dwX;
    DWORD dwY;        /* Top left */
    DWORD dwWidth;
    DWORD dwHeight;   /* Dimensions */
    float dvScaleX;   /* Scale homogeneous to screen */
    float dvScaleY;   /* Scale homogeneous to screen */
    float dvMaxX;     /* Min/max homogeneous x coord */
    float dvMaxY;     /* Min/max homogeneous y coord */
    float dvMinZ;
    float dvMaxZ;     /* Min/max homogeneous z coord */
}

struct D3DVIEWPORT2 {
    DWORD dwSize;
    DWORD dwX;
    DWORD dwY;        /* Viewport Top left */
    DWORD dwWidth;
    DWORD dwHeight;   /* Viewport Dimensions */
    float dvClipX;        /* Top left of clip volume */
    float dvClipY;
    float dvClipWidth;    /* Clip Volume Dimensions */
    float dvClipHeight;
    float dvMinZ;         /* Min/max of clip Volume */
    float dvMaxZ;
}

struct D3DVIEWPORT7 {
    DWORD dwX;
    DWORD dwY;            /* Viewport Top left */
    DWORD dwWidth;
    DWORD dwHeight;       /* Viewport Dimensions */
    float dvMinZ;         /* Min/max of clip Volume */
    float dvMaxZ;
}

enum DWORD D3DMAXUSERCLIPPLANES = 32;
enum DWORD D3DCLIPPLANE0 = (1 << 0);
enum DWORD D3DCLIPPLANE1 = (1 << 1);
enum DWORD D3DCLIPPLANE2 = (1 << 2);
enum DWORD D3DCLIPPLANE3 = (1 << 3);
enum DWORD D3DCLIPPLANE4 = (1 << 4);
enum DWORD D3DCLIPPLANE5 = (1 << 5);

alias D3DCLIP = DWORD;
enum : D3DCLIP {
    D3DCLIP_LEFT = 0x00000001L,
    D3DCLIP_RIGHT = 0x00000002L,
    D3DCLIP_TOP = 0x00000004L,
    D3DCLIP_BOTTOM = 0x00000008L,
    D3DCLIP_FRONT = 0x00000010L,
    D3DCLIP_BACK = 0x00000020L,
    D3DCLIP_GEN0 = 0x00000040L,
    D3DCLIP_GEN1 = 0x00000080L,
    D3DCLIP_GEN2 = 0x00000100L,
    D3DCLIP_GEN3 = 0x00000200L,
    D3DCLIP_GEN4 = 0x00000400L,
    D3DCLIP_GEN5 = 0x00000800L,
}

alias D3DSTATUS = DWORD;
enum : D3DSTATUS {
    D3DSTATUS_CLIPUNIONLEFT = D3DCLIP_LEFT,
    D3DSTATUS_CLIPUNIONRIGHT = D3DCLIP_RIGHT,
    D3DSTATUS_CLIPUNIONTOP = D3DCLIP_TOP,
    D3DSTATUS_CLIPUNIONBOTTOM = D3DCLIP_BOTTOM,
    D3DSTATUS_CLIPUNIONFRONT = D3DCLIP_FRONT,
    D3DSTATUS_CLIPUNIONBACK = D3DCLIP_BACK,
    D3DSTATUS_CLIPUNIONGEN0 = D3DCLIP_GEN0,
    D3DSTATUS_CLIPUNIONGEN1 = D3DCLIP_GEN1,
    D3DSTATUS_CLIPUNIONGEN2 = D3DCLIP_GEN2,
    D3DSTATUS_CLIPUNIONGEN3 = D3DCLIP_GEN3,
    D3DSTATUS_CLIPUNIONGEN4 = D3DCLIP_GEN4,
    D3DSTATUS_CLIPUNIONGEN5 = D3DCLIP_GEN5,
    D3DSTATUS_CLIPINTERSECTIONLEFT = 0x00001000L,
    D3DSTATUS_CLIPINTERSECTIONRIGHT = 0x00002000L,
    D3DSTATUS_CLIPINTERSECTIONTOP = 0x00004000L,
    D3DSTATUS_CLIPINTERSECTIONBOTTOM = 0x00008000L,
    D3DSTATUS_CLIPINTERSECTIONFRONT = 0x00010000L,
    D3DSTATUS_CLIPINTERSECTIONBACK = 0x00020000L,
    D3DSTATUS_CLIPINTERSECTIONGEN0 = 0x00040000L,
    D3DSTATUS_CLIPINTERSECTIONGEN1 = 0x00080000L,
    D3DSTATUS_CLIPINTERSECTIONGEN2 = 0x00100000L,
    D3DSTATUS_CLIPINTERSECTIONGEN3 = 0x00200000L,
    D3DSTATUS_CLIPINTERSECTIONGEN4 = 0x00400000L,
    D3DSTATUS_CLIPINTERSECTIONGEN5 = 0x00800000L,
    D3DSTATUS_ZNOTVISIBLE = 0x01000000L,
    D3DSTATUS_CLIPUNIONALL = (
        D3DSTATUS_CLIPUNIONLEFT |
        D3DSTATUS_CLIPUNIONRIGHT    |
        D3DSTATUS_CLIPUNIONTOP  |
        D3DSTATUS_CLIPUNIONBOTTOM   |
        D3DSTATUS_CLIPUNIONFRONT    |
        D3DSTATUS_CLIPUNIONBACK |
        D3DSTATUS_CLIPUNIONGEN0 |
        D3DSTATUS_CLIPUNIONGEN1 |
        D3DSTATUS_CLIPUNIONGEN2 |
        D3DSTATUS_CLIPUNIONGEN3 |
        D3DSTATUS_CLIPUNIONGEN4 |
        D3DSTATUS_CLIPUNIONGEN5
    ),
    D3DSTATUS_CLIPINTERSECTIONALL = (
        D3DSTATUS_CLIPINTERSECTIONLEFT |
        D3DSTATUS_CLIPINTERSECTIONRIGHT |
        D3DSTATUS_CLIPINTERSECTIONTOP |
        D3DSTATUS_CLIPINTERSECTIONBOTTOM |
        D3DSTATUS_CLIPINTERSECTIONFRONT |
        D3DSTATUS_CLIPINTERSECTIONBACK |
        D3DSTATUS_CLIPINTERSECTIONGEN0 |
        D3DSTATUS_CLIPINTERSECTIONGEN1 |
        D3DSTATUS_CLIPINTERSECTIONGEN2 |
        D3DSTATUS_CLIPINTERSECTIONGEN3 |
        D3DSTATUS_CLIPINTERSECTIONGEN4 |
        D3DSTATUS_CLIPINTERSECTIONGEN5
    )
    D3DSTATUS_DEFAULT = (
        D3DSTATUS_CLIPINTERSECTIONALL |
        D3DSTATUS_ZNOTVISIBLE
    )
}

alias LPD3DTRANSFORMDATA = D3DTRANSFORMDATA*;
struct D3DTRANSFORMDATA {
    DWORD dwSize;
    LPVOID lpIn;           /* Input vertices */
    DWORD dwInSize;       /* Stride of input vertices */
    LPVOID lpOut;          /* Output vertices */
    DWORD dwOutSize;      /* Stride of output vertices */
    LPD3DHVERTEX lpHOut;         /* Output homogeneous vertices */
    DWORD dwClip;         /* Clipping hint */
    DWORD dwClipIntersection;
    DWORD dwClipUnion;    /* Union of all clip flags */
    D3DRECT drExtent;       /* Extent of transformed vertices */
}

alias LPD3DLIGHTINGELEMENT = D3DLIGHTINGELEMENT*;
struct D3DLIGHTINGELEMENT {
    D3DVECTOR dvPosition;           /* Lightable point in model space */
    D3DVECTOR dvNormal;             /* Normalised unit vector */
}

alias LPD3DMATERIAL = D3DMATERIAL*;
struct D3DMATERIAL {
    DWORD dwSize;
    D3DCOLORVALUE dcvDiffuse;
    D3DCOLORVALUE dcvAmbient;
    D3DCOLORVALUE dcvSpecular;
    D3DCOLORVALUE dcvEmissive;
    float dvPower;
    D3DTEXTUREHANDLE hTexture;
    DWORD dwRampSize;
}

alias LPD3DMATERIAL7 = D3DMATERIAL7*;
struct D3DMATERIAL7 {
    DWORD dwSize;
    D3DCOLORVALUE dcvDiffuse;
    D3DCOLORVALUE dcvAmbient;
    D3DCOLORVALUE dcvSpecular;
    D3DCOLORVALUE dcvEmissive;
}

alias D3DLIGHTTYPE = DWORD;
enum D3DLIGHTTYPE : uint {
    D3DLIGHT_POINT          = 1,
    D3DLIGHT_SPOT           = 2,
    D3DLIGHT_DIRECTIONAL    = 3,
    D3DLIGHT_PARALLELPOINT  = 4,
    D3DLIGHT_GLSPOT         = 5,
}

alias LPD3DLIGHT = D3DLIGHT*;
struct D3DLIGHT {
    DWORD           dwSize;
    D3DLIGHTTYPE    dltType;            /* Type of light source */
    D3DCOLORVALUE   dcvColor;           /* Color of light */
    D3DVECTOR       dvPosition;         /* Position in world space */
    D3DVECTOR       dvDirection;        /* Direction in world space */
    float           dvRange;            /* Cutoff range */
    float           dvFalloff;          /* Falloff */
    float           dvAttenuation0;     /* Constant attenuation */
    float           dvAttenuation1;     /* Linear attenuation */
    float           dvAttenuation2;     /* Quadratic attenuation */
    float           dvTheta;            /* Inner angle of spotlight cone */
    float           dvPhi;              /* Outer angle of spotlight cone */
}

alias LPD3DLIGHT7 = D3DLIGHT7*;
struct D3DLIGHT7 {
    D3DLIGHTTYPE    dltType;            /* Type of light source */
    D3DCOLORVALUE   dcvDiffuse;         /* Diffuse color of light */
    D3DCOLORVALUE   dcvSpecular;        /* Specular color of light */
    D3DCOLORVALUE   dcvAmbient;         /* Ambient color of light */
    D3DVECTOR       dvPosition;         /* Position in world space */
    D3DVECTOR       dvDirection;        /* Direction in world space */
    float           dvRange;            /* Cutoff range */
    float           dvFalloff;          /* Falloff */
    float           dvAttenuation0;     /* Constant attenuation */
    float           dvAttenuation1;     /* Linear attenuation */
    float           dvAttenuation2;     /* Quadratic attenuation */
    float           dvTheta;            /* Inner angle of spotlight cone */
    float           dvPhi;              /* Outer angle of spotlight cone */
}
