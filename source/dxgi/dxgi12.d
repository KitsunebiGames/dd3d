/**
    DirectX Graphics Infrastructure 1.2
*/
module dxgi.dxgi12;
import nulib.system.win32.windef;
import nulib.system.win32.wtypes;
import nulib.system.win32.commctrl;
import nulib.system.com;
import core.sys.windows.unknwn;
import dxgi;

version(DXGI_1_2):
extern(Windows) @nogc extern:




//
//          The DXGI Resource
//

@Guid!("30961379-4609-4a41-998e-54fe567ee0c1")
interface IDXGIResource1 : IDXGIResource {
    HRESULT CreateSubresourceSurface(
        UINT index,
        ref IDXGISurface2 ppSurface
    );
    HRESULT CreateSharedHandle(
        const(SECURITY_ATTRIBUTES)* pAttributes,
        DWORD dwAccess,
        LPCWSTR lpName,
        ref HANDLE pHandle
    );
}


//
//          The DXGI Surface
//

const DWORD DXGI_SHARED_RESOURCE_READ = 0x80000000L;
const DWORD DXGI_SHARED_RESOURCE_WRITE = 1;

enum DXGI_ALPHA_MODE {
    DXGI_ALPHA_MODE_UNSPECIFIED = 0,
    DXGI_ALPHA_MODE_PREMULTIPLIED = 1,
    DXGI_ALPHA_MODE_STRAIGHT = 2,
    DXGI_ALPHA_MODE_IGNORE = 3,
    DXGI_ALPHA_MODE_FORCE_DWORD = 0xffffffff
}

@Guid!("aba496dd-b617-4cb8-a866-bc44d7eb1fa2")
interface IDXGISurface2 : IDXGISurface1 {
    HRESULT GetResource(
        REFIID riid,
        ref void* ppParentResource,
        out UINT pSubresourceIndex
    );
}




//
//          The DXGI Adapter
//

struct DXGI_DISPLAY_COLOR_SPACE {
    FLOAT[8][2] PrimaryCoordinates;
    FLOAT[16][2] WhitePoints;
}

enum DXGI_GRAPHICS_PREEMPTION_GRANULARITY {
    DXGI_GRAPHICS_PREEMPTION_DMA_BUFFER_BOUNDARY    = 0,
    DXGI_GRAPHICS_PREEMPTION_PRIMITIVE_BOUNDARY     = 1,
    DXGI_GRAPHICS_PREEMPTION_TRIANGLE_BOUNDARY      = 2,
    DXGI_GRAPHICS_PREEMPTION_PIXEL_BOUNDARY         = 3,
    DXGI_GRAPHICS_PREEMPTION_INSTRUCTION_BOUNDARY   = 4,
}

enum DXGI_COMPUTE_PREEMPTION_GRANULARITY {
    DXGI_COMPUTE_PREEMPTION_DMA_BUFFER_BOUNDARY      = 0,
    DXGI_COMPUTE_PREEMPTION_DISPATCH_BOUNDARY        = 1,
    DXGI_COMPUTE_PREEMPTION_THREAD_GROUP_BOUNDARY    = 2,
    DXGI_COMPUTE_PREEMPTION_THREAD_BOUNDARY          = 3,
    DXGI_COMPUTE_PREEMPTION_INSTRUCTION_BOUNDARY     = 4,
}

struct DXGI_ADAPTER_DESC2 {
    WCHAR[128] Description;

    UINT VendorId;
    UINT DeviceId;
    UINT SubSysId;
    UINT Revision;

    SIZE_T DedicatedVideoMemory;
    SIZE_T DedicatedSystemMemory;
    SIZE_T SharedSystemMemory;

    LUID AdapterLuid;

    UINT Flags;

    DXGI_GRAPHICS_PREEMPTION_GRANULARITY GraphicsPreemptionGranularity;
    DXGI_COMPUTE_PREEMPTION_GRANULARITY ComputePreemptionGranularity;
}

@Guid!("0AA1AE0A-FA0E-4B84-8644-E05FF8E5ACB5")
interface IDXGIAdapter2 : IDXGIAdapter1 {
    HRESULT GetDesc2(out DXGI_ADAPTER_DESC2 pDesc);
}




//
//          The DXGI Output
//

