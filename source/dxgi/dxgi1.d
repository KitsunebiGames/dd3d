/**
    DirectX Graphics Infrastructure 1.0-1.1
*/
module dxgi.dxgi1;
import nulib.system.win32.windef;
import nulib.system.win32.wtypes;
import nulib.system.win32.commctrl;
import nulib.system.com;
import core.sys.windows.unknwn;
import d3d9;

version(DXGI):
extern(Windows) @nogc extern:




//
//          The DXGI Base Objects
//

@Guid!("aec22fb8-76f3-4639-9be0-28eb43a67a2e")
interface IDXGIObject : IUnknown {
    HRESULT SetPrivateData(REFGUID Name, UINT DataSize, const(void)* pData);
    HRESULT SetPrivateDataInterface(REFGUID Name, const(IUnknown) pUnknown);
    HRESULT GetPrivateData(REFGUID Name, UINT* pDataSize, void* pData);
    HRESULT GetParent(REFIID riid, ref void* ppParent);
}

@Guid!("3d3e0379-f9de-4d58-bb6c-18d62992f1a6")
interface IDXGIDeviceSubObject : IDXGIObject {
    HRESULT GetDevice(REFIID riid, ref void* ppDevice);
}

@Guid!("9d8e1289-d7b3-465f-8126-250e349af85d")
interface IDXGIKeyedMutex : IDXGIDeviceSubObject {
    HRESULT AcquireSync(in UINT64 Key, in DWROD dwMilliseconds);
    HRESULT ReleaseSync(in UINT64 Key);
}




//
//          The DXGI Resource
//

const UINT DXGI_RESOURCE_PRIORITY_MINIMUM = 0x28000000;
const UINT DXGI_RESOURCE_PRIORITY_LOW = 0x50000000;
const UINT DXGI_RESOURCE_PRIORITY_NORMAL = 0x78000000;
const UINT DXGI_RESOURCE_PRIORITY_HIGH = 0xa0000000;
const UINT DXGI_RESOURCE_PRIORITY_MAXIMUM = 0xc8000000;
struct DXGI_SHARED_RESOURCE {
    HANDLE Handle;
}

@Guid!("035f3ab4-482e-4e50-b41f-8a7f8bd8960b")
interface IDXGIResource : IDXGIDeviceSubObject{
    HRESULT GetSharedHandle(ref HANDLE pSharedHandle);
    HRESULT GetUsage(ref DXGI_USAGE pUsage);
    HRESULT SetEvictionPriority(in UINT EvictionPriority);
    HRESULT GetEvictionPriority(out UINT pEvictionPriority);
}




//
//          The DXGI Surface
//
const UINT DXGI_MAP_READ    = 1UL;
const UINT DXGI_MAP_WRITE   = 2UL;
const UINT DXGI_MAP_DISCARD = 4UL;

struct DXGI_MAPPED_RECT {
    INT Pitch;
    BYTE* pBits;
}

struct DXGI_SURFACE_DESC {
    UINT Width;
    UINT Height;
    DXGI_FORMAT Format;
    DXGI_SAMPLE_DESC SampleDesc;
}

@Guid!("cafcb56c-6ac3-4889-bf47-9e23bbd260ec")
interface IDXGISurface : IDXGIDeviceSubObject {
    HRESULT GetDesc(ref DXGI_SURFACE_DESC pDesc);
    HRESULT Map(ref DXGI_MAPPED_RECT pLockedRect, UINT MapFlags);
    HRESULT Unmap();
}

@Guid!("4AE63092-6327-4c1b-80AE-BFE12EA32B86")
interface IDXGISurface1 : IDXGISurface {
    HRESULT GetDC(BOOL Discard, out HDC phdc);
    HRESULT ReleaseDC(ref RECT pDirtyRect);
}




//
//          The DXGI Adapter
//

