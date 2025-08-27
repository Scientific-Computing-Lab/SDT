#!/bin/bash
 
python graf-main/render_xray_G.py --config_file graf-main/configs/rt_g_amp_sphere.yaml \
                        --xray_img_path datasets/rt_dataset/reconstruct/dataset_g_amp_sphere/02 \
                        --save_dir renderings/rt_sphere_g_amp_02_res_128 \
                        --model models/rt_sphere_g_amp/model_best.pt \
                        --save_every 25 \
                        --psnr_stop 50 \
                        --img_size 128
