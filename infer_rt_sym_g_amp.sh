#!/bin/bash
 
python graf-main/render_xray_G.py --config_file graf-main/configs/rt_g_amp_sym.yaml \
                        --xray_img_path datasets/rt_dataset/reconstruct/dataset_g_amp_sym/01 \
                        --save_dir renderings/rt_sym_g_amp_01_res_128_100k \
                        --model models/rt_sym_g_amp_iter_100k/model_best.pt \
                        --save_every 25 \
                        --psnr_stop 50 \
                        --img_size 128