const UINT DXGI_ENUM_MODES_INTERLACED = 1UL;
const UINT DXGI_ENUM_MODES_SCALING = 2UL;
const UINT DXGI_ENUM_MODES_STEREO = 4UL;
const UINT DXGI_ENUM_MODES_DISABLED_STEREO = 8UL;

struct DXGI_ADAPTER_DESC {
    WCHAR[128] Description;

    UINT VendorId;
    UINT DeviceId;
    UINT SubSysId;
    UINT Revision;

    SIZE_T DedicatedVideoMemory;
    SIZE_T DedicatedSystemMemory;
    SIZE_T SharedSystemMemory;

    LUID AdapterLuid;
}

@Guid!("2411e7e1-12ac-4ccf-bd14-9798e8534dc0")
interface IDXGIAdapter : IDXGIObject {
    HRESULT EnumOutputs(UINT Output, out IDXGIOutput ppOutput);
    HRESULT GetDesc(out DXGI_ADAPTER_DESC pDesc);
    HRESULT CheckInterfaceSupport(REFGUID InterfaceName, ref LARGE_INTEGER pUMDVersion);
}

enum DXGI_ADAPTER_FLAG {
    DXGI_ADAPTER_FLAG_NONE                      = 0,
    DXGI_ADAPTER_FLAG_REMOTE                    = 1,
    DXGI_ADAPTER_FLAG_SOFTWARE                  = 2,
    DXGI_ADAPTER_FLAG_FORCE_DWORD               = 0xFFFFFFFF,
}

struct DXGI_ADAPTER_DESC1 {
    WCHAR[128] Description;

    UINT VendorId;
    UINT DeviceId;
    UINT SubSysId;
    UINT Revision;

    SIZE_T DedicatedVideoMemory;
    SIZE_T DedicatedSystemMemory;
    SIZE_T SharedSystemMemory;

    LUID AdapterLuid;
    UINT Flags; // DXGI_ADAPTER_FLAG
}

@Guid!("29038f61-3839-4626-91fd-086879011a05")
interface IDXGIAdapter1 : IDXGIAdapter {
    HRESULT GetDesc1(ref DXGI_ADAPTER_DESC1 pDesc);
}




//
//          The DXGI Output
//

struct DXGI_FRAME_STATISTICS {
    UINT PresentCount;
    UINT PresentRefreshCount;
    UINT SyncRefreshCount;
    LARGE_INTEGER SyncQPCTime;
    LARGE_INTEGER SyncGPUTime;
}

struct DXGI_OUTPUT_DESC {
    WCHAR[32] DeviceName; // Device name for GDI (ex. \\.\DISPLAY1)
    RECT DesktopCoordinates;
    BOOL AttachedToDesktop;
    DXGI_MODE_ROTATION Rotation;
    HMONITOR Monitor;
}

struct DXGI_MODE_DESC1 {
    UINT Width;
    UINT Height;
    DXGI_RATIONAL RefreshRate;
    DXGI_FORMAT Format;
    DXGI_MODE_SCANLINE_ORDER ScanlineOrdering;
    DXGI_MODE_SCALING Scaling;
    BOOL Stereo;
}

@Guid!("ae02eedb-c735-4690-8d52-5a8dc20213aa")
interface IDXGIOutput : IDXGIObject {
    HRESULT GetDesc(out DXGI_OUTPUT_DESC pDesc);
    HRESULT GetDisplayModeList(DXGI_FORMAT EnumFormat, UINT Flags, ref UINT pNumModes, DXGI_MODE_DESC* pDesc);
    HRESULT FindClosestMatchingMode(const(DXGI_MODE_DESC)* pModeToMatch, ref DXGI_MODE_DESC pClosestMatch, IUnknown pConcernedDevice);
    HRESULT WaitForVBlank();
    HRESULT TakeOwnership(IUnknown pDevice, BOOL Exclusive);
    void ReleaseOwnership();
    