@Guid!("00cddea8-939b-4b83-a340-a685226666cc")
interface IDXGIOutput1 : IDXGIOutput {
    HRESULT GetDisplayModeList1(
        DXGI_FORMAT EnumFormat, 
        UINT Flags, 
        UINT* pNumModes,
        DXGI_MODE_DESC1* pDesc
    );
    HRESULT FindClosestMatchingMode1(
        const(DXGI_MODE_DESC1)* pModeToMatch,
        out DXGI_MODE_DESC1 pClosestMatch,
        IUnknown pConcernedDevice
    );
    HRESULT GetDisplaySurfaceData1(IDXGIResource pDestination);
    HRESULT DuplicateOutput(IUnknown pDevice, ref IDXGIOutputDuplication ppOutputDuplication);
}




//
//          The DXGI SwapChain
//

enum DXGI_SCALING
{
    DXGI_SCALING_STRETCH = 0,
    DXGI_SCALING_NONE = 1,
    DXGI_SCALING_ASPECT_RATIO_STRETCH = 2,
}

struct DXGI_SWAP_CHAIN_DESC1 {
    UINT              Width;
    UINT              Height;
    DXGI_FORMAT       Format;
    BOOL              Stereo;
    DXGI_SAMPLE_DESC  SampleDesc;
    DXGI_USAGE        BufferUsage;
    UINT              BufferCount;
    DXGI_SCALING      Scaling;
    DXGI_SWAP_EFFECT  SwapEffect;
    DXGI_ALPHA_MODE   AlphaMode;
    UINT              Flags; // DXGI_SWAP_CHAIN_FLAG
}

struct DXGI_SWAP_CHAIN_FULLSCREEN_DESC {
    DXGI_RATIONAL RefreshRate;
    DXGI_MODE_SCANLINE_ORDER ScanlineOrdering;
    DXGI_MODE_SCALING Scaling;
    BOOL Windowed;
}

struct DXGI_PRESENT_PARAMETERS {
    UINT DirtyRectsCount;
    RECT* pDirtyRects;
    RECT* pScrollRect;
    POINT* pScrollOffset;
}

@Guid!("790a45f7-0d42-4876-983a-0a55cfe6f4aa")
interface IDXGISwapChain1 : IDXGISwapChain {
    HRESULT GetDesc1(out DXGI_SWAP_CHAIN_DESC1 pDesc);
    HRESULT GetFullscreenDesc(out DXGI_SWAP_CHAIN_FULLSCREEN_DESC pDesc);
    HRESULT GetHwnd(ref HWND pHwnd);
    HRESULT GetCoreWindow (REFIID refiid, ref void* ppUnk);
    HRESULT Present1(UINT SyncInterval, UINT PresentFlags, const(DXGI_PRESENT_PARAMETERS)* pPresentParameters);
    BOOL IsTemporaryMonoSupported();
    HRESULT GetRestrictToOutput(ref IDXGIOutput ppRestrictToOutput);
    HRESULT SetBackgroundColor(const(DXGI_RGBA)* pColor );
    HRESULT GetBackgroundColor(DXGI_RGBA* pColor);
    HRESULT SetRotation(DXGI_MODE_ROTATION Rotation);
    HRESULT GetRotation(ref DXGI_MODE_ROTATION pRotation);
}




//
//          The DXGI Factory
//

@Guid!("50c83a1c-e072-4c48-87b0-3630fa36a6d0")
interface IDXGIFactory2 : IDXGIFactory1 {
    BOOL IsWindowedStereoEnabled();
    HRESULT CreateSwapChainForHwnd(
        IUnknown pDevice,
        HWND hWnd,
        const(DXGI_SWAP_CHAIN_DESC1)* pDesc,
        const(DXGI_SWAP_CHAIN_FULLSCREEN_DESC)* pFullscreenDesc,
        IDXGIOutput pRestrictToOutput,
        ref IDXGISwapChain1 ppSwapChain
    );
    HRESULT CreateSwapChainForCoreWindow(
        IUnknown pDevice,
        IUnknown pWindow,
        const(DXGI_SWAP_CHAIN_DESC1)* pDesc,
        IDXGIOutput pRestrictToOutput,
        ref IDXGISwapChain1 ppSwapChain
    );
    HRESULT GetSharedResourceAdapterLuid(HANDLE hResource, ref LUID pLuid);
    HRESULT RegisterStereoStatusWindow(HWND WindowHandle, UINT wMsg, out DWORD pdwCookie);
    HRESULT RegisterStereoStatusEvent(HANDLE hEvent, out DWORD pdwCookie);
    void UnregisterStereoStatus(DWORD dwCookie);
    HRESULT RegisterOcclusionStatusWindow(HWND WindowHandle, UINT wMsg, out DWORD pdwCookie);
    HRESULT RegisterOcclusionStatusEvent(HANDLE hEvent, out DWORD pdwCookie);
    void UnregisterOcclusionStatus(DWORD dwCookie);
    HRESULT CreateSwapChainForComposition(
        IUnknown pDevice, 
        const(DXGI_SWAP_CHAIN_DESC1)*pDesc,
        IDXGIOutput pRestrictToOutput,
        out IDXGISwapChain1 ppSwapChain
    );
}




