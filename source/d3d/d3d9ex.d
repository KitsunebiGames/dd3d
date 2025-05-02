/**
    Direct3D 9 EX
*/
module d3d.d3d9ex;
import d3d9;
import nulib.system.com;
import nulib.system.win32.windef;

version(D3D9):



@Guid!("02177241-69FC-400C-8FF1-93A44DF6861D")
interface IDirect3D9Ex : IDirect3D9 {
    uint GetAdapterModeCountEx(uint adapter, const(D3DDISPLAYMODEFILTER)* pFilter) pure;
    HRESULT EnumAdapterModesEx(uint adapter, const(D3DDISPLAYMODEFILTER)* pFilter, uint mode, D3DDISPLAYMODEEX* pMode) pure;
    HRESULT GetAdapterDisplayModeEx(uint adapter, D3DDISPLAYMODEEX* pMode, D3DDISPLAYROTATION* pRotation) pure;
    HRESULT CreateDeviceEx(uint adapter) pure;
    HRESULT GetAdapterLUID(uint adapter, ref GUID pLUID) pure;
}