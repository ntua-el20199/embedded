#define MOVIES_NUM 1024
#define USERS_NUM 32

#define ITERATIONS 1024
#define MOVIE_ID 0

#pragma SDS data copy(data_hw[0:MOVIES_NUM*USERS_NUM], dists_hw[0:MOVIES_NUM])
#pragma SDS data access_pattern(data_hw:SEQUENTIAL, dists_hw:SEQUENTIAL)
void calcDistancesHW(float *data_hw, float *dists_hw);