//
//          The DXGI Device
//

enum DXGI_OFFER_RESOURCE_PRIORITY {
    DXGI_OFFER_RESOURCE_PRIORITY_LOW=1,
    DXGI_OFFER_RESOURCE_PRIORITY_NORMAL,
    DXGI_OFFER_RESOURCE_PRIORITY_HIGH,
}

@Guid!("05008617-fbfd-4051-a790-144884b4f6a9")
interface IDXGIDevice2 : IDXGIDevice1 {
    HRESULT OfferResources(
        UINT NumResources,
        const(IDXGIResource)* ppResources,
        DXGI_OFFER_RESOURCE_PRIORITY Priority
    );
    HRESULT ReclaimResources(
        UINT NumResources,
        const(IDXGIResource)* ppResources,
        BOOL* pDiscarded
    );
    HRESULT EnqueueSetEvent(HANDLE hEvent);
}




//
//          The DXGI Display Control
//

@Guid!("ea9dbf1a-c88e-4486-854a-98aa0138f30c")
interface IDXGIDisplayControl : IUnknown {
    BOOL IsStereoEnabled();
    void SetStereoEnabled(BOOL enabled);
}



//
//          IDXGIOutputDuplication
//

struct DXGI_OUTDUPL_MOVE_RECT {
    POINT   SourcePoint;
    RECT    DestinationRect;
}

struct DXGI_OUTDUPL_DESC {
    DXGI_MODE_DESC        ModeDesc;
    DXGI_MODE_ROTATION    Rotation;
    BOOL                  DesktopImageInSystemMemory;
}

struct DXGI_OUTDUPL_POINTER_POSITION {
    POINT   Position;
    BOOL    Visible;
}

enum DXGI_OUTDUPL_POINTER_SHAPE_TYPE {
    DXGI_OUTDUPL_POINTER_SHAPE_TYPE_MONOCHROME     = 0x00000001,
    DXGI_OUTDUPL_POINTER_SHAPE_TYPE_COLOR          = 0x00000002,
    DXGI_OUTDUPL_POINTER_SHAPE_TYPE_MASKED_COLOR   = 0x00000004
}

struct DXGI_OUTDUPL_POINTER_SHAPE_INFO {
    UINT    Type;
    UINT    Width;
    UINT    Height;
    UINT    Pitch;
    POINT   HotSpot;
}

struct DXGI_OUTDUPL_FRAME_INFO {
    LARGE_INTEGER                       LastPresentTime;
    LARGE_INTEGER                       LastMouseUpdateTime;
    UINT                                AccumulatedFrames;
    BOOL                                RectsCoalesced;
    BOOL                                ProtectedContentMaskedOut;
    DXGI_OUTDUPL_POINTER_POSITION       PointerPosition;
    UINT                                TotalMetadataBufferSize;
    UINT                                PointerShapeBufferSize;
}

@Guid!("191cfac3-a341-470d-b26e-a864f428319c")
interface IDXGIOutputDuplication : IDXGIObject {
    void GetDesc(ref DXGI_OUTDUPL_DESC pDesc);
    HRESULT AcquireNextFrame(
        UINT TimeoutInMilliseconds, 
        ref DXGI_OUTDUPL_FRAME_INFO pFrameInfo, 
        ref IDXGIResource ppDesktopResource
    );
    HRESULT GetFrameDirtyRects(
        UINT DirtyRectsBufferSize,
        RECT* pDirtyRectsBuffer,
        ref UINT pDirtyRectsBufferSizeRequired
    );
    HRESULT GetFrameMoveRects(
        UINT MoveRectsBufferSize,
        DXGI_OUTDUPL_MOVE_RECT* pMoveRectBuffer,
        ref UINT pMoveRectsBufferSizeRequired
    );
    HRESULT GetFramePointerShape(
        UINT PointerShapeBufferSize,
        void* pPointerShapeBuffer,
        ref UINT pPointerShapeBufferSizeRequired,
        out DXGI_OUTDUPL_POINTER_SHAPE_INFO pPointerShapeInfo
    );
    HRESULT MapDesktopSurface(out DXGI_MAPPED_RECT pLockedRect);
    HRESULT UnMapDesktopSurface();
    HRESULT ReleaseFrame();
}
