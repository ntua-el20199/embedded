#include "cf_lib.h"
#include "cf_request.h"
#include "sds_lib.h"
#include "sds_trace.h"
#include "portinfo.h"
#include "stdio.h"  // for printf
#include "xlnk_core_cf.h"
#include "accel_info.h"
#include "axi_dma_simple_dm.h"
#include "axi_lite_dm.h"

accel_info_t _sds__p0_calcDistancesHW_1 = {
  .device_id = 2,
  .phys_base_addr = 0x43c00000,
  .addr_range = 0x10000,
  .func_name = "calcDistancesHW_1",
  .ip_type = "axis_acc_adapter",
  .irq = 0,
};

axi_dma_simple_info_t _p0_dm_0 = {
  .name = "dm_0",
  .phys_base_addr = 0x40400000,
  .addr_range = 0x10000,
  .device_id = 0,
  .dir = XLNK_DMA_TO_DEV,
  .irq = -1,
  .is_coherent = 1,
  .data_width = 64,
};

axi_dma_simple_info_t _p0_dm_1 = {
  .name = "dm_1",
  .phys_base_addr = 0x40410000,
  .addr_range = 0x10000,
  .device_id = 1,
  .dir = XLNK_DMA_FROM_DEV,
  .irq = -1,
  .is_coherent = 1,
  .data_width = 64,
};

int _p0_swinst_calcDistancesHW_1_cmd_calcDistancesHW_sg_list[] = {0x8};

axi_lite_info_t _p0_swinst_calcDistancesHW_1_cmd_calcDistancesHW_info = {
  .phys_base_addr = 0x43c00000,
  .data_reg_offset = _p0_swinst_calcDistancesHW_1_cmd_calcDistancesHW_sg_list,
  .data_reg_sg_size = 1,
  .write_status_reg_offset = 0x0,
  .read_status_reg_offset = 0x0,
  .config = XLNK_AXI_LITE_SG |
    XLNK_AXI_LITE_STAT_REG_READ(XLNK_AXI_LITE_STAT_REG_NOCHECK) |
    XLNK_AXI_LITE_STAT_REG_WRITE(XLNK_AXI_LITE_STAT_REG_NOCHECK),
  .acc_info = &_sds__p0_calcDistancesHW_1,
};

struct _p0_swblk_calcDistancesHW _p0_swinst_calcDistancesHW_1 = {
  .cmd_calcDistancesHW = { .base = { .channel_info = &_p0_swinst_calcDistancesHW_1_cmd_calcDistancesHW_info}, 
    .send_i = &axi_lite_send },
  .data_hw = { .base = { .channel_info = &_p0_dm_0},
    .send_i = &axi_dma_simple_send_i },
  .dists_hw = { .base = { .channel_info = &_p0_dm_1},
    .receive_ref_i = 0,
    .receive_i = &axi_dma_simple_recv_i },
};

void __attribute__((weak)) pfm_hook_init() {}
void __attribute__((weak)) pfm_hook_shutdown() {}
extern void pfm_hook_anchor();
void _p0_cf_framework_open(int first)
{
  int xlnk_init_done;
  cf_context_init();
  xlnkCounterMap();
  xlnk_init_done = cf_xlnk_open(first);
  if (!xlnk_init_done) {
    pfm_hook_init();
    cf_xlnk_init(first);
  } else if (xlnk_init_done < 0) {
    fprintf(stderr, "ERROR: unable to open xlnk\n");
    exit(-1);
  }
  cf_get_current_context();
  axi_dma_simple_open(&_p0_dm_0);
  axi_dma_simple_open(&_p0_dm_1);
  axi_lite_open(&_p0_swinst_calcDistancesHW_1_cmd_calcDistancesHW_info);
  _sds__p0_calcDistancesHW_1.arg_dm_id[0] = _p0_swinst_calcDistancesHW_1_cmd_calcDistancesHW_info.dm_id;
  _sds__p0_calcDistancesHW_1.arg_dm_id[1] = _p0_dm_0.dm_id;
  _sds__p0_calcDistancesHW_1.arg_dm_id[2] = _p0_dm_1.dm_id;
  _sds__p0_calcDistancesHW_1.arg_dm_id_count = 3;
  accel_open(&_sds__p0_calcDistancesHW_1);
}

void _p0_cf_framework_close(int last)
{
  accel_close(&_sds__p0_calcDistancesHW_1);
  axi_dma_simple_close(&_p0_dm_0);
  axi_dma_simple_close(&_p0_dm_1);
  axi_lite_close(&_p0_swinst_calcDistancesHW_1_cmd_calcDistancesHW_info);
  pfm_hook_shutdown();
  xlnkClose(last, NULL);
}