    //The following methods can only be called when this output is owned by a device.
    HRESULT GetGammaControlCapabilities(DXGI_GAMMA_CONTROL_CAPABILITIES* pGammaCaps);
    HRESULT SetGammaControl(const(DXGI_GAMMA_CONTROL)* pArray);
    HRESULT GetGammaControl(DXGI_GAMMA_CONTROL *pArray);
    HRESULT SetDisplaySurface(IDXGISurface pScanoutSurface);
    HRESULT GetDisplaySurfaceData(IDXGISurface pDestination);
    HRESULT GetFrameStatistics(DXGI_FRAME_STATISTICS *pStats);
}



//
//          The DXGI SwapChain
//

enum DXGI_SWAP_CHAIN_FLAG {
    DXGI_SWAP_CHAIN_FLAG_NONPREROTATED = 1,
    DXGI_SWAP_CHAIN_FLAG_ALLOW_MODE_SWITCH = 2,
    DXGI_SWAP_CHAIN_FLAG_GDI_COMPATIBLE = 4,
    DXGI_SWAP_CHAIN_FLAG_RESTRICTED_CONTENT = 8,
    DXGI_SWAP_CHAIN_FLAG_RESTRICT_SHARED_RESOURCE_DRIVER = 16,
    DXGI_SWAP_CHAIN_FLAG_DISPLAY_ONLY = 32,
    DXGI_SWAP_CHAIN_FLAG_FRAME_LATENCY_WAITABLE_OBJECT = 64,
    DXGI_SWAP_CHAIN_FLAG_FOREGROUND_LAYER = 128,
    DXGI_SWAP_CHAIN_FLAG_FULLSCREEN_VIDEO = 256,
    DXGI_SWAP_CHAIN_FLAG_YUV_VIDEO = 512,
    DXGI_SWAP_CHAIN_FLAG_HW_PROTECTED = 1024,
    DXGI_SWAP_CHAIN_FLAG_ALLOW_TEARING = 2048,
    DXGI_SWAP_CHAIN_FLAG_RESTRICTED_TO_ALL_HOLOGRAPHIC_DISPLAYS = 4096,
}

struct DXGI_SWAP_CHAIN_DESC {
    DXGI_MODE_DESC BufferDesc;
    DXGI_SAMPLE_DESC SampleDesc;
    DXGI_USAGE BufferUsage;
    UINT BufferCount;
    HWND OutputWindow;
    BOOL Windowed;
    DXGI_SWAP_EFFECT SwapEffect;
    UINT Flags; // DXGI_SWAP_CHAIN_FLAG
}

enum DXGI_SWAP_EFFECT {
    DXGI_SWAP_EFFECT_DISCARD = 0,
    DXGI_SWAP_EFFECT_SEQUENTIAL = 1,
    DXGI_SWAP_EFFECT_FLIP_SEQUENTIAL = 3,
    DXGI_SWAP_EFFECT_FLIP_DISCARD = 4,
}

enum : uint {
    DXGI_MAX_SWAP_CHAIN_BUFFERS = 16,

    DXGI_PRESENT_TEST = 0x00000001UL,
    DXGI_PRESENT_DO_NOT_SEQUENCE = 0x00000002UL,
    DXGI_PRESENT_RESTART = 0x00000004UL,
    DXGI_PRESENT_DO_NOT_WAIT = 0x00000008UL,
    DXGI_PRESENT_STEREO_PREFER_RIGHT = 0x00000010UL,
    DXGI_PRESENT_STEREO_TEMPORARY_MONO = 0x00000020UL,
    DXGI_PRESENT_RESTRICT_TO_OUTPUT = 0x00000040UL,
    DXGI_PRESENT_DDA_PROTECTED_CONTENT = 0x00000080UL,
    DXGI_PRESENT_USE_DURATION = 0x00000100UL,
    DXGI_PRESENT_ALLOW_TEARING = 0x00000200UL,
}

