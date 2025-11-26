#include <math.h>
#include "calcDist.h"

void calcDistancesHW(float* data_hw, float* dists_hw)
{
    float data_hw_tmp[MOVIES_NUM][USERS_NUM];
    float movie_tmp[USERS_NUM];
    float dists_hw_tmp[MOVIES_NUM];


#pragma HLS ARRAY_PARTITION variable=movie_tmp complete dim=1
#pragma HLS ARRAY_PARTITION variable=data_hw_tmp cyclic factor=4 dim=2

LOAD_DATA_HW_TMP:
    for (int i = 0; i < MOVIES_NUM; i++) {
#pragma HLS PIPELINE II=1
    	for (int j = 0; j < USERS_NUM; j++) {
#pragma HLS PIPELINE II=1
            data_hw_tmp[i][j] = data_hw[i * USERS_NUM + j];
        }
    }

LOAD_MOVIE_TMP:
    for (int i = 0; i < USERS_NUM; i++) {
#pragma HLS PIPELINE II=1
        movie_tmp[i] = data_hw_tmp[MOVIE_ID][i];
    }

COMPUTE_DISTS:
    for (int i = 0; i < MOVIES_NUM; i++) {
#pragma HLS PIPELINE II=1
        float sum = 0.0f;

        for (int j = 0; j < USERS_NUM; j++) {
#pragma HLS PIPELINE II=1
        	#pragma HLS UNROLL factor=4
            float diff = data_hw_tmp[i][j] - movie_tmp[j];
            sum += diff * diff;
        }
        dists_hw_tmp[i] = sqrtf(sum);
    }


WRITE_DISTS:
    for (int i = 0; i < MOVIES_NUM; i++) {
#pragma HLS PIPELINE II=1
        dists_hw[i] = dists_hw_tmp[i];
    }
}

#include "cf_stub.h"
void _p0_calcDistancesHW_1_noasync(float * data_hw, float * dists_hw);
void _p0_calcDistancesHW_1_noasync(float * data_hw, float * dists_hw)
{
  switch_to_next_partition(0);
  int start_seq[1];
  start_seq[0] = 0;
  cf_request_handle_t _p0_swinst_calcDistancesHW_1_cmd;
  cf_send_i(&(_p0_swinst_calcDistancesHW_1.cmd_calcDistancesHW), start_seq, 1 * sizeof(int), &_p0_swinst_calcDistancesHW_1_cmd);
  cf_wait(_p0_swinst_calcDistancesHW_1_cmd);

  cf_send_i(&(_p0_swinst_calcDistancesHW_1.data_hw), data_hw, (1024*32) * 4, &_p0_request_0);

  cf_receive_i(&(_p0_swinst_calcDistancesHW_1.dists_hw), dists_hw, (1024) * 4, &_p0_calcDistancesHW_1_noasync_num_dists_hw, &_p0_request_1);

  cf_wait(_p0_request_0);
  cf_wait(_p0_request_1);
}


