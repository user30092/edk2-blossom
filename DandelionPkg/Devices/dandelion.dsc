[Defines]
  PLATFORM_NAME                  = DandelionPkg
  PLATFORM_GUID                  = 7a8a9d11-6765-4d4e-9a9a-9a9a6765d001
  PLATFORM_VERSION               = 0.1
  DSC_SPECIFICATION              = 0x00010019
  OUTPUT_DIRECTORY               = Build/$(PLATFORM_NAME)
  SUPPORTED_ARCHITECTURES        = AARCH64
  BUILD_TARGETS                  = DEBUG|RELEASE
  SKUID_IDENTIFIER               = DEFAULT
  FLASH_DEFINITION               = MT6765Pkg/Devices/dandelion.fdf

!include MT6765Pkg/MT6765Pkg.dsc

#
# Redmi 9A / dandelion profile (2 GiB).
# Keep SMP disabled until the proprietary interrupt controller and GIC/PSCI
# handoff are validated on this device.
#
[PcdsFixedAtBuild.common]
  gArmTokenSpaceGuid.PcdSystemMemoryBase|0x40000000
  gArmTokenSpaceGuid.PcdSystemMemorySize|0x80000000

  gEmbeddedTokenSpaceGuid.PcdPrePiStackBase|0x40C00000
  gEmbeddedTokenSpaceGuid.PcdPrePiStackSize|0x00040000
  gMT6765PkgTokenSpaceGuid.PcdUefiMemPoolBase|0x40D00000
  gMT6765PkgTokenSpaceGuid.PcdUefiMemPoolSize|0x03300000
  gArmTokenSpaceGuid.PcdCpuVectorBaseAddress|0x40C40000

  gArmPlatformTokenSpaceGuid.PcdCoreCount|1
  gArmPlatformTokenSpaceGuid.PcdClusterCount|1

  gArmTokenSpaceGuid.PcdArmArchTimerSecIntrNum|0x1D
  gArmTokenSpaceGuid.PcdArmArchTimerIntrNum|0x1E
  gArmTokenSpaceGuid.PcdArmArchTimerVirtIntrNum|0x1B
  gArmTokenSpaceGuid.PcdArmArchTimerHypIntrNum|0x1A

  gMT6765PkgTokenSpaceGuid.PcdMipiFrameBufferAddress|0x7EC50000
  gMT6765PkgTokenSpaceGuid.PcdMipiFrameBufferWidth|720
  gMT6765PkgTokenSpaceGuid.PcdMipiFrameBufferHeight|1600
  gMT6765PkgTokenSpaceGuid.PcdMipiFrameBufferVisibleWidth|720
  gMT6765PkgTokenSpaceGuid.PcdMipiFrameBufferVisibleHeight|1600
  gMT6765PkgTokenSpaceGuid.PcdMipiFrameBufferPixelBpp|32
  gMT6765PkgTokenSpaceGuid.PcdMipiFrameBufferStride|2944
  gMT6765PkgTokenSpaceGuid.PcdMsdc0Base|0x11230000

[Components.common]
  MdeModulePkg/Universal/Acpi/BootGraphicsResourceTableDxe/BootGraphicsResourceTableDxe.inf
  DandelionPkg/Grub2App/Grub2App.inf
