#ifdef __cplusplus
extern "C" {
#endif

struct _p0_swblk_calcDistancesHW {
  cf_port_send_t cmd_calcDistancesHW;
  cf_port_send_t data_hw;
  cf_port_receive_t dists_hw;
};

extern struct _p0_swblk_calcDistancesHW _p0_swinst_calcDistancesHW_1;
void _p0_cf_framework_open(int);
void _p0_cf_framework_close(int);

#ifdef __cplusplus
};
#endif