@Guid!("310d36a0-d2e7-4c0a-aa04-6a9d23b8886a")
interface IDXGISwapChain : IDXGIDeviceSubObject {
    HRESULT Present(UINT SyncInterval, UINT Flags);
    HRESULT GetBuffer(UINT Buffer,REFIID riid, ref void* ppSurface);
    HRESULT SetFullscreenState(BOOL Fullscreen, IDXGIOutput pTarget);
    HRESULT GetFullscreenState(ref BOOL pFullscreen, ref IDXGIOutput ppTarget);
    HRESULT GetDesc(ref DXGI_SWAP_CHAIN_DESC pDesc);
    HRESULT ResizeBuffers(UINT BufferCount, UINT Width, UINT Height, DXGI_FORMAT NewFormat, UINT SwapChainFlags);
    HRESULT ResizeTarget(const(DXGI_MODE_DESC)* pNewTargetParameters);
    HRESULT GetContainingOutput(ref IDXGIOutput ppOutput);
    HRESULT GetFrameStatistics(DXGI_FRAME_STATISTICS* pStats);
    HRESULT GetLastPresentCount(ref UINT pLastPresentCount);
}




//
//          The DXGI Factory
//

enum : uint {
    DXGI_MWA_NO_WINDOW_CHANGES =      ( 1 << 0 ),
    DXGI_MWA_NO_ALT_ENTER =           ( 1 << 1 ),
    DXGI_MWA_NO_PRINT_SCREEN =        ( 1 << 2 ),
    DXGI_MWA_VALID =                  ( 0x7 ),
}

extern HRESULT CreateDXGIFactory(REFIID riid, ref void* ppFactory);
extern HRESULT CreateDXGIFactory1(REFIID riid, ref void* ppFactory);

@Guid!("7b7166ec-21c7-44ae-b21a-c9ae321ae369")
interface IDXGIFactory : IDXGIObject {
    HRESULT EnumAdapters(UINT Adapter, ref IDXGIAdapter ppAdapter);
    HRESULT MakeWindowAssociation(HWND WindowHandle, UINT Flags); //pass NULL to break the association
    HRESULT GetWindowAssociation(ref HWND pWindowHandle);
    HRESULT CreateSwapChain(IUnknown pDevice, DXGI_SWAP_CHAIN_DESC *pDesc, ref IDXGISwapChain ppSwapChain);
    HRESULT CreateSoftwareAdapter(HMODULE Module, ref IDXGIAdapter ppAdapter);
}

@Guid!("770aae78-f26f-4dba-a829-253c83d1b387")
interface IDXGIFactory1 : IDXGIFactory {
    HRESULT EnumAdapters1(UINT Adapter, ref IDXGIAdapter1 ppAdapter);
    BOOL IsCurrent();
}




//
//          The DXGI Device
//

enum DXGI_RESIDENCY {
    DXGI_RESIDENCY_FULLY_RESIDENT = 1,
    DXGI_RESIDENCY_RESIDENT_IN_SHARED_MEMORY = 2,
    DXGI_RESIDENCY_EVICTED_TO_DISK = 3,
}

@Guid!("54ec77fa-1377-44e6-8c32-88fd5f44c84c")
interface IDXGIDevice : IDXGIObject {
    HRESULT GetAdapter(ref IDXGIAdapter pAdapter);
    HRESULT CreateSurface(
        const(DXGI_SURFACE_DESC)* pDesc, 
        UINT NumSurfaces, 
        DXGI_USAGE Usage, 
        const(DXGI_SHARED_RESOURCE)* pSharedResource,
        IDXGISurface* ppSurface
    );
    HRESULT QueryResourceResidency(
        const(IUnknown)* ppResources,
        DXGI_RESIDENCY* pResidencyStatus,
        UINT NumResources
    );
    HRESULT SetGPUThreadPriority(INT Priority );
    HRESULT GetGPUThreadPriority(ref INT pPriority);
}

@Guid!("77db970f-6276-48ba-ba28-070143b4392c")
interface IDXGIDevice1 : IDXGIDevice {
    HRESULT SetMaximumFrameLatency(UINT MaxLatency);
    HRESULT GetMaximumFrameLatency(ref UINT pMaxLatency);
}
