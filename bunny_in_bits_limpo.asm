# =====================================================================================
# BUNNY IN BITS [v17] - versão sem comentários (a versão comentada é o bunny_in_bits.asm)
# MARS: Bitmap Display 1 x 1, 256 x 256, base 0x10040000 (heap) + Keyboard and Display MMIO Simulator
# =====================================================================================

# =====================================================================================
# CONSTANTES (.eqv) DO AQUA PONG
# =====================================================================================
.eqv ALT 184
.eqv ALT_MAX 183
.eqv RAQ_Y 164
.eqv RAQ_Y_ACIMA 161
.eqv RAQ_W 20
.eqv RAQ_MAX 236
.eqv COR_RAQ 0x00FFFF

.eqv COELHO_Y 165
.eqv COELHO_H 17
.eqv JOGADOR_H 18

.eqv BOLA_H 9
.eqv BOLA_XMAX 247
.eqv BOLA_YMAX 175
.eqv TOPO 10

.eqv CEN_Y 140
.eqv CEN_END 0x10063000
.eqv ESTRELA_X0 2
.eqv ESTRELA_Y 1

.eqv Y_MIRA 100

.eqv CD_TIRO_JOGADOR_MS 250
.eqv MAX_TIROS_JOGADOR 4
.eqv H1_VEL_JOG 100
.eqv H1_VEL_INIM 66
.eqv H1_VEL_MIRA 66
.eqv H2_VEL_JOG 100
.eqv H2_VEL_INIM 66
.eqv H2_VEL_MIRA 66
.eqv DT_MAX 100
.eqv PASSOS_MAX 10
.eqv VITORIA_ESPERA 33
.eqv CD_TIRO_RETO 40
.eqv CD_TIRO_MIRA 80
.eqv H2_CD_RETO 40
.eqv H2_CD_RETO3 40
.eqv H2_CD_MIRA 80
.eqv VEL_BOLA 50
.eqv VERMELHOS_ATIRAM 0
.eqv VIDAS_MAX 5
.eqv PERDA_BOLA 2
.eqv BV_ESPERA 300
.eqv TEMPO_MIRA 10

.eqv FRAME_MS 30
.eqv H1_VEL 33
.eqv H1_PASSO_MIN 2
.eqv INIM_PASSO_MAX 8
.eqv INIM_W 9
.eqv INIM_H 8
.eqv INIM_MEIO 4
.eqv INIM_X0 43
.eqv INIM_DX 32
.eqv INIM_Y0 14
.eqv INIM_DY 18
.eqv H2_NPL 8
.eqv H2_TOTAL 24
.eqv H2_X0 32
.eqv H2_DX 26
.eqv H2_VEL 33
.eqv H2_PASSO_MIN 2
.eqv HORDA_ESPERA 133
.eqv CD_TIRO_RETO3 48
.eqv COR_TIRO2 0xFF00FF
.eqv COR_TIRO3 0xFF5A3C
.eqv INIM_LIM_ESQ 4
.eqv INIM_LIM_DIR 243

.eqv LASER_W 3
.eqv LASER_CD_MS 5000
.eqv LASER_AVISO_MS 1500
.eqv LASER_TRAVA_INI 1100
.eqv LASER_DISP_MS 600
.eqv TEMPO_LASER 5
.eqv COR_AVISO 0XFF9090
.eqv COR_LASER 0XFF0000

# =====================================================================================
# MACRO DO AQUA PONG
# =====================================================================================
.macro cor_fundo (%dst, %endr)
	li %dst, CEN_END
	bge %endr, %dst, cf_buf
	li %dst, 0x10040000
	sub %dst, %endr, %dst
	srl %dst, %dst, 10
	sll %dst, %dst, 2
	lw %dst, bg_cor(%dst)
	j cf_fim
cf_buf:
	sub %dst, %endr, %dst
	lw %dst, bg_buf(%dst)
cf_fim:
.end_macro

# =====================================================================================
# CONSTANTES (.eqv) GERAIS: MENUS, GUARDA-ROUPA E MODOS
# =====================================================================================
.eqv MODO_AQUA 0
.eqv MODO_BITFALL 1
.eqv MODO_BOUNCE 2
.eqv NUM_SKINS 5
.eqv COELHO_W 17
.eqv FUNDO_DELTA 0x40000
.eqv FUNDO_BASE 0x10080000
.eqv COR_PAINEL 0x001830
.eqv COR_TITULO 0xFF9EC4

# =====================================================================================
# CONSTANTES (.eqv) COMPARTILHADAS: BIT FALL + BUNNY BOUNCE
# =====================================================================================
.eqv BX_RAQ_Y 158
.eqv BX_COELHO_Y 159
.eqv BX_JOG_H 18
.eqv BX_CHAO_Y 176

# =====================================================================================
# CONSTANTES (.eqv) DO BIT FALL
# =====================================================================================
.eqv BF_RAQ_W 20
.eqv BF_COR_RAQ 0x00FFFF
.eqv BF_MET_TAM 6
.eqv BF_MET_H 10
.eqv BF_MET_Y0 14
.eqv BF_Y_CHAO 170
.eqv BF_VEL_INI 3
.eqv BF_PTS_NIVEL 60
.eqv BF_SPAWN_INI 60
.eqv BF_SPAWN_MIN 15
.eqv BF_CD_TIRO 4
.eqv BF_VEL_TIRO 2
.eqv BF_TIRO_Y0 155
.eqv BF_TIRO_TOPO 0x10042800
.eqv BF_META 250
.eqv BF_EXP_T 6
.eqv COR_TIRO_BF 0xFFFF00
.eqv BF_COR_MONTANHA 0x1F2078

# =====================================================================================
# CONSTANTES (.eqv) DO BUNNY BOUNCE
# =====================================================================================
.eqv BB_RAQ_W 30
.eqv BB_COR_RAQ 0x7A4A22
.eqv BB_COR_HUD 0x5A4630
.eqv BB_T1 10
.eqv BB_T2 20
.eqv BB_PASSO 10
.eqv BB_EXTRA 2
.eqv BB_XMAX 247
.eqv BB_TOPO 12
.eqv BB_YMAX 149
.eqv BB_Y_RAQ 150
.eqv BB_Y_CHAO 167
.eqv BB_MEIO 137
.eqv BB_PERIODO 274
.eqv BB_FASE_SOBE 125
.eqv BB_MAX_BOLAS 7
.eqv BB_FRAMES_1 667
.eqv BB_FRAMES_F 1000
.eqv BB_COR_MORRO_CLARO 0x978B59
.eqv BB_COR_MORRO_ESCURO 0x6C6E3D
.eqv BB_COR_RISCO 0xE0C496

.data

# =====================================================================================
# DADOS (.data) DO AQUA PONG
# =====================================================================================
forma_3x3: .word 6, -4, 0, 4, -1028, -1024, -1020

laser_est: .word 0
laser_t: .word 0
laser_x: .word 0
laser_y0: .word 0
laser_sh: .word 0
laser_acertou: .word 0
tiros: .space 160
ativos: .space 160

inimigos_x: .space 96
inimigos_y: .space 96
inimigos_hp: .space 96
inimigos_ativo: .space 96
horda:        .word 1
inim_npl:     .word 6
inim_total:   .word 18
inim_vivos:   .word 18
inim_x0:      .word 43
inim_dxcol:   .word 32
inim_vel:     .word 33
inim_passo_min: .word 2
inim_t_ult:   .word 0
inim_passo:   .word 0
horda_espera: .word 0
spr_tab:      .word spr_inim
spr_inim2:    .word spr_baiacu, spr_agua, spr_agua
inimigos_sen: .word 1
spr_inim: .word spr_baiacu, spr_agua, spr_lula

bolas_x:     .word 124, 0
bolas_y:     .word 150, 0
bolas_dx:    .word 256, 0
bolas_xf:    .word 31872, 0
bolas_dy:    .word -1, 0
bolas_ativa: .word 1, 0
contador_dup: .word 667

inim_tiros: .space 40
tiros_inim_ativos: .space 40
inim3_tiros: .space 40
tiros_inim3_ativos: .space 40
vida_jogador: .word 5
vida_desenhada: .word -1
bv_ativa: .word 0
bv_x:     .word 0
bv_y:     .word 0
bv_yant:  .word 0
bv_cd:    .word BV_ESPERA
cd_inim: .word 0
cd_inim3: .word 25

raq_x: .word 118
coelho_dir: .word 0

pontuacao: .word 0
contador_5s: .word 167
font_digitos: .word 0x7B6F, 0x2492, 0x73E7, 0x73CF, 0x5BC9, 0x79CF, 0x79EF, 0x7249, 0x7BEF, 0x7BCF

mira_x:   .space 40
mira_y:   .space 40
mira_vx:  .space 40
mira_vy:  .space 40
mira_est: .space 40
cd_mira:  .word 0

t_inicio:  .word 0
t_pausa:   .word 0
tempo_seg: .word 0
pausa_sel: .word 0
t_frame:   .word 0
t_tiro_jog: .word 0
vel_jog:  .word 100
vel_inim: .word 66
vel_mira: .word 66
acc_jog:  .word 0
acc_inim: .word 0
acc_mira: .word 0
passos_jog:  .word 0
passos_inim: .word 0
passos_mira: .word 0
vel_bola:  .word 50
acc_bola:  .word 0
passos_bola: .word 0
cd_val_reto2: .word 40
cd_val_reto3: .word 48
cd_val_mira:  .word 80

bg_cor:
	.word 0x02122C, 0x02122C, 0x02122D, 0x02132D, 0x02132D, 0x02132E, 0x02132E, 0x02142E
	.word 0x02142F, 0x02142F, 0x02142F, 0x021430, 0x021530, 0x021530, 0x021531, 0x021531
	.word 0x021632, 0x021632, 0x021632, 0x031633, 0x031633, 0x031733, 0x031734, 0x031734
	.word 0x031734, 0x031835, 0x031835, 0x031835, 0x031836, 0x031836, 0x031936, 0x031937
	.word 0x031937, 0x031937, 0x031A38, 0x031A38, 0x031A38, 0x031A39, 0x031A39, 0x031B39
	.word 0x031B3A, 0x031B3A, 0x031B3A, 0x031C3B, 0x031C3B, 0x031C3C, 0x031C3C, 0x031C3C
	.word 0x031D3D, 0x031D3D, 0x031D3D, 0x031D3E, 0x031E3E, 0x031E3E, 0x041E3F, 0x041E3F
	.word 0x041E3F, 0x041F40, 0x041F40, 0x041F40, 0x041F41, 0x042041, 0x042041, 0x042042
	.word 0x042042, 0x042042, 0x042143, 0x042143, 0x042143, 0x042144, 0x042244, 0x042244
	.word 0x042245, 0x042245, 0x042245, 0x042346, 0x042346, 0x042347, 0x042347, 0x042447
	.word 0x042448, 0x042448, 0x042448, 0x042449, 0x042549, 0x042549, 0x04254A, 0x04254A
	.word 0x04264A, 0x04264B, 0x04264B, 0x05264B, 0x05264C, 0x05274C, 0x05274C, 0x05274D
	.word 0x05274D, 0x05284D, 0x05284E, 0x05284E, 0x05284E, 0x05284F, 0x05294F, 0x05294F
	.word 0x052950, 0x052950, 0x052A51, 0x052A51, 0x052A51, 0x052A52, 0x052A52, 0x052B52
	.word 0x052B53, 0x052B53, 0x052B53, 0x052C54, 0x052C54, 0x052C54, 0x052C55, 0x052C55
	.word 0x052D55, 0x052D56, 0x052D56, 0x052D56, 0x052E57, 0x052E57, 0x062E57, 0x062E58
	.word 0x062E58, 0x062F58, 0x062F59, 0x062F59, 0x062F59, 0x06305A, 0x06305A, 0x06305A
	.word 0x06305B, 0x06305B, 0x06315C, 0x06315C, 0x06315C, 0x06315D, 0x06325D, 0x06325D
	.word 0x06325E, 0x06325E, 0x06325E, 0x06335F, 0x06335F, 0x06335F, 0x063360, 0x063460
	.word 0x063460, 0x063461, 0x063461, 0x063461, 0x063562, 0x063562, 0x063562, 0x063563
	.word 0x063663, 0x063663, 0x063664, 0x073664, 0x073664, 0x073765, 0x073765, 0x073766
	.word 0x073766, 0x073866, 0x073867, 0x073867, 0x073867, 0x073868, 0x073968, 0x073968
	.word 0x073969, 0x073969, 0x073A69, 0x073A6A, 0x073A6A, 0x4A3F28, 0x5E5132, 0x6E603C
	.word 0x6E603C, 0x6E603C, 0x6E603C, 0x6E603C, 0x6E603C, 0x6E603C, 0x6E603C, 0x6E603C
	.word 0x6E603C, 0x6E603C, 0x6E603C, 0x6E603C, 0x6E603C, 0x6E603C, 0x6E603C, 0x6E603C
	.word 0x6E603C, 0x6E603C, 0x6E603C, 0x6E603C, 0x6E603C, 0x6E603C, 0x6E603C, 0x6E603C
	.word 0x6E603C, 0x6E603C, 0x6E603C, 0x6E603C, 0x6E603C, 0x6E603C, 0x6E603C, 0x6E603C
	.word 0x6E603C, 0x6E603C, 0x6E603C, 0x6E603C, 0x6E603C, 0x6E603C, 0x6E603C, 0x6E603C
	.word 0x6E603C, 0x6E603C, 0x6E603C, 0x6E603C, 0x6E603C, 0x6E603C, 0x6E603C, 0x6E603C
	.word 0x6E603C, 0x6E603C, 0x6E603C, 0x6E603C, 0x6E603C, 0x6E603C, 0x6E603C, 0x6E603C
	.word 0x6E603C, 0x6E603C, 0x6E603C, 0x6E603C, 0x6E603C, 0x6E603C, 0x6E603C, 0x6E603C
	.word 0x6E603C, 0x6E603C, 0x6E603C, 0x6E603C, 0x6E603C, 0x6E603C, 0x6E603C, 0x6E603C

forma_cima:  .word 3, 0, 1024, 2048
forma_baixo: .word 3, 0, -1024, -2048
forma_mira:  .word 4, 0, 4, 1024, 1028

.align 2
bg_buf: .space 45056
corais: .word spr_coral_alga, 2, 180, spr_coral_galho, 9, 180, spr_coral_tubos, 27, 180, spr_coral_cerebro, 44, 181
	.word spr_coral_alga2, 58, 180, spr_coral_cerebro, 150, 181, spr_coral_alga2, 188, 180, spr_coral_leque, 198, 180
	.word spr_coral_tubos, 219, 180, spr_coral_galho, 233, 180, spr_coral_alga, 249, 180, 0

# =====================================================================================
# SPRITES DO AQUA PONG
# =====================================================================================
spr_baiacu: .word 9, 8
	.word 0, 0, 0, 0, 0xF7CE4F, 0, 0, 0, 0
	.word 0, 0xF7CE4F, 0, 0xEE711D, 0xEE711D, 0xEE711D, 0, 0xF7CE4F, 0
	.word 0, 0, 0xEE711D, 0xEE711D, 0xEE711D, 0xEE711D, 0xEE711D, 0, 0
	.word 0xF7CE4F, 0xEE711D, 0xFFFFFF, 0x2A1030, 0xEE711D, 0x2A1030, 0xFFFFFF, 0xEE711D, 0xF7CE4F
	.word 0xF7CE4F, 0xEE711D, 0xEE711D, 0xEE711D, 0xF7CE4F, 0xEE711D, 0xEE711D, 0xEE711D, 0xF7CE4F
	.word 0, 0xF6E9D3, 0xF6E9D3, 0xF6E9D3, 0xF6E9D3, 0xF6E9D3, 0xF6E9D3, 0xF6E9D3, 0
	.word 0, 0, 0xF6E9D3, 0xF6E9D3, 0xF6E9D3, 0xF6E9D3, 0xF6E9D3, 0, 0
	.word 0, 0, 0, 0xF6E9D3, 0xF6E9D3, 0xF6E9D3, 0, 0, 0
spr_agua: .word 9, 8
	.word 0, 0, 0x80E0E0, 0x80E0E0, 0x80E0E0, 0x80E0E0, 0x80E0E0, 0, 0
	.word 0, 0x80E0E0, 0xC8F6F6, 0xC8F6F6, 0x80E0E0, 0x80E0E0, 0x80E0E0, 0x80E0E0, 0
	.word 0x80E0E0, 0x80E0E0, 0x80E0E0, 0x80E0E0, 0x80E0E0, 0x80E0E0, 0x80E0E0, 0x80E0E0, 0x80E0E0
	.word 0x80E0E0, 0xFFFFFF, 0x2A1030, 0x80E0E0, 0x80E0E0, 0x80E0E0, 0x2A1030, 0xFFFFFF, 0x80E0E0
	.word 0x207090, 0x207090, 0x207090, 0x207090, 0x207090, 0x207090, 0x207090, 0x207090, 0x207090
	.word 0, 0x3A8EB0, 0, 0x3A8EB0, 0, 0x3A8EB0, 0, 0x3A8EB0, 0
	.word 0, 0x3A8EB0, 0, 0x3A8EB0, 0, 0x3A8EB0, 0, 0x3A8EB0, 0
	.word 0x3A8EB0, 0, 0, 0x3A8EB0, 0, 0x3A8EB0, 0, 0, 0x3A8EB0
spr_lula: .word 9, 8
	.word 0, 0, 0, 0, 0xF050A0, 0, 0, 0, 0
	.word 0, 0, 0, 0xF050A0, 0xF050A0, 0xF050A0, 0, 0, 0
	.word 0, 0, 0xF050A0, 0xF598C4, 0xF050A0, 0xF050A0, 0xF050A0, 0, 0
	.word 0, 0xF050A0, 0xF050A0, 0xF050A0, 0xF050A0, 0xF050A0, 0xF050A0, 0xF050A0, 0
	.word 0xF050A0, 0xF050A0, 0xF050A0, 0xF050A0, 0xF050A0, 0xF050A0, 0xF050A0, 0xF050A0, 0xF050A0
	.word 0, 0xD02070, 0xFFFFFF, 0x2A1030, 0xD02070, 0x2A1030, 0xFFFFFF, 0xD02070, 0
	.word 0, 0xD02070, 0xD02070, 0xD02070, 0xD02070, 0xD02070, 0xD02070, 0xD02070, 0
	.word 0xD02070, 0, 0xD02070, 0, 0xD02070, 0, 0xD02070, 0, 0xD02070
spr_bolha: .word 9, 9
	.word 0, 0, 0x272F38, 0x272F38, 0x272F38, 0x272F38, 0x272F38, 0, 0
	.word 0, 0x272F38, 0x2FC3E9, 0x2FC3E9, 0x2FC3E9, 0x2FC3E9, 0x2FC3E9, 0x272F38, 0
	.word 0x272F38, 0x55F3EE, 0xFFFFFF, 0x55F3EE, 0x55F3EE, 0x55F3EE, 0x2FC3E9, 0x1581E4, 0x272F38
	.word 0x272F38, 0xFFFFFF, 0x55F3EE, 0x55F3EE, 0x55F3EE, 0x55F3EE, 0x55F3EE, 0x2FC3E9, 0x272F38
	.word 0x272F38, 0x29A4E7, 0x55F3EE, 0x55F3EE, 0x55F3EE, 0x55F3EE, 0xC1F3FB, 0x29A4E7, 0x272F38
	.word 0x272F38, 0x29A4E7, 0x29A4E7, 0x55F3EE, 0x29A4E7, 0xC1F3FB, 0x29A4E7, 0x29A4E7, 0x272F38
	.word 0x272F38, 0x1581E4, 0x29A4E7, 0xC1F3FB, 0x29A4E7, 0x29A4E7, 0x29A4E7, 0x1581E4, 0x272F38
	.word 0, 0x272F38, 0x11358A, 0x1581E4, 0xC1F3FB, 0x1581E4, 0x11358A, 0x272F38, 0
	.word 0, 0, 0x272F38, 0x272F38, 0x272F38, 0x272F38, 0x272F38, 0, 0
spr_coelho: .word 16, 16
	.word 0, 0, 0, 0, 0x7ADDE3, 0x7ADDE3, 0x7ADDE3, 0x7ADDE3, 0x7ADDE3, 0, 0, 0, 0, 0, 0, 0
	.word 0, 0, 0x7ADDE3, 0x7ADDE3, 0x42B9BF, 0x42B9BF, 0x42B9BF, 0x42B9BF, 0x42B9BF, 0x7ADDE3, 0x7ADDE3, 0, 0, 0, 0, 0
	.word 0, 0x7ADDE3, 0x42B9BF, 0x4A8A93, 0x4A8A93, 0x4A8A93, 0x42B9BF, 0x4A8A93, 0x4A8A93, 0x4A8A93, 0xEFFDFE, 0x7ADDE3, 0, 0, 0, 0
	.word 0x7ADDE3, 0x42B9BF, 0xEFFDFE, 0x4A8A93, 0xC8B8CA, 0x4A8A93, 0x42B9BF, 0x4A8A93, 0xC8B8CA, 0x4A8A93, 0x42B9BF, 0xEFFDFE, 0x7ADDE3, 0, 0, 0
	.word 0x7ADDE3, 0x42B9BF, 0x42B9BF, 0x4A8A93, 0xC8B8CA, 0x4A8A93, 0x42B9BF, 0x4A8A93, 0xC8B8CA, 0x4A8A93, 0x42B9BF, 0x42B9BF, 0x7ADDE3, 0, 0, 0
	.word 0x7ADDE3, 0x42B9BF, 0x42B9BF, 0x4A8A93, 0xC8B8CA, 0x4A8A93, 0x42B9BF, 0x4A8A93, 0xC8B8CA, 0x4A8A93, 0x42B9BF, 0x42B9BF, 0x7ADDE3, 0, 0, 0
	.word 0x7ADDE3, 0x42B9BF, 0x42B9BF, 0x4A8A93, 0xBFF3EF, 0x4A8A93, 0x42B9BF, 0x4A8A93, 0xBFF3EF, 0x4A8A93, 0x42B9BF, 0x42B9BF, 0x7ADDE3, 0, 0, 0
	.word 0x7ADDE3, 0x42B9BF, 0x4A8A93, 0x4A8A93, 0x4A8A93, 0x4A8A93, 0x4A8A93, 0x4A8A93, 0x4A8A93, 0x4A8A93, 0x4A8A93, 0x42B9BF, 0x7ADDE3, 0, 0, 0
	.word 0x7ADDE3, 0x42B9BF, 0x4A8A93, 0xBFF3EF, 0xBFF3EF, 0xBFF3EF, 0xBFF3EF, 0xBFF3EF, 0xBFF3EF, 0xBFF3EF, 0x4A8A93, 0x42B9BF, 0x7ADDE3, 0, 0x9C9FAE, 0
	.word 0x7ADDE3, 0x42B9BF, 0x4A8A93, 0xBFF3EF, 0x3A6E78, 0xBFF3EF, 0xBFF3EF, 0xBFF3EF, 0x3A6E78, 0xBFF3EF, 0x4A8A93, 0x42B9BF, 0x7ADDE3, 0x9C9FAE, 0x4F5567, 0x9C9FAE
	.word 0, 0x7ADDE3, 0x4A8A93, 0xBFF3EF, 0xBFF3EF, 0xBFF3EF, 0xC9A2BE, 0xBFF3EF, 0xBFF3EF, 0xBFF3EF, 0x4A8A93, 0x7ADDE3, 0, 0, 0x4F5567, 0
	.word 0, 0x7ADDE3, 0x7ADDE3, 0xBFF3EF, 0xBFF3EF, 0xBFF3EF, 0xBFF3EF, 0xBFF3EF, 0xBFF3EF, 0xBFF3EF, 0x7ADDE3, 0x7ADDE3, 0, 0, 0x4F5567, 0
	.word 0, 0, 0x2E2E2E, 0xF2EDE7, 0xBFF3EF, 0xBFF3EF, 0xBFF3EF, 0xBFF3EF, 0xBFF3EF, 0xF2EDE7, 0x2E2E2E, 0xF2EDE7, 0xF2EDE7, 0xF2EDE7, 0x4F5567, 0
	.word 0, 0, 0x2E2E2E, 0xF2EDE7, 0xF2EDE7, 0xF2EDE7, 0xF2EDE7, 0xF2EDE7, 0xF2EDE7, 0xF2EDE7, 0x2E2E2E, 0, 0, 0xF2EDE7, 0x4F5567, 0
	.word 0, 0, 0x2E2E2E, 0xF2EDE7, 0xF2EDE7, 0xF2EDE7, 0xF2EDE7, 0xF2EDE7, 0xF2EDE7, 0xF2EDE7, 0x2E2E2E, 0, 0, 0, 0x4F5567, 0
	.word 0, 0, 0x2E2E2E, 0x2E2E2E, 0x2E2E2E, 0x2E2E2E, 0x2E2E2E, 0x2E2E2E, 0x2E2E2E, 0x2E2E2E, 0x2E2E2E, 0, 0, 0, 0, 0
spr_estrela: .word 9, 9
	.word 0, 0, 0, 0, 0x1A1A1A, 0, 0, 0, 0
	.word 0, 0, 0, 0x1A1A1A, 0xFF7A93, 0x1A1A1A, 0, 0, 0
	.word 0, 0x1A1A1A, 0x1A1A1A, 0xFF7A93, 0xFF7A93, 0xFF7A93, 0x1A1A1A, 0x1A1A1A, 0
	.word 0x1A1A1A, 0xFF7A93, 0xFF7A93, 0xFF7A93, 0xFF7A93, 0xFF7A93, 0xFF7A93, 0xE0587A, 0x1A1A1A
	.word 0, 0x1A1A1A, 0xFF7A93, 0xFFB3C3, 0xFF7A93, 0xFFB3C3, 0xFF7A93, 0x1A1A1A, 0
	.word 0, 0, 0x1A1A1A, 0xFF7A93, 0xFF7A93, 0xE0587A, 0x1A1A1A, 0, 0
	.word 0, 0x1A1A1A, 0xE0587A, 0xFF7A93, 0x1A1A1A, 0xFF7A93, 0xE0587A, 0x1A1A1A, 0
	.word 0, 0x1A1A1A, 0xE0587A, 0x1A1A1A, 0, 0x1A1A1A, 0xE0587A, 0x1A1A1A, 0
	.word 0, 0, 0x1A1A1A, 0, 0, 0, 0x1A1A1A, 0, 0
spr_bolha_vida: .word 9, 9
	.word 0, 0, 0x5CFF9C, 0x5CFF9C, 0x5CFF9C, 0x5CFF9C, 0x5CFF9C, 0, 0
	.word 0, 0xFFFFFF, 0, 0, 0, 0, 0, 0x5CFF9C, 0
	.word 0x5CFF9C, 0, 0, 0, 0, 0, 0, 0, 0x5CFF9C
	.word 0x5CFF9C, 0, 0, 0xFF4F7B, 0, 0xFF4F7B, 0, 0, 0x5CFF9C
	.word 0x5CFF9C, 0, 0xFF4F7B, 0xFF4F7B, 0xFF4F7B, 0xFF4F7B, 0xFF4F7B, 0, 0x5CFF9C
	.word 0x5CFF9C, 0, 0, 0xFF4F7B, 0xFF4F7B, 0xFF4F7B, 0, 0, 0x5CFF9C
	.word 0x5CFF9C, 0, 0, 0, 0xFF4F7B, 0, 0, 0, 0x5CFF9C
	.word 0, 0x5CFF9C, 0, 0, 0, 0, 0, 0x5CFF9C, 0
	.word 0, 0, 0x5CFF9C, 0x5CFF9C, 0x5CFF9C, 0x5CFF9C, 0x5CFF9C, 0, 0
spr_coral_galho: .word 17, 30
	.word 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
	.word 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
	.word 0, 0, 0, 0, 0, 0, 0, 0xFF9DB0, 0xFF9DB0, 0, 0, 0, 0, 0, 0, 0, 0
	.word 0, 0, 0, 0, 0, 0, 0, 0xFF9DB0, 0xFF9DB0, 0, 0xFF9DB0, 0xFF9DB0, 0, 0, 0, 0, 0
	.word 0, 0, 0, 0, 0, 0, 0, 0xE8506E, 0xC23A58, 0, 0xFF9DB0, 0xFF9DB0, 0, 0, 0, 0, 0
	.word 0, 0, 0xFF9DB0, 0xFF9DB0, 0, 0, 0, 0xE8506E, 0xC23A58, 0, 0xE8506E, 0xFF9DB0, 0xFF9DB0, 0, 0, 0, 0
	.word 0, 0, 0xFF9DB0, 0xFF9DB0, 0, 0, 0xFF9DB0, 0xFF9DB0, 0xE8506E, 0xE8506E, 0xC23A58, 0xFF9DB0, 0xFF9DB0, 0, 0, 0, 0
	.word 0, 0, 0xE8506E, 0xC23A58, 0, 0, 0xFF9DB0, 0xFF9DB0, 0xE8506E, 0xE8506E, 0xC23A58, 0xE8506E, 0xC23A58, 0, 0, 0xFF9DB0, 0xFF9DB0
	.word 0, 0, 0xE8506E, 0xC23A58, 0, 0, 0xE8506E, 0xC23A58, 0xFF9DB0, 0xFF9DB0, 0, 0, 0xE8506E, 0xC23A58, 0, 0xFF9DB0, 0xFF9DB0
	.word 0, 0, 0xE8506E, 0xC23A58, 0, 0xE8506E, 0xC23A58, 0, 0xFF9DB0, 0xFF9DB0, 0, 0, 0xE8506E, 0xC23A58, 0, 0xE8506E, 0xC23A58
	.word 0, 0, 0, 0xE8506E, 0xE8506E, 0xC23A58, 0, 0, 0xE8506E, 0xC23A58, 0, 0, 0xE8506E, 0xC23A58, 0xE8506E, 0xC23A58, 0
	.word 0, 0, 0, 0xE8506E, 0xE8506E, 0xC23A58, 0, 0, 0xE8506E, 0xC23A58, 0, 0, 0xE8506E, 0xC23A58, 0xE8506E, 0xC23A58, 0
	.word 0, 0, 0, 0xFF9DB0, 0xFF9DB0, 0xC23A58, 0, 0, 0xE8506E, 0xC23A58, 0, 0, 0xE8506E, 0xC23A58, 0xE8506E, 0xC23A58, 0
	.word 0, 0, 0, 0xFF9DB0, 0xFF9DB0, 0, 0, 0, 0xE8506E, 0xC23A58, 0, 0, 0, 0xFF9DB0, 0xFF9DB0, 0, 0
	.word 0, 0, 0, 0, 0xE8506E, 0xC23A58, 0, 0, 0xE8506E, 0xC23A58, 0, 0, 0, 0xFF9DB0, 0xFF9DB0, 0, 0
	.word 0, 0, 0, 0, 0xE8506E, 0xC23A58, 0, 0, 0xE8506E, 0xC23A58, 0, 0, 0xE8506E, 0xC23A58, 0, 0, 0
	.word 0, 0, 0, 0, 0, 0xE8506E, 0xC23A58, 0, 0xE8506E, 0xC23A58, 0, 0, 0xE8506E, 0xC23A58, 0, 0, 0
	.word 0, 0, 0, 0, 0, 0, 0xE8506E, 0xC23A58, 0xE8506E, 0xC23A58, 0, 0xE8506E, 0xC23A58, 0, 0, 0, 0
	.word 0, 0, 0, 0, 0, 0, 0xE8506E, 0xC23A58, 0xE8506E, 0xC23A58, 0xE8506E, 0xC23A58, 0, 0, 0, 0, 0
	.word 0, 0, 0, 0, 0, 0, 0, 0xE8506E, 0xC23A58, 0xE8506E, 0xC23A58, 0, 0, 0, 0, 0, 0
	.word 0, 0, 0, 0, 0, 0, 0, 0xE8506E, 0xFF9DB0, 0xFF9DB0, 0xC23A58, 0, 0, 0, 0, 0, 0
	.word 0, 0, 0, 0, 0, 0, 0, 0, 0xFF9DB0, 0xFF9DB0, 0, 0, 0, 0, 0, 0, 0
	.word 0, 0, 0, 0, 0, 0, 0, 0, 0xE8506E, 0xC23A58, 0, 0, 0, 0, 0, 0, 0
	.word 0, 0, 0, 0, 0, 0, 0, 0, 0xE8506E, 0xC23A58, 0, 0, 0, 0, 0, 0, 0
	.word 0, 0, 0, 0, 0, 0, 0, 0, 0xE8506E, 0xC23A58, 0, 0, 0, 0, 0, 0, 0
	.word 0, 0, 0, 0, 0, 0, 0, 0, 0xE8506E, 0xC23A58, 0, 0, 0, 0, 0, 0, 0
	.word 0, 0, 0, 0, 0, 0, 0, 0, 0xE8506E, 0xC23A58, 0, 0, 0, 0, 0, 0, 0
	.word 0, 0, 0, 0, 0, 0, 0, 0, 0xE8506E, 0xC23A58, 0, 0, 0, 0, 0, 0, 0
	.word 0, 0, 0, 0, 0, 0, 0, 0, 0xE8506E, 0xC23A58, 0, 0, 0, 0, 0, 0, 0
	.word 0, 0, 0, 0, 0, 0, 0, 0, 0xE8506E, 0xC23A58, 0, 0, 0, 0, 0, 0, 0
spr_coral_leque: .word 21, 22
	.word 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
	.word 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0xB98AF2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
	.word 0, 0, 0, 0, 0, 0, 0, 0xB98AF2, 0xB98AF2, 0xB98AF2, 0xB98AF2, 0xB98AF2, 0xB98AF2, 0xB98AF2, 0, 0, 0, 0, 0, 0, 0
	.word 0, 0, 0, 0, 0, 0, 0xB98AF2, 0xB98AF2, 0xB98AF2, 0x8A55D6, 0x8A55D6, 0x8A55D6, 0xB98AF2, 0xB98AF2, 0xB98AF2, 0, 0, 0, 0, 0, 0
	.word 0, 0, 0, 0, 0, 0xB98AF2, 0xB98AF2, 0x6A3FB0, 0x6A3FB0, 0x8A55D6, 0x8A55D6, 0x8A55D6, 0x6A3FB0, 0x6A3FB0, 0xB98AF2, 0xB98AF2, 0, 0, 0, 0, 0
	.word 0, 0, 0, 0, 0xB98AF2, 0xB98AF2, 0x8A55D6, 0x6A3FB0, 0x6A3FB0, 0x8A55D6, 0x8A55D6, 0x8A55D6, 0x6A3FB0, 0x6A3FB0, 0x8A55D6, 0xB98AF2, 0xB98AF2, 0, 0, 0, 0
	.word 0, 0, 0, 0xB98AF2, 0xB98AF2, 0x8A55D6, 0x8A55D6, 0x6A3FB0, 0x6A3FB0, 0x8A55D6, 0x8A55D6, 0x8A55D6, 0x6A3FB0, 0x6A3FB0, 0x8A55D6, 0x8A55D6, 0xB98AF2, 0xB98AF2, 0, 0, 0
	.word 0, 0, 0, 0xB98AF2, 0x8A55D6, 0x8A55D6, 0x8A55D6, 0x8A55D6, 0x6A3FB0, 0x6A3FB0, 0x6A3FB0, 0x6A3FB0, 0x6A3FB0, 0x8A55D6, 0x8A55D6, 0x8A55D6, 0x8A55D6, 0xB98AF2, 0, 0, 0
	.word 0, 0, 0xB98AF2, 0x6A3FB0, 0x6A3FB0, 0x8A55D6, 0x8A55D6, 0x6A3FB0, 0x6A3FB0, 0x6A3FB0, 0x6A3FB0, 0x6A3FB0, 0x6A3FB0, 0x6A3FB0, 0x8A55D6, 0x8A55D6, 0x6A3FB0, 0x6A3FB0, 0xB98AF2, 0, 0
	.word 0, 0, 0xB98AF2, 0x8A55D6, 0x6A3FB0, 0x8A55D6, 0x6A3FB0, 0x6A3FB0, 0x6A3FB0, 0x8A55D6, 0x8A55D6, 0x8A55D6, 0x6A3FB0, 0x6A3FB0, 0x6A3FB0, 0x8A55D6, 0x6A3FB0, 0x8A55D6, 0xB98AF2, 0, 0
	.word 0, 0xB98AF2, 0xB98AF2, 0x8A55D6, 0x6A3FB0, 0x6A3FB0, 0x6A3FB0, 0x8A55D6, 0x6A3FB0, 0x8A55D6, 0x8A55D6, 0x8A55D6, 0x6A3FB0, 0x8A55D6, 0x6A3FB0, 0x6A3FB0, 0x6A3FB0, 0x8A55D6, 0xB98AF2, 0xB98AF2, 0
	.word 0, 0xB98AF2, 0x8A55D6, 0x8A55D6, 0x8A55D6, 0x6A3FB0, 0x8A55D6, 0x8A55D6, 0x8A55D6, 0x6A3FB0, 0x8A55D6, 0x6A3FB0, 0x8A55D6, 0x8A55D6, 0x8A55D6, 0x6A3FB0, 0x8A55D6, 0x8A55D6, 0x8A55D6, 0xB98AF2, 0
	.word 0, 0xB98AF2, 0x6A3FB0, 0x8A55D6, 0x8A55D6, 0x6A3FB0, 0x6A3FB0, 0x8A55D6, 0x8A55D6, 0x6A3FB0, 0x6A3FB0, 0x6A3FB0, 0x8A55D6, 0x8A55D6, 0x6A3FB0, 0x6A3FB0, 0x8A55D6, 0x8A55D6, 0x6A3FB0, 0xB98AF2, 0
	.word 0, 0xB98AF2, 0x6A3FB0, 0x6A3FB0, 0x6A3FB0, 0x8A55D6, 0x8A55D6, 0x6A3FB0, 0x6A3FB0, 0x6A3FB0, 0x6A3FB0, 0x6A3FB0, 0x6A3FB0, 0x6A3FB0, 0x8A55D6, 0x8A55D6, 0x6A3FB0, 0x6A3FB0, 0x6A3FB0, 0xB98AF2, 0
	.word 0xB98AF2, 0x8A55D6, 0x8A55D6, 0x8A55D6, 0x6A3FB0, 0x8A55D6, 0x8A55D6, 0x6A3FB0, 0x6A3FB0, 0x6A3FB0, 0x8A55D6, 0x6A3FB0, 0x6A3FB0, 0x6A3FB0, 0x8A55D6, 0x8A55D6, 0x6A3FB0, 0x8A55D6, 0x8A55D6, 0x8A55D6, 0xB98AF2
	.word 0xB98AF2, 0x8A55D6, 0x8A55D6, 0x8A55D6, 0x6A3FB0, 0x6A3FB0, 0x6A3FB0, 0x6A3FB0, 0x6A3FB0, 0x8A55D6, 0x8A55D6, 0x8A55D6, 0x6A3FB0, 0x6A3FB0, 0x6A3FB0, 0x6A3FB0, 0x6A3FB0, 0x8A55D6, 0x8A55D6, 0x8A55D6, 0xB98AF2
	.word 0xB98AF2, 0x6A3FB0, 0x6A3FB0, 0x8A55D6, 0x6A3FB0, 0x8A55D6, 0x8A55D6, 0x6A3FB0, 0x8A55D6, 0x8A55D6, 0x8A55D6, 0x8A55D6, 0x8A55D6, 0x6A3FB0, 0x8A55D6, 0x8A55D6, 0x6A3FB0, 0x8A55D6, 0x6A3FB0, 0x6A3FB0, 0xB98AF2
	.word 0xB98AF2, 0x8A55D6, 0x8A55D6, 0x6A3FB0, 0x6A3FB0, 0x6A3FB0, 0x6A3FB0, 0x6A3FB0, 0x8A55D6, 0x8A55D6, 0x8A55D6, 0x8A55D6, 0x8A55D6, 0x6A3FB0, 0x6A3FB0, 0x6A3FB0, 0x6A3FB0, 0x6A3FB0, 0x8A55D6, 0x8A55D6, 0xB98AF2
	.word 0xB98AF2, 0x8A55D6, 0x8A55D6, 0x8A55D6, 0x6A3FB0, 0x8A55D6, 0x8A55D6, 0x6A3FB0, 0x8A55D6, 0x8A55D6, 0x8A55D6, 0x8A55D6, 0x8A55D6, 0x6A3FB0, 0x8A55D6, 0x8A55D6, 0x6A3FB0, 0x8A55D6, 0x8A55D6, 0x8A55D6, 0xB98AF2
	.word 0, 0, 0, 0, 0, 0, 0, 0, 0, 0x8A55D6, 0x6A3FB0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
	.word 0, 0, 0, 0, 0, 0, 0, 0, 0, 0x8A55D6, 0x6A3FB0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
	.word 0, 0, 0, 0, 0, 0, 0, 0, 0, 0x8A55D6, 0x6A3FB0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
spr_coral_tubos: .word 13, 17
	.word 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
	.word 0, 0, 0, 0, 0xFFC27A, 0x6B3010, 0xFFC27A, 0, 0, 0, 0, 0, 0
	.word 0, 0, 0, 0, 0xD0702A, 0xF0913A, 0xF0913A, 0, 0, 0, 0, 0, 0
	.word 0, 0, 0, 0, 0xD0702A, 0xF0913A, 0xF0913A, 0, 0, 0, 0, 0, 0
	.word 0, 0, 0, 0, 0xD0702A, 0xF0913A, 0xF0913A, 0, 0, 0, 0, 0, 0
	.word 0, 0, 0, 0, 0xD0702A, 0xF0913A, 0xF0913A, 0, 0xFFC27A, 0x6B3010, 0xFFC27A, 0, 0
	.word 0, 0, 0, 0, 0xD0702A, 0xF0913A, 0xF0913A, 0, 0xD0702A, 0xF0913A, 0xF0913A, 0, 0
	.word 0xFFC27A, 0x6B3010, 0xFFC27A, 0, 0xD0702A, 0xF0913A, 0xF0913A, 0, 0xD0702A, 0xF0913A, 0xF0913A, 0, 0
	.word 0xD0702A, 0xF0913A, 0xF0913A, 0, 0xD0702A, 0xF0913A, 0xF0913A, 0, 0xD0702A, 0xF0913A, 0xF0913A, 0, 0
	.word 0xD0702A, 0xF0913A, 0xF0913A, 0, 0xD0702A, 0xF0913A, 0xF0913A, 0, 0xD0702A, 0xF0913A, 0xF0913A, 0, 0
	.word 0xD0702A, 0xF0913A, 0xF0913A, 0, 0xD0702A, 0xF0913A, 0xF0913A, 0, 0xD0702A, 0xF0913A, 0xF0913A, 0xFFC27A, 0xFFC27A
	.word 0xD0702A, 0xF0913A, 0xF0913A, 0, 0xD0702A, 0xF0913A, 0xF0913A, 0, 0xD0702A, 0xF0913A, 0xF0913A, 0xD0702A, 0xF0913A
	.word 0xD0702A, 0xF0913A, 0xF0913A, 0, 0xD0702A, 0xF0913A, 0xF0913A, 0, 0xD0702A, 0xF0913A, 0xF0913A, 0xD0702A, 0xF0913A
	.word 0xD0702A, 0xF0913A, 0xF0913A, 0, 0xD0702A, 0xF0913A, 0xF0913A, 0, 0xD0702A, 0xF0913A, 0xF0913A, 0xD0702A, 0xF0913A
	.word 0xD0702A, 0xF0913A, 0xF0913A, 0, 0xD0702A, 0xF0913A, 0xF0913A, 0, 0xD0702A, 0xF0913A, 0xF0913A, 0xD0702A, 0xF0913A
	.word 0xD0702A, 0xF0913A, 0xF0913A, 0, 0xD0702A, 0xF0913A, 0xF0913A, 0, 0xD0702A, 0xF0913A, 0xF0913A, 0xD0702A, 0xF0913A
	.word 0xD0702A, 0xF0913A, 0xF0913A, 0, 0xD0702A, 0xF0913A, 0xF0913A, 0, 0xD0702A, 0xF0913A, 0xF0913A, 0xD0702A, 0xF0913A
spr_coral_alga: .word 7, 34
	.word 0, 0, 0, 0, 0x2E9E5B, 0x5CCB7A, 0
	.word 0, 0x2E9E5B, 0, 0, 0x2E9E5B, 0x5CCB7A, 0
	.word 0, 0, 0x2E9E5B, 0x2E9E5B, 0x5CCB7A, 0, 0
	.word 0, 0, 0, 0x2E9E5B, 0x5CCB7A, 0, 0
	.word 0, 0, 0x2E9E5B, 0x5CCB7A, 0, 0x5CCB7A, 0
	.word 0, 0, 0x2E9E5B, 0x5CCB7A, 0x5CCB7A, 0, 0
	.word 0, 0, 0x2E9E5B, 0x5CCB7A, 0, 0, 0
	.word 0, 0, 0x2E9E5B, 0x5CCB7A, 0, 0, 0
	.word 0x2E9E5B, 0x2E9E5B, 0x5CCB7A, 0, 0, 0, 0
	.word 0, 0x2E9E5B, 0x5CCB7A, 0, 0, 0, 0
	.word 0, 0x2E9E5B, 0x5CCB7A, 0, 0x5CCB7A, 0, 0
	.word 0, 0x2E9E5B, 0x5CCB7A, 0x5CCB7A, 0, 0, 0
	.word 0, 0x2E9E5B, 0x5CCB7A, 0, 0, 0, 0
	.word 0x2E9E5B, 0x2E9E5B, 0x5CCB7A, 0, 0, 0, 0
	.word 0, 0x2E9E5B, 0x2E9E5B, 0x5CCB7A, 0, 0, 0
	.word 0, 0, 0x2E9E5B, 0x5CCB7A, 0, 0, 0
	.word 0, 0, 0x2E9E5B, 0x5CCB7A, 0, 0, 0x5CCB7A
	.word 0, 0, 0, 0x2E9E5B, 0x5CCB7A, 0x5CCB7A, 0
	.word 0, 0, 0, 0x2E9E5B, 0x5CCB7A, 0, 0
	.word 0, 0, 0x2E9E5B, 0x2E9E5B, 0x5CCB7A, 0, 0
	.word 0, 0, 0, 0x2E9E5B, 0x2E9E5B, 0x5CCB7A, 0
	.word 0, 0, 0, 0, 0x2E9E5B, 0x5CCB7A, 0
	.word 0, 0, 0, 0, 0x2E9E5B, 0x5CCB7A, 0
	.word 0, 0, 0, 0, 0x2E9E5B, 0x5CCB7A, 0x5CCB7A
	.word 0, 0, 0, 0, 0, 0x2E9E5B, 0x5CCB7A
	.word 0, 0, 0, 0x2E9E5B, 0, 0x2E9E5B, 0x5CCB7A
	.word 0, 0, 0, 0, 0x2E9E5B, 0x2E9E5B, 0x5CCB7A
	.word 0, 0, 0, 0, 0, 0x2E9E5B, 0x5CCB7A
	.word 0, 0, 0, 0, 0, 0x2E9E5B, 0x5CCB7A
	.word 0, 0, 0, 0, 0, 0x2E9E5B, 0x5CCB7A
	.word 0, 0, 0, 0, 0x2E9E5B, 0x5CCB7A, 0
	.word 0, 0, 0x2E9E5B, 0, 0x2E9E5B, 0x5CCB7A, 0
	.word 0, 0, 0, 0x2E9E5B, 0x2E9E5B, 0x5CCB7A, 0
	.word 0, 0, 0, 0x2E9E5B, 0x5CCB7A, 0, 0
spr_coral_alga2: .word 7, 26
	.word 0, 0, 0, 0, 0x2E9E5B, 0x5CCB7A, 0
	.word 0, 0x2E9E5B, 0, 0, 0x2E9E5B, 0x5CCB7A, 0
	.word 0, 0, 0x2E9E5B, 0x2E9E5B, 0x5CCB7A, 0, 0
	.word 0, 0, 0, 0x2E9E5B, 0x5CCB7A, 0, 0
	.word 0, 0, 0, 0x2E9E5B, 0x5CCB7A, 0x5CCB7A, 0
	.word 0, 0, 0x2E9E5B, 0x5CCB7A, 0x5CCB7A, 0, 0
	.word 0, 0, 0x2E9E5B, 0x5CCB7A, 0, 0, 0
	.word 0x2E9E5B, 0, 0x2E9E5B, 0x5CCB7A, 0, 0, 0
	.word 0, 0x2E9E5B, 0x2E9E5B, 0x5CCB7A, 0, 0, 0
	.word 0, 0x2E9E5B, 0x5CCB7A, 0, 0, 0, 0
	.word 0, 0x2E9E5B, 0x5CCB7A, 0, 0x5CCB7A, 0, 0
	.word 0, 0x2E9E5B, 0x5CCB7A, 0x5CCB7A, 0, 0, 0
	.word 0, 0x2E9E5B, 0x5CCB7A, 0, 0, 0, 0
	.word 0x2E9E5B, 0x2E9E5B, 0x5CCB7A, 0, 0, 0, 0
	.word 0, 0x2E9E5B, 0x2E9E5B, 0x5CCB7A, 0, 0, 0
	.word 0, 0, 0x2E9E5B, 0x5CCB7A, 0, 0, 0
	.word 0, 0, 0x2E9E5B, 0x5CCB7A, 0, 0x5CCB7A, 0
	.word 0, 0, 0x2E9E5B, 0x5CCB7A, 0x5CCB7A, 0, 0
	.word 0, 0, 0, 0x2E9E5B, 0x5CCB7A, 0, 0
	.word 0, 0x2E9E5B, 0, 0x2E9E5B, 0x5CCB7A, 0, 0
	.word 0, 0, 0x2E9E5B, 0x2E9E5B, 0x5CCB7A, 0, 0
	.word 0, 0, 0, 0, 0x2E9E5B, 0x5CCB7A, 0
	.word 0, 0, 0, 0, 0x2E9E5B, 0x5CCB7A, 0
	.word 0, 0, 0, 0, 0x2E9E5B, 0x5CCB7A, 0x5CCB7A
	.word 0, 0, 0, 0, 0, 0x2E9E5B, 0x5CCB7A
	.word 0, 0, 0, 0, 0, 0x2E9E5B, 0x5CCB7A
spr_coral_cerebro: .word 11, 6
	.word 0, 0, 0, 0xC9C24E, 0x9A9430, 0xC9C24E, 0xC9C24E, 0xC9C24E, 0, 0, 0
	.word 0, 0, 0x9A9430, 0xC9C24E, 0xC9C24E, 0xC9C24E, 0x9A9430, 0xC9C24E, 0xC9C24E, 0, 0
	.word 0, 0xC9C24E, 0xC9C24E, 0xC9C24E, 0x9A9430, 0xC9C24E, 0xC9C24E, 0xC9C24E, 0x9A9430, 0xC9C24E, 0
	.word 0, 0xC9C24E, 0x9A9430, 0xC9C24E, 0xC9C24E, 0xC9C24E, 0x9A9430, 0xC9C24E, 0xC9C24E, 0xC9C24E, 0
	.word 0x9A9430, 0xC9C24E, 0xC9C24E, 0xC9C24E, 0x9A9430, 0xC9C24E, 0xC9C24E, 0xC9C24E, 0x9A9430, 0xC9C24E, 0xC9C24E
	.word 0xC9C24E, 0xC9C24E, 0x9A9430, 0xC9C24E, 0xC9C24E, 0xC9C24E, 0x9A9430, 0xC9C24E, 0xC9C24E, 0xC9C24E, 0x9A9430

# =====================================================================================
# DADOS DOS MENUS (fonte e textos)
# =====================================================================================
font_letras: .word 0x1E8FA10, 0x0E8C62E, 0x11CD671, 0x0F84E2E, 0x118D771, 0x1E8FA51, 0x108421F, 0x1E8C63E, 0x0E8FE31, 0x1151084, 0x1F87A1F, 0x0F8383E, 0x0F8420F, 0x118C62E, 0x11DD631, 0x1F2109F, 0x1F21084, 0x118C544, 0x1E8FA3E, 0x1F87A10, 0x118FE31, 0x1151151, 0x0E8D64D, 0x0000000, 0x0710A4C
derrota_sel:   .word 0
fim_tipo:      .word 0
txt_pong:      .byte 0, 1, 2, 3, -1
txt_world:     .byte 4, 1, 5, 6, 7, -1
txt_play:      .byte 0, 6, 8, 9, -1
txt_espaco:    .byte 10, 11, 0, 8, 12, 1, -1
txt_pausa:     .byte 0, 8, 13, 11, 8, -1
txt_resume:    .byte 5, 10, 11, 13, 14, 10, -1
txt_reiniciar: .byte 5, 10, 15, 2, 15, 12, 15, 8, 5, -1
txt_ws:        .byte 4, 11, -1
txt_derrota:   .byte 7, 10, 5, 5, 1, 16, 8, -1
txt_vitoria:   .byte 17, 15, 16, 1, 5, 15, 8, -1
txt_menu_ini:  .byte 14, 10, 2, 13, -1
.align 2
pausa_buf: .space 41344
.align 2

# =====================================================================================
# DADOS DO MENU DE OPÇÕES, ESCOLHA DE MODO E GUARDA-ROUPA
# =====================================================================================
memoria_ok: .word 0
modo_atual: .word 0
skin_atual: .word 0
skin_tab: .word spr_coelho_simples, spr_coelho_gravata, spr_coelho_coroa, spr_coelho_faixa, spr_coelho_bolha
skin_nomes: .word txt_simples, txt_gravata, txt_coroa, txt_faixa, txt_bolha
skin_nomes_x: .word 87, 83, 99, 99, 99
gr_sel: .word 0
gr_x: .word 0
mm_sel: .word 0
mm_y: .word 0
mm_nomes: .word txt_bitfall, txt_bbounce, txt_aqua
mm_nomes_x: .word 81, 57, 75
mm_icones: .word spr_meteoro, spr_bola_vermelha, spr_bolha
mm_desc: .word txt_desc_bf, txt_desc_bb, txt_desc_aqua
mm_desc_x: .word 78, 75, 69
mm_modos: .word MODO_BITFALL, MODO_BOUNCE, MODO_AQUA

# =====================================================================================
# DADOS COMPARTILHADOS: BIT FALL + BUNNY BOUNCE
# =====================================================================================
bx_raq_x: .word 0
bx_raq_w: .word 0
bx_raq_cor: .word 0
bx_dir: .word 0
bx_cor_hud: .word 0
bx_t_quadro: .word 0

# =====================================================================================
# DADOS DO BIT FALL
# =====================================================================================
bf_tiro_end: .space 80
bf_tiro_ativo: .space 80
bf_met_x: .space 32
bf_met_y: .space 32
bf_met_hp: .space 32
bf_met_ativo: .space 32
bf_exp_x: .space 32
bf_exp_y: .space 32
bf_exp_t: .space 32
bf_cd_spawn: .word 0
bf_cd_mov: .word 0
bf_cd_tiro: .word 0
bf_vida: .word 0
bf_vida_desenhada: .word -1
bf_pontos: .word 0
bf_cont_5s: .word 0
bf_cratera_x: .word 0
bf_cor_estrela: .word 0x9C9AF2
bf_cor_estrela_ponta: .word 0x5C5AC8
bf_chao_cor: .word 0x00022C, 0x8370DF, 0x634ECA, 0x2C1A81, 0x1B105A, 0x1B105A, 0x1B105A, 0x1B105A
bf_ceu:
	.word 0x01042A, 0x01042A, 0x01042A, 0x01042A, 0x01042A, 0x01042A, 0x01042A, 0x01042A
	.word 0x01042A, 0x01042A, 0x01042A, 0x01042A, 0x01042A, 0x01042B, 0x01042B, 0x01042B
	.word 0x01042B, 0x01042B, 0x01042B, 0x01042B, 0x01042B, 0x01042B, 0x01042B, 0x01042B
	.word 0x01042B, 0x01052C, 0x01052C, 0x02052C, 0x02052C, 0x02052C, 0x02052C, 0x02052C
	.word 0x02052C, 0x02052C, 0x02052D, 0x02052D, 0x02052D, 0x02052D, 0x02052D, 0x02052D
	.word 0x02052D, 0x02052E, 0x02052E, 0x02052E, 0x02052E, 0x02052E, 0x02052E, 0x02052E
	.word 0x02062F, 0x02062F, 0x02062F, 0x02062F, 0x02062F, 0x02062F, 0x03062F, 0x030630
	.word 0x030630, 0x030630, 0x030630, 0x030630, 0x030630, 0x030631, 0x030631, 0x030631
	.word 0x030631, 0x030631, 0x030732, 0x030732, 0x030732, 0x030732, 0x030732, 0x030733
	.word 0x030733, 0x030733, 0x040733, 0x040733, 0x040733, 0x040734, 0x040734, 0x040734
	.word 0x040734, 0x040734, 0x040835, 0x040835, 0x040835, 0x040835, 0x040836, 0x040836
	.word 0x040836, 0x040836, 0x040836, 0x050837, 0x050837, 0x050837, 0x050837, 0x050938
	.word 0x050938, 0x050938, 0x050938, 0x050938, 0x050939, 0x050939, 0x050939, 0x050939
	.word 0x05093A, 0x05093A, 0x05093A, 0x06093A, 0x060A3B, 0x060A3B, 0x060A3B, 0x060A3B
	.word 0x060A3C, 0x060A3C, 0x060A3C, 0x060A3C, 0x060A3D, 0x060A3D, 0x060A3D, 0x060A3D
	.word 0x060B3E, 0x070B3E, 0x070B3E, 0x070B3E, 0x070B3F, 0x070B3F, 0x070B3F, 0x070B40
	.word 0x070B40, 0x070B40, 0x070B40, 0x070C41, 0x070C41, 0x070C41, 0x080C41, 0x080C42
	.word 0x080C42, 0x080C42, 0x080C43, 0x080C43, 0x080C43, 0x080C43, 0x080D44, 0x080D44
	.word 0x080D44, 0x080D45, 0x080D45, 0x090D45, 0x090D46, 0x090D46, 0x090D46, 0x090D46
	.word 0x090E47, 0x090E47, 0x090E47, 0x090E48, 0x090E48, 0x090E48, 0x090E49, 0x0A0E49
	.word 0x0A0E49, 0x0A0F4A, 0x0A0F4A, 0x0A0F4A, 0x0A0F4A, 0x0A0F4B, 0x0A0F4B, 0x0A0F4B
	.word 0x0A0F4C, 0x0A0F4C, 0x0B0F4C, 0x0B104D, 0x0B104D, 0x0B104D, 0x0B104E, 0x0B104E

# =====================================================================================
# DADOS DO BUNNY BOUNCE
# =====================================================================================
bb_x: .space 28
bb_y: .space 28
bb_dx: .space 28
bb_dy: .space 28
bb_num: .word 0
bb_cont_fase: .word 0
bb_pontos: .word 0
bb_cont_5s: .word 0
bb_hud_desenhado: .word -1
bb_redesenha: .word 0
bb_chao_cor: .word 0x8E6D42, 0xE6CA9B, 0xD9B88B, 0xC9A478, 0xE8C99A, 0xC8A377, 0xE5C99A, 0xCAA579
bb_cor_estrela:
	.word 0xB6977B, 0xA49784, 0xB2A795, 0xB6A996, 0xB28767, 0xB0A593, 0xAF835E, 0xB2AA97
	.word 0xB7AB95, 0xB3A18B, 0xBD8B68, 0xC6956C, 0xB3A892, 0xB8AE9E, 0xD6A07E, 0xB8AE9E
	.word 0xD6A07E
bb_ceu:
	.word 0xE5E3D6, 0xE5E3D6, 0xE5E3D6, 0xE5E3D6, 0xE5E3D6, 0xE5E3D6, 0xE5E3D6, 0xE5E3D6
	.word 0xE5E3D6, 0xE5E3D6, 0xE5E3D6, 0xE5E3D6, 0xE5E3D6, 0xE5E3D6, 0xE5E3D6, 0xE5E3D6
	.word 0xE5E3D6, 0xE5E3D6, 0xE5E3D6, 0xE5E3D6, 0xE5E3D6, 0xE5E3D6, 0xE5E3D6, 0xE5E3D6
	.word 0xE5E3D6, 0xE5E3D6, 0xE5E3D6, 0xE5E3D6, 0xE5E3D6, 0xE5E3D6, 0xE6E2D6, 0xE6E2D6
	.word 0xE6E2D6, 0xE6E2D6, 0xE6E2D6, 0xE6E2D6, 0xE6E2D6, 0xE6E2D6, 0xE6E2D6, 0xE6E2D6
	.word 0xE6E2D6, 0xE7E4D5, 0xE7E4D5, 0xE7E4D5, 0xE7E4D5, 0xE7E4D5, 0xE7E4D5, 0xE7E4D5
	.word 0xE7E4D5, 0xE7E4D5, 0xE7E4D5, 0xE7E4D5, 0xE7E5D8, 0xE7E5D8, 0xE7E5D8, 0xE7E5D8
	.word 0xE8E5D6, 0xE8E5D6, 0xE8E5D6, 0xE8E5D6, 0xE8E5D6, 0xE8E5D6, 0xE8E5D6, 0xE8E5D6
	.word 0xE8E5D6, 0xE8E6D7, 0xE9E6D7, 0xE9E6D7, 0xE9E6D7, 0xEBE8D9, 0xEBE8D9, 0xEBE8D9
	.word 0xEBE8D9, 0xEBE8D9, 0xEBE8D9, 0xEBE8D9, 0xEAE8D9, 0xEBE8D9, 0xEBE8D9, 0xEBE8D9
	.word 0xECE9D8, 0xECE9D8, 0xEBE8D9, 0xECE9D8, 0xECE9D8, 0xECE9D8, 0xECE9D8, 0xECE9D8
	.word 0xECE9D8, 0xECE9DA, 0xECE9DA, 0xECE9DA, 0xECE9DA, 0xECE9DA, 0xECE9DA, 0xECE9DA
	.word 0xEDEAD9, 0xF1EADA, 0xF1EADA, 0xF1EADA, 0xF1EADA, 0xF1EADA, 0xF1EADA, 0xF1EADA
	.word 0xF2E9D8, 0xF1EAD8, 0xF2E9D8, 0xF1EAD8, 0xF2E9D8, 0xF2E9D8, 0xF2E9D8, 0xF2E9D8
	.word 0xF2E9D8, 0xF2E9D8, 0xF1E8D7, 0xF2E9D8, 0xF2E9D8, 0xF2E9D8, 0xF2E9D8, 0xF1EAD8
	.word 0xF2EAD7, 0xF4EBDA, 0xF4ECD9, 0xF4ECD9, 0xF3ECD9, 0xF4ECD9, 0xF4ECD9, 0xF4ECD9
	.word 0xF4ECD9, 0xF3ECDA, 0xF4ECD9, 0xF4ECD9, 0xF4ECD9, 0xF4ECD9, 0xF4ECD9, 0xF4ECD9
	.word 0xF4ECD9, 0xF4ECD9, 0xF7ECD8, 0xF7ECD8, 0xF7ECD6, 0xF7ECD8, 0xF7ECD6, 0xF8EDD7
	.word 0xF7ECD6, 0xF7ECD8, 0xF7ECD6, 0xF7ECD6, 0xF7ECD6, 0xF9ECD9, 0xF9ECD9, 0xFAEED8
	.word 0xF8EDD9, 0xF9EDD7, 0xF9EDD7, 0xF7ECDA, 0xF9ECD9, 0xF9EDD7, 0xF9EEDA, 0xF9EEDA
	.word 0xF9EEDA, 0xF9EED8, 0xF9EDD7, 0xF9EDD7, 0xF9EED8, 0xF9EED8, 0xF9EDD7, 0xF9EED8
	.word 0xF9EED8, 0xF9EED8, 0xF9EDD7, 0xF9EDD7, 0xF9EDD7, 0xF8ECD6, 0xFDEECD, 0xF8EFD2
bb_objetos:
	.word spr_pedra_peq, 66, 171
	.word spr_torii, 84, 163
	.word spr_bonsai, 134, 165
	.word spr_pedra_grande, 183, 164
	.word 0

# =====================================================================================
# ESTRELAS DOS CENÁRIOS (BIT FALL + BUNNY BOUNCE)
# =====================================================================================
estrelas:
	.word 19, 25, 0
	.word 147, 26, 1
	.word 240, 28, 0
	.word 84, 42, 0
	.word 214, 63, 1
	.word 40, 66, 0
	.word 111, 82, 1
	.word 246, 93, 0
	.word 180, 102, 0
	.word 13, 105, 0
	.word 63, 119, 1
	.word 227, 126, 0
	.word 148, 132, 0
	.word 170, 33, 0
	.word 128, 120, 0
	.word 30, 128, 0
	.word 205, 118, 0
	.word -1

# =====================================================================================
# SPRITES DO GUARDA-ROUPA (coelhos usados nos 3 modos)
# =====================================================================================
spr_coelho_simples: .word 17, 17
	.word 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
	.word 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
	.word 0, 0, 0, 0x2B2B2B, 0x2B2B2B, 0x2B2B2B, 0, 0, 0x2B2B2B, 0x2B2B2B, 0x2B2B2B, 0, 0, 0, 0, 0, 0
	.word 0, 0, 0, 0x2B2B2B, 0xF2A0B6, 0x2B2B2B, 0, 0, 0x2B2B2B, 0xF2A0B6, 0x2B2B2B, 0, 0, 0, 0, 0, 0
	.word 0, 0, 0, 0x2B2B2B, 0xF2A0B6, 0x2B2B2B, 0, 0, 0x2B2B2B, 0xF2A0B6, 0x2B2B2B, 0, 0, 0x9CA2AE, 0, 0, 0
	.word 0, 0, 0, 0x2B2B2B, 0xF2A0B6, 0x2B2B2B, 0, 0, 0x2B2B2B, 0xF2A0B6, 0x2B2B2B, 0, 0, 0x4C5564, 0, 0, 0
	.word 0, 0, 0, 0x2B2B2B, 0xF3F0E9, 0x2B2B2B, 0, 0, 0x2B2B2B, 0xF3F0E9, 0x2B2B2B, 0, 0, 0x4C5564, 0, 0, 0
	.word 0, 0, 0, 0x2B2B2B, 0xF3F0E9, 0x2B2B2B, 0, 0, 0x2B2B2B, 0xF3F0E9, 0x2B2B2B, 0, 0, 0x4C5564, 0, 0, 0
	.word 0, 0, 0x2B2B2B, 0x2B2B2B, 0x2B2B2B, 0x2B2B2B, 0x2B2B2B, 0x2B2B2B, 0x2B2B2B, 0x2B2B2B, 0x2B2B2B, 0x2B2B2B, 0, 0x4C5564, 0, 0, 0
	.word 0, 0, 0x2B2B2B, 0xF3F0E9, 0xF3F0E9, 0xF3F0E9, 0xF3F0E9, 0xF3F0E9, 0xF3F0E9, 0xF3F0E9, 0xF3F0E9, 0x2B2B2B, 0, 0x4C5564, 0, 0, 0
	.word 0, 0, 0x2B2B2B, 0xF3F0E9, 0x2B2B2B, 0xF3F0E9, 0xF3F0E9, 0xF3F0E9, 0xF3F0E9, 0x2B2B2B, 0xF3F0E9, 0x2B2B2B, 0, 0x4C5564, 0, 0, 0
	.word 0, 0, 0x2B2B2B, 0xF3F0E9, 0xF3F0E9, 0xF3F0E9, 0xE77090, 0xE77090, 0xF3F0E9, 0xF3F0E9, 0xF3F0E9, 0x2B2B2B, 0x4C5564, 0x9CA2AE, 0x4C5564, 0, 0
	.word 0, 0, 0x2B2B2B, 0x2B2B2B, 0xF3F0E9, 0xF3F0E9, 0xF3F0E9, 0xF3F0E9, 0xF3F0E9, 0xF3F0E9, 0x2B2B2B, 0x2B2B2B, 0x4C5564, 0x9CA2AE, 0x4C5564, 0, 0
	.word 0, 0, 0, 0x2B2B2B, 0xF3F0E9, 0xF3F0E9, 0xF3F0E9, 0xF3F0E9, 0xF3F0E9, 0xF3F0E9, 0x2B2B2B, 0xF3F0E9, 0xF3F0E9, 0x4C5564, 0, 0, 0
	.word 0, 0, 0x2B2B2B, 0xF3F0E9, 0xF3F0E9, 0xF3F0E9, 0xF3F0E9, 0xF3F0E9, 0xF3F0E9, 0xF3F0E9, 0xF3F0E9, 0x2B2B2B, 0, 0x4C5564, 0, 0, 0
	.word 0, 0, 0x2B2B2B, 0xF3F0E9, 0xF3F0E9, 0xF3F0E9, 0xF3F0E9, 0xF3F0E9, 0xF3F0E9, 0xF3F0E9, 0xF3F0E9, 0x2B2B2B, 0, 0, 0, 0, 0
	.word 0, 0, 0x2B2B2B, 0x2B2B2B, 0x2B2B2B, 0x2B2B2B, 0x2B2B2B, 0x2B2B2B, 0x2B2B2B, 0x2B2B2B, 0x2B2B2B, 0x2B2B2B, 0, 0, 0, 0, 0
spr_coelho_gravata: .word 17, 17
	.word 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
	.word 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
	.word 0, 0, 0, 0x242424, 0x242424, 0x242424, 0, 0, 0x242424, 0x242424, 0x242424, 0, 0, 0, 0, 0, 0
	.word 0, 0, 0, 0x242424, 0xEC7CA2, 0x242424, 0, 0, 0x242424, 0xEC7CA2, 0x242424, 0, 0, 0, 0, 0, 0
	.word 0, 0, 0, 0x242424, 0xEC7CA2, 0x242424, 0, 0, 0x242424, 0xEC7CA2, 0x242424, 0, 0, 0x9696A4, 0, 0, 0
	.word 0, 0, 0, 0x242424, 0xEC7CA2, 0x242424, 0, 0, 0x242424, 0xEC7CA2, 0x242424, 0, 0, 0x505460, 0, 0, 0
	.word 0, 0, 0, 0x242424, 0xFDFAF5, 0x242424, 0, 0, 0x242424, 0xFDFAF5, 0x242424, 0, 0, 0x505460, 0, 0, 0
	.word 0, 0, 0, 0x242424, 0xFDFAF5, 0x242424, 0, 0, 0x242424, 0xFDFAF5, 0x242424, 0, 0, 0x505460, 0, 0, 0
	.word 0, 0, 0x242424, 0x242424, 0x242424, 0x242424, 0x242424, 0x242424, 0x242424, 0x242424, 0x242424, 0x242424, 0, 0x505460, 0, 0, 0
	.word 0, 0, 0x242424, 0xFDFAF5, 0xFDFAF5, 0xFDFAF5, 0xFDFAF5, 0xFDFAF5, 0xFDFAF5, 0xFDFAF5, 0xFDFAF5, 0x242424, 0, 0x505460, 0, 0, 0
	.word 0, 0, 0x242424, 0xFDFAF5, 0x100F0D, 0xFDFAF5, 0xFDFAF5, 0xFDFAF5, 0xFDFAF5, 0x100F0D, 0xFDFAF5, 0x242424, 0, 0x505460, 0, 0, 0
	.word 0, 0, 0x242424, 0xFDFAF5, 0xFDFAF5, 0xFDFAF5, 0xEC7CA2, 0xEC7CA2, 0xFDFAF5, 0xFDFAF5, 0xFDFAF5, 0x242424, 0x505460, 0x9696A4, 0x505460, 0, 0
	.word 0, 0, 0x242424, 0x242424, 0xFDFAF5, 0x3F94CD, 0xFDFAF5, 0xFDFAF5, 0x3F94CD, 0xFDFAF5, 0x242424, 0x242424, 0x505460, 0x9696A4, 0x505460, 0, 0
	.word 0, 0, 0, 0x242424, 0xFDFAF5, 0x3F94CD, 0x2864A0, 0x2864A0, 0x3F94CD, 0xFDFAF5, 0x242424, 0xFDFAF5, 0xFDFAF5, 0x6C482D, 0, 0, 0
	.word 0, 0, 0x242424, 0xFDFAF5, 0xFDFAF5, 0x3F94CD, 0xFDFAF5, 0xFDFAF5, 0x3F94CD, 0xFDFAF5, 0xFDFAF5, 0x242424, 0, 0x6C482D, 0, 0, 0
	.word 0, 0, 0x242424, 0xFDFAF5, 0xFDFAF5, 0xFDFAF5, 0xFDFAF5, 0xFDFAF5, 0xFDFAF5, 0xFDFAF5, 0xFDFAF5, 0x242424, 0, 0, 0, 0, 0
	.word 0, 0, 0x242424, 0x242424, 0x242424, 0x242424, 0x242424, 0x242424, 0x242424, 0x242424, 0x242424, 0x242424, 0, 0, 0, 0, 0
spr_coelho_coroa: .word 17, 17
	.word 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
	.word 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
	.word 0, 0, 0, 0x242424, 0x242424, 0x242424, 0, 0, 0x242424, 0x242424, 0x242424, 0, 0, 0, 0, 0, 0
	.word 0, 0, 0, 0x242424, 0xEC7CA2, 0x242424, 0, 0, 0x242424, 0xEC7CA2, 0x242424, 0, 0, 0, 0, 0, 0
	.word 0, 0, 0, 0x242424, 0xEC7CA2, 0x242424, 0, 0, 0x242424, 0xEC7CA2, 0x242424, 0, 0, 0x9696A4, 0, 0, 0
	.word 0, 0, 0, 0x242424, 0xEC7CA2, 0xF6C441, 0, 0, 0xF6C441, 0xEC7CA2, 0x242424, 0, 0, 0x505460, 0, 0, 0
	.word 0, 0, 0, 0x242424, 0xFDFAF5, 0xF6C441, 0xF6C441, 0xF6C441, 0xF6C441, 0xFDFAF5, 0x242424, 0, 0, 0x505460, 0, 0, 0
	.word 0, 0, 0, 0x242424, 0xFDFAF5, 0xCC9629, 0xCC9629, 0xCC9629, 0xCC9629, 0xFDFAF5, 0x242424, 0, 0, 0x505460, 0, 0, 0
	.word 0, 0, 0x242424, 0x242424, 0x242424, 0x242424, 0x242424, 0x242424, 0x242424, 0x242424, 0x242424, 0x242424, 0, 0x505460, 0, 0, 0
	.word 0, 0, 0x242424, 0xFDFAF5, 0xFDFAF5, 0xFDFAF5, 0xFDFAF5, 0xFDFAF5, 0xFDFAF5, 0xFDFAF5, 0xFDFAF5, 0x242424, 0, 0x505460, 0, 0, 0
	.word 0, 0, 0x242424, 0xFDFAF5, 0x100F0D, 0xFDFAF5, 0xFDFAF5, 0xFDFAF5, 0xFDFAF5, 0x100F0D, 0xFDFAF5, 0x242424, 0, 0x505460, 0, 0, 0
	.word 0, 0, 0x242424, 0xFDFAF5, 0xFDFAF5, 0xFDFAF5, 0xEC7CA2, 0xEC7CA2, 0xFDFAF5, 0xFDFAF5, 0xFDFAF5, 0x242424, 0x505460, 0x9696A4, 0x505460, 0, 0
	.word 0, 0, 0x242424, 0x242424, 0xFDFAF5, 0xFDFAF5, 0xFDFAF5, 0xFDFAF5, 0xFDFAF5, 0xFDFAF5, 0x242424, 0x242424, 0x505460, 0x9696A4, 0x505460, 0, 0
	.word 0, 0, 0, 0x242424, 0xFDFAF5, 0xFDFAF5, 0xFDFAF5, 0xFDFAF5, 0xFDFAF5, 0xFDFAF5, 0x242424, 0xFDFAF5, 0xFDFAF5, 0x6D482C, 0, 0, 0
	.word 0, 0, 0x242424, 0xFDFAF5, 0xFDFAF5, 0xFDFAF5, 0xFDFAF5, 0xFDFAF5, 0xFDFAF5, 0xFDFAF5, 0xFDFAF5, 0x242424, 0, 0x6D482C, 0, 0, 0
	.word 0, 0, 0x242424, 0xFDFAF5, 0xFDFAF5, 0xFDFAF5, 0xFDFAF5, 0xFDFAF5, 0xFDFAF5, 0xFDFAF5, 0xFDFAF5, 0x242424, 0, 0, 0, 0, 0
	.word 0, 0, 0x242424, 0x242424, 0x242424, 0x242424, 0x242424, 0x242424, 0x242424, 0x242424, 0x242424, 0x242424, 0, 0, 0, 0, 0
spr_coelho_faixa: .word 17, 17
	.word 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
	.word 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
	.word 0, 0, 0, 0x242424, 0x242424, 0x242424, 0, 0, 0x242424, 0x242424, 0x242424, 0, 0, 0, 0, 0, 0
	.word 0, 0, 0, 0x242424, 0xEC7CA2, 0x242424, 0, 0, 0x242424, 0xEC7CA2, 0x242424, 0, 0, 0, 0, 0, 0
	.word 0, 0, 0, 0x242424, 0xEC7CA2, 0x242424, 0, 0, 0x242424, 0xEC7CA2, 0x242424, 0, 0, 0x9696A4, 0, 0, 0
	.word 0, 0, 0, 0x242424, 0xEC7CA2, 0x242424, 0, 0, 0x242424, 0xEC7CA2, 0x242424, 0, 0, 0x50545F, 0, 0, 0
	.word 0, 0, 0, 0x242424, 0xFDFAF5, 0x242424, 0, 0, 0x242424, 0xFDFAF5, 0x242424, 0, 0, 0x50545F, 0, 0, 0
	.word 0, 0, 0, 0x242424, 0xFDFAF5, 0x242424, 0, 0, 0x242424, 0xFDFAF5, 0x242424, 0, 0, 0x50545F, 0, 0, 0
	.word 0x831922, 0, 0x242424, 0x242424, 0x242424, 0x242424, 0x242424, 0x242424, 0x242424, 0x242424, 0x242424, 0x242424, 0, 0x50545F, 0, 0, 0
	.word 0x831922, 0x831922, 0xBE2833, 0xBE2833, 0xBE2833, 0xBE2833, 0xBE2833, 0xBE2833, 0xBE2833, 0xBE2833, 0xBE2833, 0xBE2833, 0, 0x50545F, 0, 0, 0
	.word 0x831922, 0, 0x242424, 0xFDFAF5, 0x100F0D, 0xFDFAF5, 0xFDFAF5, 0xFDFAF5, 0xFDFAF5, 0x100F0D, 0xFDFAF5, 0x242424, 0, 0x50545F, 0, 0, 0
	.word 0, 0, 0x242424, 0xFDFAF5, 0xFDFAF5, 0xFDFAF5, 0xEC7CA2, 0xEC7CA2, 0xFDFAF5, 0xFDFAF5, 0xFDFAF5, 0x242424, 0x50545F, 0x9696A4, 0x50545F, 0, 0
	.word 0, 0, 0x242424, 0x242424, 0xFDFAF5, 0xFDFAF5, 0xFDFAF5, 0xFDFAF5, 0xFDFAF5, 0xFDFAF5, 0x242424, 0x242424, 0x50545F, 0x9696A4, 0x50545F, 0, 0
	.word 0, 0, 0, 0x242424, 0xFDFAF5, 0xFDFAF5, 0xFDFAF5, 0xFDFAF5, 0xFDFAF5, 0xFDFAF5, 0x242424, 0xFDFAF5, 0xFDFAF5, 0x6D482C, 0, 0, 0
	.word 0, 0, 0x242424, 0xFDFAF5, 0xFDFAF5, 0xFDFAF5, 0xFDFAF5, 0xFDFAF5, 0xFDFAF5, 0xFDFAF5, 0xFDFAF5, 0x242424, 0, 0x6D482C, 0, 0, 0
	.word 0, 0, 0x242424, 0xFDFAF5, 0xFDFAF5, 0xFDFAF5, 0xFDFAF5, 0xFDFAF5, 0xFDFAF5, 0xFDFAF5, 0xFDFAF5, 0x242424, 0, 0, 0, 0, 0
	.word 0, 0, 0x242424, 0x242424, 0x242424, 0x242424, 0x242424, 0x242424, 0x242424, 0x242424, 0x242424, 0x242424, 0, 0, 0, 0, 0
spr_coelho_bolha: .word 17, 17
	.word 0, 0, 0, 0, 0, 0x7ADDE3, 0x7ADDE3, 0x7ADDE3, 0x7ADDE3, 0, 0, 0, 0, 0, 0, 0, 0
	.word 0, 0, 0, 0x7ADDE3, 0x42B9BF, 0x42B9BF, 0x42B9BF, 0x42B9BF, 0x42B9BF, 0x42B9BF, 0x42B9BF, 0x7ADDE3, 0, 0, 0, 0, 0
	.word 0, 0, 0x7ADDE3, 0x4A8992, 0x4A8992, 0x4A8992, 0x42B9BF, 0x42B9BF, 0x4A8992, 0xEEFDFE, 0x4A8992, 0x42B9BF, 0x7ADDE3, 0, 0, 0, 0
	.word 0, 0x7ADDE3, 0xEEFDFE, 0x4A8992, 0xC8BBCC, 0x4A8992, 0x42B9BF, 0x42B9BF, 0x4A8992, 0xC8BBCC, 0x4A8992, 0xEEFDFE, 0x42B9BF, 0x7ADDE3, 0, 0, 0
	.word 0, 0x7ADDE3, 0x42B9BF, 0x4A8992, 0xC8BBCC, 0x4A8992, 0x42B9BF, 0x42B9BF, 0x4A8992, 0xC8BBCC, 0x4A8992, 0xEEFDFE, 0x42B9BF, 0x98E4EA, 0, 0, 0
	.word 0x7ADDE3, 0x42B9BF, 0xEEFDFE, 0x4A8992, 0xC8BBCC, 0x4A8992, 0x42B9BF, 0x42B9BF, 0x4A8992, 0xC8BBCC, 0x4A8992, 0x42B9BF, 0xEEFDFE, 0x63A6B7, 0x6DCED5, 0, 0
	.word 0x7ADDE3, 0x42B9BF, 0x42B9BF, 0x4A8992, 0xBFF2EF, 0x4A8992, 0x42B9BF, 0x42B9BF, 0x4A8992, 0xBFF2EF, 0x4A8992, 0x42B9BF, 0x42B9BF, 0x63A6B7, 0x7ADDE3, 0, 0
	.word 0x7ADDE3, 0x42B9BF, 0x42B9BF, 0x4A8992, 0xBFF2EF, 0x4A8992, 0x42B9BF, 0x42B9BF, 0x4A8992, 0xBFF2EF, 0x4A8992, 0x42B9BF, 0x42B9BF, 0x63A6B7, 0x7ADDE3, 0, 0
	.word 0x7ADDE3, 0x42B9BF, 0x4A8992, 0x4A8992, 0x4A8992, 0x4A8992, 0x4A8992, 0x4A8992, 0x4A8992, 0x4A8992, 0x4A8992, 0x4A8992, 0x42B9BF, 0x63A6B7, 0x6DCED5, 0, 0
	.word 0, 0x7ADDE3, 0x4A8992, 0xBFF2EF, 0xBFF2EF, 0xBFF2EF, 0xBFF2EF, 0xBFF2EF, 0xBFF2EF, 0xBFF2EF, 0xBFF2EF, 0x4A8992, 0x42B9BF, 0x7ADDE3, 0, 0, 0
	.word 0, 0x7ADDE3, 0x4A8992, 0xBFF2EF, 0x4A8992, 0xBFF2EF, 0xBFF2EF, 0xBFF2EF, 0xBFF2EF, 0x4A8992, 0xBFF2EF, 0x4A8992, 0x42B9BF, 0x7ADDE3, 0, 0, 0
	.word 0, 0x7ADDE3, 0x6DCED5, 0xBFF2EF, 0xBFF2EF, 0xBFF2EF, 0xC8BBCC, 0xC8BBCC, 0xBFF2EF, 0xBFF2EF, 0xBFF2EF, 0x4A8992, 0x6DCED5, 0x9C9FAF, 0x4C5164, 0, 0
	.word 0, 0, 0x2D2D2D, 0x6DCED5, 0x98E4EA, 0xBFF2EF, 0xBFF2EF, 0xBFF2EF, 0xBFF2EF, 0xBFF2EF, 0x6DCED5, 0x6DCED5, 0x4C5164, 0x9C9FAF, 0x4C5164, 0, 0
	.word 0, 0, 0, 0x2D2D2D, 0xF2EDE7, 0x98E4EA, 0x98E4EA, 0x98E4EA, 0x98E4EA, 0x98E4EA, 0x2D2D2D, 0xF2EDE7, 0xF2EDE7, 0x4C5164, 0, 0, 0
	.word 0, 0, 0x2D2D2D, 0xF2EDE7, 0xF2EDE7, 0xF2EDE7, 0xF2EDE7, 0xF2EDE7, 0xF2EDE7, 0xF2EDE7, 0xF2EDE7, 0x2D2D2D, 0, 0x4C5164, 0, 0, 0
	.word 0, 0, 0x2D2D2D, 0xF2EDE7, 0xF2EDE7, 0xF2EDE7, 0xF2EDE7, 0xF2EDE7, 0xF2EDE7, 0xF2EDE7, 0xF2EDE7, 0x2D2D2D, 0, 0, 0, 0, 0
	.word 0, 0, 0x2D2D2D, 0x2D2D2D, 0x2D2D2D, 0x2D2D2D, 0x2D2D2D, 0x2D2D2D, 0x2D2D2D, 0x2D2D2D, 0x2D2D2D, 0x2D2D2D, 0, 0, 0, 0, 0

# =====================================================================================
# SPRITES DO BIT FALL
# =====================================================================================
spr_coracao: .word 9, 8
	.word 0, 0x050101, 0x050101, 0, 0, 0, 0x050101, 0x050101, 0
	.word 0x050101, 0xF80A14, 0xF80A14, 0x050101, 0, 0x050101, 0xF80A14, 0xF80A14, 0x050101
	.word 0x050101, 0xF80A14, 0xFCDADB, 0xF80A14, 0x050101, 0xF80A14, 0xF80A14, 0xBE020C, 0x050101
	.word 0x050101, 0xFCDADB, 0xF80A14, 0xF80A14, 0xF80A14, 0xF80A14, 0xF80A14, 0xBE020C, 0x050101
	.word 0, 0x050101, 0xF80A14, 0xF80A14, 0xF80A14, 0xF80A14, 0xBE020C, 0x050101, 0
	.word 0, 0, 0x050101, 0xF80A14, 0xF80A14, 0xBE020C, 0x050101, 0, 0
	.word 0, 0, 0, 0x050101, 0xBE020C, 0x050101, 0, 0, 0
	.word 0, 0, 0, 0, 0x050101, 0, 0, 0, 0
spr_coracao_vazio: .word 9, 8
	.word 0, 0x050101, 0x050101, 0, 0, 0, 0x050101, 0x050101, 0
	.word 0x050101, 0x3A1418, 0x3A1418, 0x050101, 0, 0x050101, 0x3A1418, 0x3A1418, 0x050101
	.word 0x050101, 0x3A1418, 0x4A2026, 0x3A1418, 0x050101, 0x3A1418, 0x3A1418, 0x2A0C10, 0x050101
	.word 0x050101, 0x4A2026, 0x3A1418, 0x3A1418, 0x3A1418, 0x3A1418, 0x3A1418, 0x2A0C10, 0x050101
	.word 0, 0x050101, 0x3A1418, 0x3A1418, 0x3A1418, 0x3A1418, 0x2A0C10, 0x050101, 0
	.word 0, 0, 0x050101, 0x3A1418, 0x3A1418, 0x2A0C10, 0x050101, 0, 0
	.word 0, 0, 0, 0x050101, 0x2A0C10, 0x050101, 0, 0, 0
	.word 0, 0, 0, 0, 0x050101, 0, 0, 0, 0

# =====================================================================================
# SPRITES DO BUNNY BOUNCE
# =====================================================================================
spr_bola_vermelha: .word 9, 9
	.word 0, 0, 0x2A1215, 0x2A1215, 0x2A1215, 0x2A1215, 0x2A1215, 0, 0
	.word 0, 0x2A1215, 0xFF3038, 0xFF3038, 0xFF3038, 0xFF3038, 0xFF3038, 0x2A1215, 0
	.word 0x2A1215, 0xFF4A50, 0xFFFFFF, 0xFF4A50, 0xFF4A50, 0xFF4A50, 0xFF3038, 0xBE020C, 0x2A1215
	.word 0x2A1215, 0xFFFFFF, 0xFF4A50, 0xFF4A50, 0xFF4A50, 0xFF4A50, 0xFF4A50, 0xFF3038, 0x2A1215
	.word 0x2A1215, 0xF80A14, 0xFF4A50, 0xFF4A50, 0xFF4A50, 0xFF4A50, 0xFCDADB, 0xF80A14, 0x2A1215
	.word 0x2A1215, 0xF80A14, 0xF80A14, 0xFF4A50, 0xF80A14, 0xFCDADB, 0xF80A14, 0xF80A14, 0x2A1215
	.word 0x2A1215, 0xBE020C, 0xF80A14, 0xFCDADB, 0xF80A14, 0xF80A14, 0xF80A14, 0xBE020C, 0x2A1215
	.word 0, 0x2A1215, 0x7A0008, 0xBE020C, 0xFCDADB, 0xBE020C, 0x7A0008, 0x2A1215, 0
	.word 0, 0, 0x2A1215, 0x2A1215, 0x2A1215, 0x2A1215, 0x2A1215, 0, 0
spr_mini_bola: .word 5, 5
	.word 0, 0x2A1215, 0x2A1215, 0x2A1215, 0
	.word 0x2A1215, 0xFF4A50, 0xFFFFFF, 0xF80A14, 0x2A1215
	.word 0x2A1215, 0xFF4A50, 0xF80A14, 0xF80A14, 0x2A1215
	.word 0x2A1215, 0xF80A14, 0xF80A14, 0xBE020C, 0x2A1215
	.word 0, 0x2A1215, 0x2A1215, 0x2A1215, 0
spr_mini_vazia: .word 5, 5
	.word 0, 0x8C7E6A, 0x8C7E6A, 0x8C7E6A, 0
	.word 0x8C7E6A, 0xE6DDCB, 0xE6DDCB, 0xE6DDCB, 0x8C7E6A
	.word 0x8C7E6A, 0xE6DDCB, 0xE6DDCB, 0xE6DDCB, 0x8C7E6A
	.word 0x8C7E6A, 0xE6DDCB, 0xE6DDCB, 0xE6DDCB, 0x8C7E6A
	.word 0, 0x8C7E6A, 0x8C7E6A, 0x8C7E6A, 0

# =====================================================================================
# SPRITES DO BIT FALL
# =====================================================================================
spr_meteoro: .word 6, 10
	.word 0, 0, 0, 0x6E2410, 0, 0
	.word 0, 0, 0x6E2410, 0xC4421A, 0, 0
	.word 0, 0, 0xC4421A, 0xFF8A1F, 0x6E2410, 0
	.word 0, 0xC4421A, 0xFF8A1F, 0xFF8A1F, 0xC4421A, 0
	.word 0, 0xF0501C, 0xFF8A1F, 0xFF8A1F, 0xF0501C, 0
	.word 0xF0501C, 0xFF8A1F, 0xFFD84A, 0xFFD84A, 0xFF8A1F, 0xF0501C
	.word 0xFF8A1F, 0xFFD84A, 0xFFFBE0, 0xFFFBE0, 0xFFD84A, 0xFF8A1F
	.word 0xFF8A1F, 0xFFD84A, 0xFFFBE0, 0xFFFBE0, 0xFFD84A, 0xFF8A1F
	.word 0xF0501C, 0xFF8A1F, 0xFFD84A, 0xFFD84A, 0xFF8A1F, 0xF0501C
	.word 0, 0xF0501C, 0xA82A10, 0xA82A10, 0xF0501C, 0
spr_meteoro_forte: .word 6, 10
	.word 0, 0, 0, 0x4A1060, 0, 0
	.word 0, 0, 0x4A1060, 0x9A2AC8, 0, 0
	.word 0, 0, 0x9A2AC8, 0xFF3FA4, 0x4A1060, 0
	.word 0, 0x9A2AC8, 0xFF3FA4, 0xFF3FA4, 0x9A2AC8, 0
	.word 0, 0xE0207A, 0xFF3FA4, 0xFF3FA4, 0xE0207A, 0
	.word 0xE0207A, 0xFF3FA4, 0xFF9AD2, 0xFF9AD2, 0xFF3FA4, 0xE0207A
	.word 0xFF3FA4, 0xFF9AD2, 0xFFFFFF, 0xFFFFFF, 0xFF9AD2, 0xFF3FA4
	.word 0xFF3FA4, 0xFF9AD2, 0xFFFFFF, 0xFFFFFF, 0xFF9AD2, 0xFF3FA4
	.word 0xE0207A, 0xFF3FA4, 0xFF9AD2, 0xFF9AD2, 0xFF3FA4, 0xE0207A
	.word 0, 0xE0207A, 0x8A0E4A, 0x8A0E4A, 0xE0207A, 0
spr_explosao: .word 7, 7
	.word 0, 0, 0, 0xFF7A1A, 0, 0, 0
	.word 0, 0xFF7A1A, 0, 0xFFE680, 0, 0xFF7A1A, 0
	.word 0, 0, 0xFFE680, 0xFFE680, 0xFFE680, 0, 0
	.word 0xFF7A1A, 0xFFE680, 0xFFE680, 0xFFFFFF, 0xFFE680, 0xFFE680, 0xFF7A1A
	.word 0, 0, 0xFFE680, 0xFFE680, 0xFFE680, 0, 0
	.word 0, 0xFF7A1A, 0, 0xFFE680, 0, 0xFF7A1A, 0
	.word 0, 0, 0, 0xFF7A1A, 0, 0, 0
spr_cratera: .word 8, 3
	.word 0, 0x1A0820, 0x1A0820, 0x1A0820, 0x1A0820, 0x1A0820, 0x1A0820, 0
	.word 0x1A0820, 0x1A0820, 0xFF8A1F, 0x1A0820, 0x1A0820, 0xE0401C, 0x1A0820, 0x1A0820
	.word 0, 0, 0x1A0820, 0x1A0820, 0x1A0820, 0x1A0820, 0, 0

# =====================================================================================
# SPRITES DO BUNNY BOUNCE
# =====================================================================================
spr_torii: .word 20, 13
	.word 0x60462D, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0x523A20
	.word 0, 0x523A20, 0x60462D, 0x60462D, 0x60462D, 0x60462D, 0x60462D, 0x60462D, 0x60462D, 0x60462D, 0x60462D, 0x60462D, 0x60462D, 0x60462D, 0x60462D, 0x60462D, 0x60462D, 0x60462D, 0x523A20, 0
	.word 0, 0x2D1C08, 0x2D1C08, 0x2D1C08, 0x2D1C08, 0x2D1C08, 0x2D1C08, 0x2D1C08, 0x2D1C08, 0x2D1C08, 0x2D1C08, 0x2D1C08, 0x2D1C08, 0x2D1C08, 0x2D1C08, 0x2D1C08, 0x2D1C08, 0x2D1C08, 0x2D1C08, 0
	.word 0, 0, 0, 0x60462D, 0x392713, 0, 0, 0, 0, 0x392713, 0x2D1C08, 0, 0, 0, 0, 0x392713, 0x523A20, 0, 0, 0
	.word 0, 0, 0, 0x60462D, 0x392713, 0, 0, 0, 0, 0x392713, 0x2D1C08, 0, 0, 0, 0, 0x392713, 0x523A20, 0, 0, 0
	.word 0, 0, 0x392713, 0x60462D, 0x392713, 0x392713, 0x392713, 0x392713, 0x392713, 0x392713, 0x2D1C08, 0x392713, 0x392713, 0x392713, 0x392713, 0x392713, 0x523A20, 0x392713, 0, 0
	.word 0, 0, 0, 0x60462D, 0x392713, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0x392713, 0x523A20, 0, 0, 0
	.word 0, 0, 0, 0x60462D, 0x392713, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0x392713, 0x523A20, 0, 0, 0
	.word 0, 0, 0, 0x60462D, 0x392713, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0x392713, 0x523A20, 0, 0, 0
	.word 0, 0, 0, 0x60462D, 0x392713, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0x392713, 0x523A20, 0, 0, 0
	.word 0, 0, 0, 0x60462D, 0x392713, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0x392713, 0x523A20, 0, 0, 0
	.word 0, 0, 0, 0x60462D, 0x392713, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0x392713, 0x523A20, 0, 0, 0
	.word 0, 0, 0, 0x60462D, 0x392713, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0x392713, 0x523A20, 0, 0, 0
spr_bonsai: .word 18, 11
	.word 0, 0, 0, 0, 0, 0, 0, 0x34512F, 0x34512F, 0x34512F, 0x34512F, 0, 0, 0, 0, 0, 0, 0
	.word 0, 0, 0, 0, 0, 0x34512F, 0x233622, 0x233622, 0x233622, 0x233622, 0x233622, 0x233622, 0x34512F, 0, 0, 0, 0, 0
	.word 0, 0, 0, 0, 0x233622, 0x233622, 0x233622, 0, 0x1F2616, 0x233622, 0x233622, 0x233622, 0, 0x233622, 0, 0, 0, 0
	.word 0, 0, 0, 0, 0, 0, 0, 0x1F2616, 0, 0x233622, 0x233622, 0, 0, 0, 0, 0, 0, 0
	.word 0, 0, 0x34512F, 0x34512F, 0x34512F, 0x34512F, 0x233622, 0, 0x37220F, 0, 0, 0, 0, 0, 0, 0, 0, 0
	.word 0, 0x233622, 0x233622, 0x233622, 0x233622, 0x1F2616, 0x1F2616, 0x1F2616, 0x37220F, 0, 0, 0, 0x34512F, 0x34512F, 0, 0, 0, 0
	.word 0, 0, 0, 0, 0, 0, 0, 0, 0x37220F, 0x37220F, 0, 0x233622, 0x233622, 0x233622, 0x233622, 0x233622, 0, 0
	.word 0, 0, 0, 0, 0, 0, 0, 0, 0, 0x37220F, 0x37220F, 0, 0, 0, 0, 0, 0, 0
	.word 0, 0, 0, 0, 0, 0, 0, 0, 0x37220F, 0x37220F, 0, 0, 0, 0, 0, 0, 0, 0
	.word 0, 0, 0, 0, 0, 0, 0, 0x37220F, 0x37220F, 0, 0, 0, 0, 0, 0, 0, 0, 0
	.word 0, 0, 0, 0, 0, 0, 0x37220F, 0x37220F, 0x37220F, 0x37220F, 0x37220F, 0, 0, 0, 0, 0, 0, 0
spr_pedra_peq: .word 9, 5
	.word 0, 0, 0, 0x837C69, 0x837C69, 0, 0, 0, 0
	.word 0, 0, 0x58503D, 0x635E4B, 0x837C69, 0x7C705A, 0, 0, 0
	.word 0, 0, 0x58503D, 0x58503D, 0x58503D, 0x837C69, 0, 0, 0
	.word 0, 0, 0x58503D, 0x58503D, 0x837C69, 0x58503D, 0x837C69, 0, 0
	.word 0, 0x58503D, 0x58503D, 0x58503D, 0x58503D, 0x837C69, 0x837C69, 0x837C69, 0
spr_pedra_grande: .word 17, 13
	.word 0, 0, 0, 0, 0, 0x827A65, 0x827A65, 0x827A65, 0, 0, 0, 0, 0, 0, 0, 0, 0
	.word 0, 0, 0, 0, 0x756D56, 0x827A65, 0x5B5441, 0x908976, 0x5B5441, 0, 0, 0, 0, 0, 0, 0, 0
	.word 0, 0, 0, 0, 0x827A65, 0x827A65, 0x5B5441, 0x908976, 0x5B5441, 0, 0, 0, 0, 0, 0, 0, 0
	.word 0, 0, 0, 0x756D56, 0x827A65, 0x827A65, 0x5B5441, 0x827A65, 0x5B5441, 0x5B5441, 0, 0, 0, 0, 0, 0, 0
	.word 0, 0, 0, 0x756D56, 0x827A65, 0x827A65, 0x5B5441, 0x5B5441, 0x5B5441, 0x5B5441, 0, 0, 0, 0, 0, 0, 0
	.word 0, 0, 0, 0x756D56, 0x827A65, 0x827A65, 0x5B5441, 0x5B5441, 0x5B5441, 0x827A65, 0x908976, 0, 0, 0, 0, 0, 0
	.word 0, 0x5B5441, 0x908976, 0x827A65, 0x827A65, 0x827A65, 0x827A65, 0x5B5441, 0x827A65, 0x827A65, 0x5B5441, 0x5B5441, 0x908976, 0, 0, 0, 0
	.word 0, 0x5B5441, 0x827A65, 0x827A65, 0x5B5441, 0x827A65, 0x827A65, 0x827A65, 0x827A65, 0x827A65, 0x5B5441, 0x5B5441, 0x908976, 0, 0, 0, 0
	.word 0x5B5441, 0x827A65, 0x5B5441, 0x5B5441, 0x5B5441, 0x827A65, 0x827A65, 0x827A65, 0x827A65, 0x827A65, 0x5B5441, 0x5B5441, 0x5B5441, 0x5B5441, 0x5B5441, 0, 0
	.word 0x5B5441, 0x908976, 0x5B5441, 0x5B5441, 0x5B5441, 0x5B5441, 0x827A65, 0x827A65, 0x827A65, 0x5B5441, 0x5B5441, 0x827A65, 0x827A65, 0x827A65, 0x827A65, 0x5B5441, 0
	.word 0x5B5441, 0x5B5441, 0x5B5441, 0x5B5441, 0x5B5441, 0x5B5441, 0x827A65, 0x827A65, 0x827A65, 0x5B5441, 0x908976, 0x827A65, 0x827A65, 0x827A65, 0x5B5441, 0x908976, 0x5B5441
	.word 0x5B5441, 0x5B5441, 0x5B5441, 0x5B5441, 0x5B5441, 0x5B5441, 0x827A65, 0x827A65, 0x5B5441, 0x5B5441, 0x908976, 0x908976, 0x908976, 0x665F4D, 0x5B5441, 0x5B5441, 0x5B5441
	.word 0, 0x574426, 0x574426, 0x574426, 0x5B5441, 0x5B5441, 0x5B5441, 0x5B5441, 0x5B5441, 0x574426, 0x574426, 0x5B5441, 0x5B5441, 0x5B5441, 0x5B5441, 0x5B5441, 0

# =====================================================================================
# TEXTOS DOS MENUS NOVOS
# =====================================================================================
txt_bunny: .byte 18, 13, 2, 2, 9, -1
txt_inbits: .byte 15, 2, 23, 18, 15, 16, 11, -1
txt_titulo: .byte 18, 13, 2, 2, 9, 23, 15, 2, 23, 18, 15, 16, 11, -1
txt_modos_jogo: .byte 14, 1, 7, 1, 11, 23, 7, 10, 23, 24, 1, 3, 1, -1
txt_guarda_roupa: .byte 3, 13, 8, 5, 7, 8, 23, 5, 1, 13, 0, 8, -1
txt_aperte: .byte 8, 0, 10, 5, 16, 10, 23, 5, 23, 1, 13, 23, 16, -1
txt_v_volta: .byte 17, 23, 17, 1, 6, 16, 8, -1
txt_ad: .byte 8, 7, -1
txt_bitfall: .byte 18, 15, 16, 23, 19, 8, 6, 6, -1
txt_bbounce: .byte 18, 13, 2, 2, 9, 23, 18, 1, 13, 2, 12, 10, -1
txt_aqua: .byte 8, 22, 13, 8, 23, 0, 1, 2, 3, -1
txt_desc_bf: .byte 12, 20, 13, 17, 8, 23, 7, 10, 23, 14, 10, 16, 10, 1, 5, 1, 11, -1
txt_desc_bb: .byte 10, 22, 13, 15, 6, 15, 18, 5, 10, 23, 8, 11, 23, 18, 1, 6, 8, 11, -1
txt_desc_aqua: .byte 0, 1, 2, 3, 23, 2, 1, 23, 19, 13, 2, 7, 1, 23, 7, 1, 23, 14, 8, 5, -1
txt_simples: .byte 11, 15, 14, 0, 6, 10, 11, -1
txt_gravata: .byte 3, 5, 8, 17, 8, 16, 8, -1
txt_coroa: .byte 12, 1, 5, 1, 8, -1
txt_faixa: .byte 19, 8, 15, 21, 8, -1
txt_bolha: .byte 18, 1, 6, 20, 8, -1
.align 2

# =====================================================================================
# PERFIS DOS MORROS (BIT FALL + BUNNY BOUNCE)
# =====================================================================================
bf_montanha:
	.word 164, 165, 165, 165, 164, 164, 163, 163, 163, 161, 161, 161, 161, 160, 160, 160, 160, 160, 160, 160, 161, 161, 161, 161, 163, 163, 164, 164, 165, 166, 166, 167
	.word 167, 167, 167, 167, 166, 166, 166, 166, 166, 166, 166, 167, 167, 167, 168, 168, 169, 170, 170, 172, 172, 172, 173, 173, 174, 174, 174, 174, 175, 175, 175, 175
	.word 175, 175, 175, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176
	.word 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176
	.word 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176
	.word 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 175, 175, 175, 175, 174, 174, 173, 173, 173, 172, 172, 170, 170, 170, 170, 169, 169, 169
	.word 169, 169, 169, 169, 169, 170, 170, 170, 172, 172, 172, 172, 173, 173, 173, 173, 173, 173, 172, 172, 170, 170, 169, 169, 169, 168, 168, 167, 167, 167, 166, 166
	.word 165, 165, 164, 164, 164, 164, 164, 165, 165, 164, 163, 161, 161, 160, 159, 158, 158, 157, 157, 156, 156, 155, 155, 155, 155, 154, 154, 154, 154, 154, 154, 154
bb_morro_claro:
	.word 166, 166, 166, 166, 165, 165, 164, 164, 164, 163, 163, 163, 163, 161, 161, 161, 161, 161, 161, 161, 163, 163, 163, 164, 164, 164, 165, 165, 166, 167, 167, 168
	.word 169, 168, 168, 168, 167, 167, 167, 167, 167, 167, 167, 168, 168, 168, 169, 169, 170, 170, 171, 172, 172, 172, 173, 173, 174, 174, 174, 174, 176, 176, 176, 176
	.word 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176
	.word 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176
	.word 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176
	.word 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 174, 174, 174, 174, 173, 173, 173, 172, 172, 172, 172, 171, 171, 171, 171, 171
	.word 170, 170, 170, 170, 170, 171, 171, 171, 172, 172, 172, 172, 173, 173, 173, 173, 173, 173, 172, 172, 171, 171, 171, 170, 170, 169, 169, 168, 168, 168, 167, 167
	.word 166, 166, 165, 165, 165, 165, 165, 165, 165, 165, 164, 164, 163, 161, 161, 160, 159, 158, 158, 157, 157, 156, 156, 156, 156, 155, 155, 155, 155, 155, 155, 155
bb_morro_escuro:
	.word 169, 169, 169, 169, 167, 167, 164, 166, 166, 166, 166, 166, 166, 166, 166, 166, 167, 167, 167, 169, 169, 170, 170, 170, 171, 171, 172, 172, 173, 173, 173, 173
	.word 173, 173, 173, 173, 173, 175, 175, 174, 174, 174, 174, 174, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176
	.word 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176
	.word 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176
	.word 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176
	.word 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176, 176
	.word 176, 176, 172, 172, 172, 172, 173, 174, 174, 174, 174, 174, 174, 174, 175, 175, 175, 175, 175, 175, 175, 175, 175, 175, 175, 175, 175, 175, 175, 175, 173, 173
	.word 173, 173, 173, 173, 173, 173, 172, 172, 172, 172, 171, 171, 170, 170, 169, 169, 167, 167, 166, 165, 164, 164, 163, 163, 163, 161, 160, 160, 159, 159, 159, 159
.align 2
.text
.globl main

# =====================================================================================
# PARTE 1 - INÍCIO DO PROGRAMA (main) E MODO AQUA PONG
# =====================================================================================
# REGISTRADORES NESTE MODO:
#   $sp = topo da pilha (volta para 0x7FFFEFFC no começo de cada partida); $ra = endereço de volta do jal
#   $a0-$a3 = argumentos das rotinas; $v0 = código do syscall e valor de retorno; $t0-$t9 = contas rápidas
#   Loop: $t0 = dt (ms desde o quadro anterior) e contadores; $10 = 0xFFFF0000 (teclado), $11 = 1 se há tecla,
#         $8 = código ASCII da tecla (d, a, espaço, p)
#   calc_passos: $a0 = dt, $a1 = &velocidade, $a2 = &sobra, $a3 = &passos; $t3 = passos, $t4 = sobra
#   tiros do jogador (procuraativo, criartiro, atualizartiro): $t1 = índice do tiro (0..39), $t2 = índice * 4,
#         $t4 = endereço do tiro na tela; procuraativo devolve $v0 = índice livre ou -1
#   atualizarbola: $a3 = deslocamento da bola (0 ou 4); $t0 = x, $t1 = y, $t2 = dx (8.8), $t3 = dy;
#         $t5 = x novo, $t6 = y novo; $s5 = x em 8.8, $s6 = x novo em 8.8
#   sortearmag: $t2 = dx (entra com o sentido, sai com o novo valor)
#   inimigos (inicializarinimigos, atualizarinimigos): $s2 = índice do inimigo, $s3 = índice * 4, $s4 = sprite
#   redesenhar_inimigos_sob: $s3 = x e $s4 = y da bolha antiga; checar_colisao: $a1 = x, $a0 = y, devolve $v0
#   tiros dos inimigos: $a0 = fileira ou cor, $a1 = vetor de tiros, $a2 = vetor ativo, $a3 = &cooldown ou forma
#   proj_desenhar / proj_apagar: $v0 = endereço da cabeça, $v1 = cor, $a3 = forma; $s5 = nº de pixels,
#         $s6 = ponteiro na forma, $s7 = endereço do pixel
#   teleguiados (mira_*): $t1 = índice, $t2 = índice * 4, $t4 = x e $t5 = y em 8.8
#   laser_atualizar: $t9 = agora (ms), $t8 = estado do laser, $t7 = ms desde que entrou no estado
#   desenhar_placar: $s7 = milhar, $s6 = centena, $s5 = dezena, $s4 = unidade
#   atualizar_timer: $s4/$s5 = dezena/unidade dos minutos, $s6/$s7 = dezena/unidade dos segundos
#   desenhar_digito: $a0 = dígito, $a1 = x; criar_cenario: $s2 = ponteiro na lista corais
#   sprites (desenhar_sprite_*, apagar_sprite, carimbar_cenario): $a0 = x, $a1 = y, $a2 = sprite, $a3 = espelhar
#
# CONSTANTES (.eqv) USADAS AQUI:
#   ALT = 184: altura útil da tela (linhas 0..183)
#   ALT_MAX = 183: última linha visível
#   RAQ_Y = 164: linha (y) fixa da raquete
#   RAQ_Y_ACIMA = 161: cabeça do tiro do jogador ao nascer (o traço ocupa 161..163, logo acima da
#                      raquete)
#   RAQ_W = 20: largura da raquete em pixels
#   RAQ_MAX = 236: maior coordenada X permitida para a ponta esquerda da raquete (256 - 20 = 236)
#   COR_RAQ = 0x00FFFF: cor da raquete (corrente de água ciano)
#   COELHO_Y = 165: o coelho fica colado embaixo da raquete (RAQ_Y + 1)
#   COELHO_H = 17: altura do sprite do coelho (17)
#   JOGADOR_H = 18: altura do conjunto raquete (1) + coelho (17)
#   BOLA_H = 9: a bolha tem 9 x 9
#   BOLA_XMAX = 247: maior X da bolha (256 - 9)
#   BOLA_YMAX = 175: maior Y da bolha antes de cair (ALT - 9)
#   TOPO = 10: a bola rebate aqui (abaixo do placar/timer/vidas)
#   CEN_Y = 140: 1ª linha do cenário com corais (linhas 140..183 ficam em bg_buf)
#   CEN_END = 0x10063000: endereço do bitmap da linha CEN_Y (0x10040000 + 140 * 1024)
#   ESTRELA_X0 = 2: x da 1ª estrela-do-mar de vida (as outras a cada 10 px)
#   ESTRELA_Y = 1: linha (y) das estrelas-do-mar de vida
#   Y_MIRA = 100: linha em que o tiro trava a mira no jogador
#   CD_TIRO_JOGADOR_MS = 250: ms mínimos entre dois tiros do jogador (era 400)
#   MAX_TIROS_JOGADOR = 4: máximo de tiros do jogador na tela ao mesmo tempo
#   H2_VEL_JOG = 100: velocidade dos tiros do jogador na 2ª horda (px/s)
#   H2_VEL_INIM = 66: velocidade dos tiros retos dos inimigos na 2ª horda (px/s)
#   H2_VEL_MIRA = 66: velocidade dos teleguiados na 2ª horda (px/s)
#   DT_MAX = 100: maior intervalo (ms) considerado entre dois quadros
#   PASSOS_MAX = 10: no máximo 10 px por quadro para cada tiro
#   VITORIA_ESPERA = 33: ~1 s entre matar o último inimigo da 2ª horda e a tela de vitória
#   H2_CD_RETO = 40: 2ª horda: tiros retos da 2ª fileira mais frequentes
#   H2_CD_RETO3 = 40: 2ª horda: tiros retos da 3ª fileira
#   H2_CD_MIRA = 80: 2ª horda: teleguiados
#   VERMELHOS_ATIRAM = 0: 0 = as lulas (inimigos vermelhos) não atiram; 1 = atiram como antes
#   VIDAS_MAX = 5: máximo de vidas (as 5 estrelas-do-mar do HUD)
#   PERDA_BOLA = 2: vidas perdidas quando o jogador deixa TODAS as bolas caírem
#   BV_ESPERA = 300: quadros (~9 s) até cair a próxima bolha de vida (só conta com vida <
#                    VIDAS_MAX)
#   TEMPO_MIRA = 10: teleguiados só começam a aparecer depois de 10 segundos de partida
#   FRAME_MS = 30: duração de cada quadro (~33 quadros por segundo)
#   INIM_PASSO_MAX = 8: maior passo de uma vez (se o MARS travar, a formação não "teleporta")
#   INIM_W = 9: largura de todos os inimigos (a hitbox é 9 x 8)
#   INIM_H = 8: altura de todos os inimigos
#   INIM_MEIO = 4: coluna central do inimigo (de onde saem os tiros)
#   INIM_Y0 = 14: Y da 1ª fileira (logo abaixo do placar)
#   INIM_DY = 18: distância entre fileiras (sprite de 8 px + 10 px de espaço)
#   H2_NPL = 8: inimigos por fileira a partir da 2ª horda
#   H2_TOTAL = 24: total de inimigos a partir da 2ª horda
#   H2_X0 = 32: X da 1ª coluna: (256 - (7*26 + 9)) / 2
#   H2_DX = 26: distância entre colunas
#   H2_VEL = 33: velocidade da formação na 2ª horda (px/s)
#   H2_PASSO_MIN = 2: a 2ª horda anda de 2 em 2 pixels
#   HORDA_ESPERA = 133: ~4 s (133 * 30 ms) entre o fim de uma horda e a próxima
#   COR_TIRO2 = 0xFF00FF: cor dos tiros da 2ª fileira (magenta)
#   COR_TIRO3 = 0xFF5A3C: cor dos tiros da 3ª fileira (vermelho-coral)
#   INIM_LIM_ESQ = 4: a formação vira quando algum inimigo chega em x <= 4
#   INIM_LIM_DIR = 243: a formação vira quando algum inimigo chega em x >= 243
#   LASER_W = 3: largura do laser de 3 pixels
#   LASER_CD_MS = 5000: ms de espera entre um laser e o próximo
#   LASER_AVISO_MS = 1500: duração do aviso (ms)
#   LASER_TRAVA_INI = 1100: ms de aviso depois dos quais o laser para de seguir a lula e trava a
#                           coluna
#   LASER_DISP_MS = 600: duração do disparo (ms)
#   TEMPO_LASER = 5: o laser só começa depois de 5 s de jogo
#   COR_AVISO = 0XFF9090: cor do aviso (rosa) antes do laser
#   COR_LASER = 0XFF0000: cor do laser (vermelho)
#   MODO_BITFALL = 1: 1 = Bit Fall (chuva de meteoros)
#   MODO_BOUNCE = 2: 2 = Bunny Bounce (equilibrar bolas)
#
# VARIÁVEIS E TABELAS (.data) USADAS AQUI:
#   forma_3x3: forma do tiro da 3ª fileira: quantidade de pixels e deslocamento (bytes) de cada um
#              a partir da cabeça
#   laser_est: estado do laser: 0 = espera, 1 = aviso, 2 = atirando
#   laser_t: relógio (ms) do início do estado atual do laser
#   laser_x: coluna da esquerda do laser
#   laser_y0: linha onde o laser nasce
#   laser_sh: índice do inimigo que atira o laser
#   laser_acertou: vira 1 se já causou dano do disparo
#   tiros: endereço na tela de cada tiro do jogador (40 tiros)
#   ativos: 1 = tiro do jogador ativo, 0 = livre (40 posições)
#   inimigos_x: X (canto superior esquerdo) de até 24 inimigos
#   inimigos_y: y (canto superior esquerdo) de cada inimigo
#   inimigos_hp: vida de cada inimigo
#   inimigos_ativo: 1 = inimigo vivo, 0 = morto
#   horda: número da horda
#   inim_npl: inimigos por fileira
#   inim_total: total de inimigos (3 fileiras)
#   inim_vivos: quantos ainda estão vivos
#   inim_x0: X da 1ª coluna
#   inim_dxcol: distância entre colunas
#   inim_vel: velocidade da formação (pixels por segundo)
#   inim_passo_min: só anda quando acumulou pelo menos esse tanto de pixels
#   inim_t_ult: relógio (ms) do último passo da formação
#   inim_passo: passo (px) usado no quadro atual
#   horda_espera: contagem regressiva (quadros) até a próxima horda; 0 = sem espera
#   spr_tab: sprite de cada fileira na horda atual
#   spr_inim2: sprites da 2ª horda: baiacu, água-viva, água-viva
#   inimigos_sen: sentido da formação: -1 = esquerda, 1 = direita
#   bolas_x: x de cada bola (bola 1, bola 2)
#   bolas_y: y de cada bola (bola 1, bola 2)
#   bolas_dx: dx em ponto fixo 8.8: +256 = 1 px para a direita (módulo 1,0 / 1,25 / 1,5)
#   bolas_xf: X em ponto fixo 8.8 (124 * 256 + 128 = meio do pixel 124)
#   bolas_dy: -1 = sobe, 1 = desce
#   bolas_ativa: 1 = bola em jogo, 0 = inexistente/caiu
#   contador_dup: quadros até a bola duplicar (667 = ~20 s)
#   inim_tiros: endereço na tela de cada tiro da 2ª fileira (10 tiros)
#   tiros_inim_ativos: 1 = tiro da 2ª fileira ativo, 0 = livre
#   inim3_tiros: endereço na tela de cada tiro da 3ª fileira (10 tiros)
#   tiros_inim3_ativos: 1 = tiro da 3ª fileira ativo, 0 = livre
#   vida_jogador: vidas restantes do jogador
#   vida_desenhada: vida que está desenhada no HUD (-1 = redesenhar)
#   bv_ativa: 1 = tem uma bolha de vida caindo
#   bv_x: X (canto superior esquerdo, 9 x 9)
#   bv_y: Y atual
#   bv_yant: Y desenhado no quadro anterior (para apagar)
#   bv_cd: contagem regressiva (quadros) até a próxima bolha
#   cd_inim: quadros até o próximo tiro da 2ª fileira
#   cd_inim3: quadros até o próximo tiro da 3ª fileira
#   raq_x: x da ponta esquerda da raquete
#   coelho_dir: 0 = coelho olhando para a direita, 1 = olhando para a esquerda (espelhado)
#   pontuacao: pontuação do Aqua Pong
#   contador_5s: quadros até o próximo bônus de +5 pontos (167 = 5 s)
#   font_digitos: dígitos 0..9 em 3 x 5 (15 bits por dígito, 3 bits por linha)
#   mira_x: x de cada teleguiado em ponto fixo 8.8 (10 tiros)
#   mira_y: y de cada teleguiado em ponto fixo 8.8
#   mira_vx: componente X do vetor (ponto fixo 8.8)
#   mira_vy: componente y do vetor do teleguiado (8.8)
#   mira_est: 0 = livre, 1 = descendo reto, 2 = seguindo o vetor
#   cd_mira: quadros até o próximo teleguiado poder nascer
#   t_inicio: relógio do sistema (ms) no começo da partida, já descontando o tempo pausado
#   tempo_seg: segundos de partida (usado no timer e para liberar os teleguiados)
#   t_frame: instante (ms) em que o quadro atual começou
#   t_tiro_jog: instante (ms) do último tiro do jogador
#   vel_jog: velocidade dos tiros do jogador (px/s)
#   vel_inim: velocidade dos tiros retos dos inimigos (px/s)
#   vel_mira: velocidade dos teleguiados (px/s)
#   acc_jog: sobra acumulada (px * 1000) dos tiros do jogador
#   acc_inim: sobra acumulada dos tiros dos inimigos
#   acc_mira: sobra acumulada dos teleguiados
#   passos_jog: pixels que os tiros do jogador andam neste quadro
#   passos_inim: pixels que os tiros dos inimigos andam neste quadro
#   passos_mira: pixels que os teleguiados andam neste quadro
#   vel_bola: velocidade vertical da bola (px/s)
#   acc_bola: sobra acumulada da bola
#   passos_bola: pixels que a bola anda neste quadro
#   cd_val_reto2: quadros entre tiros retos da 2ª fileira (na horda atual)
#   cd_val_reto3: quadros entre tiros retos da 3ª fileira (na horda atual)
#   cd_val_mira: quadros entre teleguiados (na horda atual)
#   bg_cor: cor do fundo do mar em cada linha (256 words)
#   forma_cima: tiro do jogador (sobe): cabeça em cima, rastro embaixo
#   forma_baixo: tiros dos inimigos (descem): cabeça embaixo, rastro em cima
#   forma_mira: teleguiado: quadrado 2 x 2 (cabeça = canto superior esquerdo)
#   bg_buf: cópia das linhas CEN_Y..183 do fundo do mar com os corais
#   corais: corais: sprite, x, y da base (0 = fim)
#   spr_lula: SPRITE [AQUA PONG]: lula, inimigo da 3ª fileira da 1ª horda (dispara o laser)
#   spr_bolha: SPRITE [AQUA PONG]: bolha = a bola do Aqua Pong (também aparece no menu de modos)
#   spr_estrela: SPRITE [AQUA PONG]: estrela-do-mar = 1 vida no canto superior esquerdo
#   spr_bolha_vida: SPRITE [AQUA PONG]: bolha de vida que cai do céu e devolve 1 vida
#   modo_atual: MODO_AQUA / MODO_BITFALL / MODO_BOUNCE
#   skin_atual: coelho escolhido no guarda-roupa (0..4)
#   skin_tab: endereço do sprite de cada coelho do guarda-roupa
# =====================================================================================
main:
	li $sp, 0x7FFFEFFC
	jal criar_cenario
	jal reservar_memoria
	jal menu
	jal menu_opcoes
	lw $t0, modo_atual
	beq $t0, MODO_BITFALL, bf_inicio
	beq $t0, MODO_BOUNCE, bb_inicio
	jal pintar_fundo

inicio:
	jal desenhar_jogador
	jal inicializarinimigos
	jal timer_iniciar

inicializartiros:
	la $t0, ativos
	li $t1, 0
	li $t2, 40
	Loopt:
		beq $t1, $t2, fim_initiro
		sw $zero, 0($t0)
		addi $t0, $t0, 4
		addi $t1, $t1, 1
		j Loopt
	fim_initiro:
	li $t1, 0
	Loopi:
		beq $t1, 40, fim_loopi
		sw $zero, tiros_inim_ativos($t1)
		sw $zero, tiros_inim3_ativos($t1)
		addi $t1, $t1, 4
		j Loopi
	fim_loopi:

Loop:
	li $v0, 30
	syscall
	lw $t0, t_frame
	sw $a0, t_frame
	sub $t0, $a0, $t0
	bgez $t0, dt_pos
	li $t0, 0
dt_pos:
	ble $t0, DT_MAX, dt_ok
	li $t0, DT_MAX
dt_ok:
	move $a0, $t0
	la $a1, vel_jog
	la $a2, acc_jog
	la $a3, passos_jog
	jal calc_passos
	la $a1, vel_inim
	la $a2, acc_inim
	la $a3, passos_inim
	jal calc_passos
	la $a1, vel_mira
	la $a2, acc_mira
	la $a3, passos_mira
	jal calc_passos
	la $a1, vel_bola
	la $a2, acc_bola
	la $a3, passos_bola
	jal calc_passos

	jal atualizartiro

	lw $t0, contador_dup
	blez $t0, sem_dup
	addi $t0, $t0, -1
	sw $t0, contador_dup
	bnez $t0, sem_dup
	lw $t1, bolas_x
	lw $t3, bolas_dx
	lw $t6, bolas_xf
	sw $t6, bolas_xf+4
	li $t4, 256
	bgtz $t3, dup_dx_ok
	li $t4, -256
	dup_dx_ok:
	li $t2, 12
	li $t5, 1
	sw $t1, bolas_x+4
	sw $t2, bolas_y+4
	sw $t4, bolas_dx+4
	sw $t5, bolas_dy+4
	sw $t5, bolas_ativa+4
	sem_dup:

	jal controle_horda
	jal atualizarinimigos

	lw $t0, bolas_ativa
	beqz $t0, sem_bola1
	li $a3, 0
	jal atualizarbola
	sem_bola1:
	lw $t0, bolas_ativa+4
	beqz $t0, sem_bola2
	li $a3, 4
	jal atualizarbola
	sem_bola2:
	jal bolha_vida_atualizar
	jal laser_atualizar

	li $a0, 1
	la $a1, inim_tiros
	la $a2, tiros_inim_ativos
	la $a3, cd_inim
	jal inimigos_atirar
	li $a0, COR_TIRO2
	la $a1, inim_tiros
	la $a2, tiros_inim_ativos
	la $a3, forma_baixo
	jal atualizar_tiros_inim
	li $t0, VERMELHOS_ATIRAM
	bnez $t0, com_tiro3
	lw $t0, spr_tab
	lw $t0, 8($t0)
	la $t1, spr_lula
	beq $t0, $t1, sem_tiro3
com_tiro3:
	li $a0, 2
	la $a1, inim3_tiros
	la $a2, tiros_inim3_ativos
	la $a3, cd_inim3
	jal inimigos_atirar
sem_tiro3:
	li $a0, COR_TIRO3
	la $a1, inim3_tiros
	la $a2, tiros_inim3_ativos
	la $a3, forma_3x3
	jal atualizar_tiros_inim
	jal mira_atirar
	jal mira_atualizar
	jal desenhar_vida
	jal atualizar_timer
	jal desenhar_simbolo_pausa

	lw $t0, contador_5s
	addi $t0, $t0, -1
	bgtz $t0, salva_tempo_5s
	lw $t1, pontuacao
	addi $t1, $t1, 5
	sw $t1, pontuacao
	li $t0, 167
salva_tempo_5s:
	sw $t0, contador_5s
	jal desenhar_placar

	li $v0, 30
	syscall
	lw $t0, t_frame
	sub $t0, $a0, $t0
	li $a0, FRAME_MS
	sub $a0, $a0, $t0
	bgtz $a0, lp_dorme
	li $a0, 1
lp_dorme:
	li $v0, 32
	syscall

	lui $10, 0xFFFF
	lw  $11, 0($10)
	andi $11, $11, 1
	beq $11, $zero, Loop
	lw $8,4($10)
	beq $8, 100, movedirn
	beq $8, 97, moveesqn
	beq $8, 32, criartiro
	beq $8, 112, ir_pausa
	beq $8, 80, ir_pausa
	j Loop

ir_pausa:
	jal pausar
	j Loop

movedirn:
	li $a0, 6
	jal moverraq
	j Loop

moveesqn:
	li $a0, -6
	jal moverraq
	j Loop

calc_passos:
	lw $t1, 0($a1)
	mul $t1, $t1, $a0
	lw $t2, 0($a2)
	add $t1, $t1, $t2
	li $t2, 1000
	div $t1, $t2
	mflo $t3
	mfhi $t4
	ble $t3, PASSOS_MAX, cp_ok
	li $t3, PASSOS_MAX
	li $t4, 0
cp_ok:
	sw $t3, 0($a3)
	sw $t4, 0($a2)
	jr $ra

procuraativo:
	la $t0, ativos
	li $t1, 0
	loopprocura:
		beq $t1, 40, semespaco
		sll $t2,$t1,2
		add $t3,$t0,$t2
		lw $t4, 0($t3)
		beq $t4, $zero, achou
		addi $t1, $t1, 1
		j loopprocura
	achou:
		move $v0,$t1
		jr $ra
	semespaco:
		li $v0, -1
		jr $ra

criartiro:
	li $v0, 30
	syscall
	lw $t0, t_tiro_jog
	sub $t0, $a0, $t0
	blt $t0, CD_TIRO_JOGADOR_MS, Loop
	li $t1, 0
	li $t2, 0
ct_conta:
	beq $t2, 160, ct_conta_fim
	lw $t3, ativos($t2)
	add $t1, $t1, $t3
	addi $t2, $t2, 4
	j ct_conta
ct_conta_fim:
	bge $t1, MAX_TIROS_JOGADOR, Loop
	sw $a0, t_tiro_jog
	jal procuraativo
	bltz $v0, Loop
	sll $t2, $v0, 2
	lw $t3, raq_x
	addi $t3, $t3, 10
	sll $t3, $t3, 2
	li $t4, RAQ_Y_ACIMA
	sll $t4, $t4, 10
	add $t3, $t3, $t4
	lui $t4, 0x1004
	add $t3, $t3, $t4
	sw $t3, tiros($t2)
	li $t4, 1
	sw $t4, ativos($t2)
	move $v0, $t3
	li $v1, 0xFFFF00
	la $a3, forma_cima
	jal proj_desenhar
	j Loop

atualizartiro:
	lw $t0, passos_jog
	bnez $t0, at_anda
	jr $ra
at_anda:
	addi $sp, $sp, -4
	sw $ra, 0($sp)
	li $t1,0
	loop_tiros:
		beq $t1, 40, fim_tiros
		sll $t2, $t1, 2
		lw $t3, ativos($t2)
		beq $t3, $zero, proximo_tiro
		lw $t4, tiros($t2)

		move $v0, $t4
		li $v1, 0xFFFF00
		la $a3, forma_cima
		jal proj_apagar
		lw $t3, passos_jog
	tj_passo:
		addi $t4, $t4, -1024
		li $t6, 0x10040000
		blt $t4, $t6, desativar_tiro

		sub $t7, $t4, $t6
		srl $a0, $t7, 10
		sw $t4, tiros($t2)
		andi $t8, $t7, 1023
		srl $a1, $t8, 2

		addi $sp, $sp, -16
		sw $t1, 0($sp)
		sw $t2, 4($sp)
		sw $t4, 8($sp)
		sw $t3, 12($sp)
		jal checar_colisao
		lw $t3, 12($sp)
		lw $t4, 8($sp)
		lw $t2, 4($sp)
		lw $t1, 0($sp)
		addi $sp, $sp, 16
		bnez $v0, desativar_tiro
		addi $t3, $t3, -1
		bgtz $t3, tj_passo

		move $v0, $t4
		li $v1, 0xFFFF00
		la $a3, forma_cima
		jal proj_desenhar
		j proximo_tiro
	desativar_tiro:
		sw $zero, ativos($t2)
	proximo_tiro:
		addi $t1,$t1,1
		j loop_tiros
	fim_tiros:
		lw $ra, 0($sp)
		addi $sp, $sp, 4
		jr $ra

pintar_fundo_ret:
	sll $t0, $a1, 10
	sll $t1, $a0, 2
	add $t0, $t0, $t1
	lui $t1, 0x1004
	add $t0, $t0, $t1
	move $t1, $a1
	move $t2, $a3
	la $t7, bg_buf
	li $t6, CEN_END
	sub $t7, $t7, $t6
pfr_lin:
	blez $t2, pfr_fim
	move $t3, $t0
	move $t4, $a2
	blt $t1, CEN_Y, pfr_cor
	add $t6, $t3, $t7
pfr_colbuf:
	blez $t4, pfr_prox
	lw $t5, 0($t6)
	sw $t5, 0($t3)
	addi $t3, $t3, 4
	addi $t6, $t6, 4
	addi $t4, $t4, -1
	j pfr_colbuf
pfr_cor:
	sll $t5, $t1, 2
	lw $t5, bg_cor($t5)
pfr_col:
	blez $t4, pfr_prox
	sw $t5, 0($t3)
	addi $t3, $t3, 4
	addi $t4, $t4, -1
	j pfr_col
pfr_prox:
	addi $t0, $t0, 1024
	addi $t1, $t1, 1
	addi $t2, $t2, -1
	j pfr_lin
pfr_fim:
	jr $ra

pintar_fundo:
	li $a0, 0
	li $a1, 0
	li $a2, 256
	li $a3, ALT
	j pintar_fundo_ret

criar_cenario:
	addi $sp, $sp, -4
	sw $ra, 0($sp)
	la $t0, bg_buf
	li $t1, CEN_Y
cc_lin:
	bge $t1, ALT, cc_corais
	sll $t2, $t1, 2
	lw $t2, bg_cor($t2)
	li $t3, 256
cc_col:
	sw $t2, 0($t0)
	addi $t0, $t0, 4
	addi $t3, $t3, -1
	bgtz $t3, cc_col
	addi $t1, $t1, 1
	j cc_lin
cc_corais:
	la $s2, corais
cc_prox:
	lw $a2, 0($s2)
	beqz $a2, cc_fim
	lw $a0, 4($s2)
	lw $a1, 8($s2)
	lw $t0, 4($a2)
	sub $a1, $a1, $t0
	addi $a1, $a1, 1
	jal carimbar_cenario
	addi $s2, $s2, 12
	j cc_prox
cc_fim:
	lw $ra, 0($sp)
	addi $sp, $sp, 4
	jr $ra

carimbar_cenario:
	lw $t0, 0($a2)
	lw $t1, 4($a2)
	addi $t2, $a2, 8
	li $t3, CEN_Y
	sub $t3, $a1, $t3
	sll $t3, $t3, 10
	sll $t4, $a0, 2
	add $t3, $t3, $t4
	la $t4, bg_buf
	add $t3, $t3, $t4
cs_lin:
	blez $t1, cs_fim
	move $t7, $t3
	move $t8, $t0
cs_col:
	lw $t9, 0($t2)
	beqz $t9, cs_pula
	sw $t9, 0($t7)
cs_pula:
	addi $t2, $t2, 4
	addi $t7, $t7, 4
	addi $t8, $t8, -1
	bgtz $t8, cs_col
	addi $t3, $t3, 1024
	addi $t1, $t1, -1
	j cs_lin
cs_fim:
	jr $ra

desenhar_sprite_opaco:
	lw $t0, 0($a2)
	lw $t1, 4($a2)
	addi $t2, $a2, 8
	sll $t3, $a1, 10
	sll $t4, $a0, 2
	add $t3, $t3, $t4
	lui $t4, 0x1004
	add $t3, $t3, $t4
	la $a0, bg_buf
	li $t4, CEN_END
	sub $a0, $a0, $t4
	sll $t6, $t0, 2
	li $v0, 4
	beqz $a3, dso_lin
	li $v0, -4
dso_lin:
	blez $t1, dso_fim
	sll $t5, $a1, 2
	lw $t5, bg_cor($t5)
	move $t7, $t3
	move $t8, $t2
	beqz $a3, dso_ini
	add $t8, $t2, $t6
	addi $t8, $t8, -4
dso_ini:
	move $v1, $t0
dso_col:
	lw $t9, 0($t8)
	bnez $t9, dso_pinta
	move $t9, $t5
	blt $a1, CEN_Y, dso_pinta
	add $t9, $t7, $a0
	lw $t9, 0($t9)
dso_pinta:
	sw $t9, 0($t7)
	add $t8, $t8, $v0
	addi $t7, $t7, 4
	addi $v1, $v1, -1
	bgtz $v1, dso_col
	add $t2, $t2, $t6
	addi $t3, $t3, 1024
	addi $a1, $a1, 1
	addi $t1, $t1, -1
	j dso_lin
dso_fim:
	jr $ra

desenhar_sprite_transp:
	lw $t0, 0($a2)
	lw $t1, 4($a2)
	addi $t2, $a2, 8
	sll $t3, $a1, 10
	sll $t4, $a0, 2
	add $t3, $t3, $t4
	lui $t4, 0x1004
	add $t3, $t3, $t4
dst_lin:
	blez $t1, dst_fim
	move $t7, $t3
	move $v1, $t0
dst_col:
	lw $t9, 0($t2)
	beqz $t9, dst_pula
	sw $t9, 0($t7)
dst_pula:
	addi $t2, $t2, 4
	addi $t7, $t7, 4
	addi $v1, $v1, -1
	bgtz $v1, dst_col
	addi $t3, $t3, 1024
	addi $t1, $t1, -1
	j dst_lin
dst_fim:
	jr $ra

apagar_sprite:
	lw $t0, 0($a2)
	lw $t1, 4($a2)
	addi $t2, $a2, 8
	sll $t3, $a1, 10
	sll $t4, $a0, 2
	add $t3, $t3, $t4
	lui $t4, 0x1004
	add $t3, $t3, $t4
aps_lin:
	blez $t1, aps_fim
	move $t7, $t3
	move $v1, $t0
aps_col:
	lw $t9, 0($t2)
	beqz $t9, aps_pula
	cor_fundo($t5, $t7)
	sw $t5, 0($t7)
aps_pula:
	addi $t2, $t2, 4
	addi $t7, $t7, 4
	addi $v1, $v1, -1
	bgtz $v1, aps_col
	addi $t3, $t3, 1024
	addi $t1, $t1, -1
	j aps_lin
aps_fim:
	jr $ra

desenharraquete:
	lw $t4, raq_x
	li $t5, RAQ_Y
	sll $t5, $t5, 10
	sll $t4, $t4, 2
	add $t4, $t4, $t5
	lui $t6, 0x1004
	add $t4, $t4, $t6
	li $t7, 0
	li $t9, RAQ_W
	loopraq:
		beq $t7, $t9, fimraq
		sw $a1, 0($t4)
		addi $t4, $t4, 4
		addi $t7, $t7, 1
		j loopraq
	fimraq:
	jr $ra

desenhar_jogador:
	addi $sp, $sp, -4
	sw $ra, 0($sp)
	li $a1, COR_RAQ
	jal desenharraquete
	lw $t0, coelho_dir
	bnez $t0, dj_esq
	lw $a0, raq_x
	li $a1, COELHO_Y
	li $a2, 3
	li $a3, COELHO_H
	jal pintar_fundo_ret
	lw $a0, raq_x
	addi $a0, $a0, 3
	j dj_desenha
dj_esq:
	lw $a0, raq_x
	li $a1, COELHO_Y
	li $a2, 0
	li $a3, COELHO_H
	jal pintar_fundo_ret
	lw $a0, raq_x
	addi $a0, $a0, 17
	li $a1, COELHO_Y
	li $a2, 3
	li $a3, COELHO_H
	jal pintar_fundo_ret
	lw $a0, raq_x
	addi $a0, $a0, 0
dj_desenha:
	li $a1, COELHO_Y
	lw $a2, skin_atual
	sll $a2, $a2, 2
	lw $a2, skin_tab($a2)
	lw $a3, coelho_dir
	jal desenhar_sprite_opaco
	lw $ra, 0($sp)
	addi $sp, $sp, 4
	jr $ra

moverraq:
	addi $sp, $sp, -12
	sw $ra, 0($sp)
	lw $t0, raq_x
	add $t1, $t0, $a0
	bgez $t1, mr_okesq
	li $t1, 0
	mr_okesq:
	ble $t1, RAQ_MAX, mr_okdir
	li $t1, RAQ_MAX
	mr_okdir:
	li $t2, 0
	bgez $a0, mr_dir_ok
	li $t2, 1
	mr_dir_ok:
	lw $t3, coelho_dir
	bne $t1, $t0, mr_redesenha
	beq $t2, $t3, fim_moverraq
	mr_redesenha:
	sw $t1, 4($sp)
	sw $t2, 8($sp)
	move $a0, $t0
	li $a1, RAQ_Y
	li $a2, RAQ_W
	li $a3, JOGADOR_H
	jal pintar_fundo_ret
	lw $t1, 4($sp)
	lw $t2, 8($sp)
	sw $t1, raq_x
	sw $t2, coelho_dir
	jal desenhar_jogador
	fim_moverraq:
	lw $ra, 0($sp)
	addi $sp, $sp, 12
	jr $ra

atualizarbola:
	addi $sp, $sp, -16
	sw $ra, 0($sp)

	lw $t0, bolas_x($a3)
	lw $s5, bolas_xf($a3)
	lw $t1, bolas_y($a3)
	lw $t2, bolas_dx($a3)
	lw $t3, bolas_dy($a3)
	sw $t0, 4($sp)
	sw $t1, 8($sp)
	sw $a3, 12($sp)

	lw $t4, passos_bola
	blez $t4, b_salva
b_subpasso:
	add $s6, $s5, $t2
	sra $t5, $s6, 8
	add $t6, $t1, $t3

	blez $t3, b_semraquete
	addi $t7, $t6, 8
	bne $t7, RAQ_Y, b_semraquete
	lw $t7, raq_x
	addi $t8, $t5, 8
	blt $t8, $t7, b_semraquete
	addi $t8, $t7, 19
	bgt $t5, $t8, b_semraquete

	li $t3, -1
	addi $t9, $t5, 4
	addi $t8, $t7, 7
	blt $t9, $t8, b_raqesq
	addi $t8, $t7, 13
	bge $t9, $t8, b_raqdir
	j b_raqfim
	b_raqesq:
		li $t2, -1
		j b_raqfim
	b_raqdir:
		li $t2, 1
	b_raqfim:
	jal sortearmag
	add $s6, $s5, $t2
	sra $t5, $s6, 8
	add $t6, $t1, $t3

	b_semraquete:
	bgez $t5, b_pdir
	li $t2, 1
	jal sortearmag
	add $s6, $s5, $t2
	sra $t5, $s6, 8
	j b_ptopo
	b_pdir:
	ble $t5, BOLA_XMAX, b_ptopo
	li $t2, -1
	jal sortearmag
	add $s6, $s5, $t2
	sra $t5, $s6, 8
	b_ptopo:
	bge $t6, TOPO, b_limx
	li $t3, 1
	add $t6, $t1, $t3
	jal sortearmag
	add $s6, $s5, $t2
	sra $t5, $s6, 8
	b_limx:
	bgez $t5, b_limx2
	li $t5, 0
	li $s6, 128
	b_limx2:
	ble $t5, BOLA_XMAX, b_pbaixo
	li $t5, BOLA_XMAX
	li $s6, 63360
	b_pbaixo:
	bgt $t6, BOLA_YMAX, b_fimjogo

	move $t0, $t5
	move $s5, $s6
	move $t1, $t6
	addi $t4, $t4, -1
	bgtz $t4, b_subpasso

	b_salva:
	sw $t0, bolas_x($a3)
	sw $s5, bolas_xf($a3)
	sw $t1, bolas_y($a3)
	sw $t2, bolas_dx($a3)
	sw $t3, bolas_dy($a3)
	move $t5, $t0
	move $t6, $t1

	lw $a0, 4($sp)
	lw $a1, 8($sp)
	move $a2, $t5
	move $a3, $t6
	jal apagar_bolha_dif

	lw $a3, 12($sp)
	lw $t1, 8($sp)
	lw $t6, bolas_y($a3)
	addi $t7, $t1, 8
	bge $t7, RAQ_Y, b_redesenha
	addi $t7, $t6, 8
	blt $t7, RAQ_Y, b_inimigos
	b_redesenha:
	jal desenhar_jogador

	b_inimigos:
	lw $a0, 4($sp)
	lw $a1, 8($sp)
	jal redesenhar_inimigos_sob

	lw $a3, 12($sp)
	lw $a0, bolas_x($a3)
	lw $a1, bolas_y($a3)
	la $a2, spr_bolha
	jal desenhar_sprite_transp

	lw $ra, 0($sp)
	addi $sp, $sp, 16
	jr $ra

	b_fimjogo:
	sw $zero, bolas_ativa($a3)
	lw $a0, 4($sp)
	lw $a1, 8($sp)
	la $a2, spr_bolha
	jal apagar_sprite
	jal desenhar_jogador
	lw $t0, bolas_ativa
	lw $t1, bolas_ativa+4
	or $t0, $t0, $t1
	bnez $t0, b_saiu
	lw $t7, vida_jogador
	lw $t0, horda_espera
	blez $t0, b_perde
	lw $t0, horda
	blt $t0, 2, b_perde
	j b_renasce
b_perde:
	li $t8, PERDA_BOLA
	sub $t7, $t7, $t8
	bgtz $t7, b_renasce
	sw $zero, vida_jogador
	jal desenhar_vida
	j tela_derrota
b_renasce:
	sw $t7, vida_jogador
	li $t0, 124
	sw $t0, bolas_x
	li $t0, 31872
	sw $t0, bolas_xf
	li $t0, 150
	sw $t0, bolas_y
	li $t0, 256
	sw $t0, bolas_dx
	li $t0, -1
	sw $t0, bolas_dy
	li $t0, 1
	sw $t0, bolas_ativa
	li $a0, 124
	li $a1, 150
	la $a2, spr_bolha
	jal desenhar_sprite_transp
	j b_saiu
	b_saiu:
	lw $ra, 0($sp)
	addi $sp, $sp, 16
	jr $ra

apagar_bolha_dif:
	sub $v0, $a0, $a2
	sub $v1, $a1, $a3
	la $t0, spr_bolha
	addi $t0, $t0, 8
	li $t1, 0
abd_lin:
	beq $t1, BOLA_H, abd_fim
	li $t2, 0
abd_col:
	beq $t2, BOLA_H, abd_proxlin
	lw $t3, 0($t0)
	beqz $t3, abd_prox
	add $t4, $t2, $v0
	add $t5, $t1, $v1
	sltiu $t6, $t4, BOLA_H
	beqz $t6, abd_apaga
	sltiu $t6, $t5, BOLA_H
	beqz $t6, abd_apaga
	sll $t6, $t5, 3
	add $t6, $t6, $t5
	add $t6, $t6, $t4
	sll $t6, $t6, 2
	la $t7, spr_bolha
	add $t6, $t6, $t7
	lw $t6, 8($t6)
	bnez $t6, abd_prox
abd_apaga:
	add $t7, $a1, $t1
	add $t8, $a0, $t2
	sll $t9, $t7, 10
	sll $t8, $t8, 2
	add $t9, $t9, $t8
	lui $t8, 0x1004
	add $t9, $t9, $t8
	cor_fundo($t8, $t9)
	sw $t8, 0($t9)
abd_prox:
	addi $t0, $t0, 4
	addi $t2, $t2, 1
	j abd_col
abd_proxlin:
	addi $t1, $t1, 1
	j abd_lin
abd_fim:
	jr $ra

redesenhar_inimigos_sob:
	addi $sp, $sp, -4
	sw $ra, 0($sp)
	move $s3, $a0
	move $s4, $a1
	li $s2, 0
ris_loop:
	lw $t0, inim_total
	bge $s2, $t0, ris_fim
	sll $t1, $s2, 2
	lw $t0, inimigos_ativo($t1)
	beqz $t0, ris_prox
	lw $t2, inimigos_x($t1)
	lw $t3, inimigos_y($t1)
	addi $t4, $s3, 8
	bgt $t2, $t4, ris_prox
	addi $t4, $t2, 8
	blt $t4, $s3, ris_prox
	addi $t4, $s4, 8
	bgt $t3, $t4, ris_prox
	addi $t4, $t3, 7
	blt $t4, $s4, ris_prox
	lw $t0, inim_npl
	div $s2, $t0
	mflo $t0
	sll $t0, $t0, 2
	lw $t4, spr_tab
	add $t4, $t4, $t0
	lw $a2, 0($t4)
	move $a0, $t2
	move $a1, $t3
	li $a3, 0
	jal desenhar_sprite_opaco
ris_prox:
	addi $s2, $s2, 1
	j ris_loop
ris_fim:
	lw $ra, 0($sp)
	addi $sp, $sp, 4
	jr $ra

sortearmag:
	li $v0, 42
	li $a0, 0
	li $a1, 4
	syscall
	li $v1, 256
	blt $a0, 2, sm_magok
	li $v1, 320
	beq $a0, 2, sm_magok
	li $v1, 384
	sm_magok:
	bgtz $t2, sm_sinalok
	sub $v1, $zero, $v1
	sm_sinalok:
	move $t2, $v1
	jr $ra

inicializarinimigos:
	addi $sp, $sp, -4
	sw $ra, 0($sp)
	li $s2, 0
loop_inicializarinimigos:
	lw $t0, inim_total
	bge $s2, $t0, fim_inicializarinimigos
	lw $t5, inim_npl
	div $s2, $t5
	mflo $t6
	mfhi $t7
	sll $s3, $s2, 2

	lw $t8, inim_dxcol
	mul $t8, $t7, $t8
	lw $t0, inim_x0
	add $t8, $t8, $t0
	sw $t8, inimigos_x($s3)
	li $t9, INIM_DY
	mul $t9, $t6, $t9
	addi $t9, $t9, INIM_Y0
	sw $t9, inimigos_y($s3)
	li $t0, 1
	sw $t0, inimigos_hp($s3)
	sw $t0, inimigos_ativo($s3)

	sll $t6, $t6, 2
	lw $t0, spr_tab
	add $t0, $t0, $t6
	lw $a2, 0($t0)
	move $a0, $t8
	move $a1, $t9
	li $a3, 0
	jal desenhar_sprite_opaco

	addi $s2, $s2, 1
	j loop_inicializarinimigos
fim_inicializarinimigos:
	lw $t0, inim_total
	sw $t0, inim_vivos
	li $t0, 1
	sw $t0, inimigos_sen
	li $v0, 30
	syscall
	sw $a0, inim_t_ult
	lw $ra, 0($sp)
	addi $sp, $sp, 4
	jr $ra

controle_horda:
	lw $t0, horda_espera
	blez $t0, ch_fim
	addi $t0, $t0, -1
	sw $t0, horda_espera
	bgtz $t0, ch_fim
	lw $t0, horda
	bge $t0, 2, tela_vitoria
	addi $t0, $t0, 1
	sw $t0, horda
	li $t0, H2_NPL
	sw $t0, inim_npl
	li $t0, H2_TOTAL
	sw $t0, inim_total
	li $t0, H2_X0
	sw $t0, inim_x0
	li $t0, H2_DX
	sw $t0, inim_dxcol
	li $t0, H2_VEL
	sw $t0, inim_vel
	li $t0, H2_PASSO_MIN
	sw $t0, inim_passo_min
	li $t0, H2_VEL_JOG
	sw $t0, vel_jog
	li $t0, H2_VEL_INIM
	sw $t0, vel_inim
	li $t0, H2_VEL_MIRA
	sw $t0, vel_mira
	li $t0, H2_CD_RETO
	sw $t0, cd_val_reto2
	li $t0, H2_CD_RETO3
	sw $t0, cd_val_reto3
	li $t0, H2_CD_MIRA
	sw $t0, cd_val_mira
	la $t0, spr_inim2
	sw $t0, spr_tab
	j inicializarinimigos
ch_fim:
	jr $ra

atualizarinimigos:
	lw $t0, inim_vivos
	blez $t0, ai_sai
	li $v0, 30
	syscall
	lw $t0, inim_t_ult
	sub $t1, $a0, $t0
	lw $t2, inim_vel
	mul $t3, $t1, $t2
	li $t4, 1000
	div $t3, $t4
	mflo $t3
	lw $t5, inim_passo_min
	blt $t3, $t5, ai_sai
	li $t5, INIM_PASSO_MAX
	ble $t3, $t5, ai_tempo
	li $t3, INIM_PASSO_MAX
	sw $a0, inim_t_ult
	j ai_passo_ok
ai_tempo:
	mul $t6, $t3, $t4
	div $t6, $t2
	mflo $t6
	add $t0, $t0, $t6
	sw $t0, inim_t_ult
ai_passo_ok:
	li $t6, 9999
	li $t7, -1
	lw $t9, inim_total
	li $t4, 0
ai_lim_loop:
	bge $t4, $t9, ai_lim_fim
	sll $t5, $t4, 2
	lw $t8, inimigos_ativo($t5)
	beqz $t8, ai_lim_prox
	lw $t8, inimigos_x($t5)
	bge $t8, $t6, ai_lim_max
	move $t6, $t8
ai_lim_max:
	ble $t8, $t7, ai_lim_prox
	move $t7, $t8
ai_lim_prox:
	addi $t4, $t4, 1
	j ai_lim_loop
ai_lim_fim:
	lw $t1, inimigos_sen
	bltz $t1, ai_esq
	blt $t7, INIM_LIM_DIR, ai_dir_ok
	li $t1, -1
	sw $t1, inimigos_sen
	j ai_esq
ai_dir_ok:
	li $t0, INIM_LIM_DIR
	sub $t0, $t0, $t7
	j ai_espaco
ai_esq:
	bgt $t6, INIM_LIM_ESQ, ai_esq_ok
	li $t1, 1
	sw $t1, inimigos_sen
	j ai_dir_ok
ai_esq_ok:
	li $t0, INIM_LIM_ESQ
	sub $t0, $t6, $t0
ai_espaco:
	ble $t3, $t0, ai_passo_final
	move $t3, $t0
ai_passo_final:
	blez $t3, ai_sai
	sw $t3, inim_passo

	addi $sp, $sp, -4
	sw $ra, 0($sp)
	li $s2, 0
loop_atualizarinimigos:
	lw $t0, inim_total
	bge $s2, $t0, fim_atualizarinimigos
	sll $s3, $s2, 2
	lw $t0, inimigos_ativo($s3)
	beqz $t0, proximo_atualizarinimigos

	lw $t1, inim_npl
	div $s2, $t1
	mflo $t1
	sll $t1, $t1, 2
	lw $t0, spr_tab
	add $t0, $t0, $t1
	lw $s4, 0($t0)

	lw $a0, inimigos_x($s3)
	lw $t3, inimigos_sen
	lw $a2, inim_passo
	bgtz $t3, ai_apaga
	addi $a0, $a0, INIM_W
	sub $a0, $a0, $a2
ai_apaga:
	lw $a1, inimigos_y($s3)
	li $a3, INIM_H
	jal pintar_fundo_ret

	lw $t2, inimigos_x($s3)
	lw $t3, inimigos_sen
	lw $t5, inim_passo
	mul $t3, $t3, $t5
	add $a0, $t2, $t3
	sw $a0, inimigos_x($s3)
	lw $a1, inimigos_y($s3)
	move $a2, $s4
	li $a3, 0
	jal desenhar_sprite_opaco

proximo_atualizarinimigos:
	addi $s2, $s2, 1
	j loop_atualizarinimigos
fim_atualizarinimigos:
	lw $ra, 0($sp)
	addi $sp, $sp, 4
ai_sai:
	jr $ra

checar_colisao:
	addi $sp, $sp, -4
	sw $ra, 0($sp)
	li $t4, 0
loop_colisao:
	lw $t7, inim_total
	bge $t4, $t7, sem_colisao
	sll $t5, $t4, 2
	lw $t7, inimigos_ativo($t5)
	beqz $t7, proximo_inimigo_colisao
	lw $t8, inimigos_x($t5)
	lw $t9, inimigos_y($t5)
	sub $t7, $a1, $t8
	bltz $t7, proximo_inimigo_colisao
	bge $t7, INIM_W, proximo_inimigo_colisao
	sub $t7, $a0, $t9
	bltz $t7, proximo_inimigo_colisao
	bge $t7, INIM_H, proximo_inimigo_colisao

	lw $t7, inimigos_hp($t5)
	addi $t7, $t7, -1
	sw $t7, inimigos_hp($t5)
	bgtz $t7, inimigoaindavivo
	sw $zero, inimigos_ativo($t5)
	lw $t7, pontuacao
	addi $t7, $t7, 10
	sw $t7, pontuacao
	lw $t7, inim_vivos
	addi $t7, $t7, -1
	sw $t7, inim_vivos
	bgtz $t7, cc_apaga
	li $t7, HORDA_ESPERA
	lw $t6, horda
	blt $t6, 2, cc_espera
	li $t7, VITORIA_ESPERA
cc_espera:
	sw $t7, horda_espera
cc_apaga:
	move $a0, $t8
	move $a1, $t9
	li $a2, INIM_W
	li $a3, INIM_H
	jal pintar_fundo_ret
inimigoaindavivo:
	li $v0, 1
	j fim_checar_colisao
proximo_inimigo_colisao:
	addi $t4, $t4, 1
	j loop_colisao
sem_colisao:
	li $v0, 0
fim_checar_colisao:
	lw $ra, 0($sp)
	addi $sp, $sp, 4
	jr $ra

inimigos_atirar:
	lw $t0, 0($a3)
	blez $t0, ia_pode
	addi $t0, $t0, -1
	sw $t0, 0($a3)
	jr $ra
ia_pode:
	move $t1, $a0
	move $v1, $a1
	li $t2, 0
ia_slot:
	beq $t2, 40, ia_fim
	add $t4, $a2, $t2
	lw $t5, 0($t4)
	beqz $t5, ia_sorteia
	addi $t2, $t2, 4
	j ia_slot
ia_sorteia:
	li $v0, 42
	li $a0, 0
	lw $a1, inim_npl
	syscall
	move $t6, $a0
	lw $t8, inim_npl
	mul $t3, $t1, $t8
	li $t7, 0
ia_busca:
	beq $t7, $t8, ia_fim
	add $t9, $t3, $t6
	sll $t0, $t9, 2
	lw $t0, inimigos_ativo($t0)
	bnez $t0, ia_atira
	addi $t6, $t6, 1
	blt $t6, $t8, ia_prox
	li $t6, 0
ia_prox:
	addi $t7, $t7, 1
	j ia_busca
ia_atira:
	sll $t0, $t9, 2
	lw $t5, inimigos_x($t0)
	lw $t6, inimigos_y($t0)
	addi $t5, $t5, INIM_MEIO
	addi $t6, $t6, INIM_H
	addi $t6, $t6, 2
	sll $t6, $t6, 10
	sll $t5, $t5, 2
	add $t5, $t5, $t6
	lui $t6, 0x1004
	add $t5, $t6, $t5
	add $t0, $v1, $t2
	sw $t5, 0($t0)
	li $t0, 1
	sw $t0, 0($t4)
	li $t7, COR_TIRO2
	beq $t1, 1, ia_cor
	li $t7, COR_TIRO3
ia_cor:
	addi $sp, $sp, -4
	sw $ra, 0($sp)
	move $t3, $a3
	move $v0, $t5
	move $v1, $t7
	la $a3, forma_baixo
	beq $t1, 1, ia_forma_ok
	la $a3, forma_3x3
	ia_forma_ok:
	jal proj_desenhar
	move $a3, $t3
	lw $ra, 0($sp)
	addi $sp, $sp, 4
ia_cd:
	lw $t0, cd_val_reto2
	beq $t1, 1, ia_cd_ok
	lw $t0, cd_val_reto3
ia_cd_ok:
	sw $t0, 0($a3)
ia_fim:
	jr $ra

atualizar_tiros_inim:
	lw $t0, passos_inim
	bnez $t0, ati_anda
	jr $ra
ati_anda:
	addi $sp, $sp, -4
	sw $ra, 0($sp)
	li $t1, 0
	move $t7, $a0
	move $t2, $a3
tiro_inimigo_loop:
	beq $t1, 40, ati_fim
	add $t0, $a2, $t1
	lw $t3, 0($t0)
	beqz $t3, ati_prox
	add $t4, $a1, $t1
	lw $t5, 0($t4)

	move $v0, $t5
	move $v1, $t7
	move $a3, $t2
	jal proj_apagar
	lw $t3, passos_inim
ati_passo:
	addi $t5, $t5, 1024
	li $t6, 0x1006E000
	bge $t5, $t6, ati_desativa

	li $t6, 0x10040000
	sub $t6, $t5, $t6
	srl $t9, $t6, 10
	bne $t9, RAQ_Y, ati_errou

	andi $t6, $t6, 1023
	srl $t6, $t6, 2
	li $t9, 0
	la $t8, forma_3x3
	bne $t2, $t8, ati_margem_ok
	li $t9, 1
ati_margem_ok:
	lw $t8, raq_x
	add $a0, $t6, $t9
	blt $a0, $t8, ati_errou
	sub $a0, $t6, $t9
	addi $t8, $t8, RAQ_W
	bge $a0, $t8, ati_errou

	j ati_acertou

ati_errou:
	addi $t3, $t3, -1
	bgtz $t3, ati_passo

	sw $t5, 0($t4)
	move $v0, $t5
	move $v1, $t7
	move $a3, $t2
	jal proj_desenhar
	j ati_prox

ati_acertou:
	lw $t6, vida_jogador
	addi $t6, $t6, -1
	sw $t6, vida_jogador
	blez $t6, fim_jogador
ati_desativa:
	sw $zero, 0($t0)
ati_prox:
	addi $t1, $t1, 4
	j tiro_inimigo_loop
ati_fim:
	lw $ra, 0($sp)
	addi $sp, $sp, 4
	jr $ra

fim_jogador:
	jal desenhar_vida
	j tela_derrota

bolha_vida_atualizar:
	addi $sp, $sp, -4
	sw $ra, 0($sp)
	lw $t0, bv_ativa
	bnez $t0, bv_cai
	lw $t0, vida_jogador
	li $t1, VIDAS_MAX
	bge $t0, $t1, bv_fim
	lw $t0, bv_cd
	addi $t0, $t0, -1
	sw $t0, bv_cd
	bgtz $t0, bv_fim
	li $v0, 42
	li $a0, 0
	li $a1, 248
	syscall
	sw $a0, bv_x
	li $t0, TOPO
	sw $t0, bv_y
	sw $t0, bv_yant
	li $t0, 1
	sw $t0, bv_ativa
	lw $a0, bv_x
	lw $a1, bv_y
	la $a2, spr_bolha_vida
	jal desenhar_sprite_transp
	j bv_fim
bv_cai:
	lw $t0, passos_bola
	blez $t0, bv_fim
	lw $t1, bv_x
	lw $t2, bv_y
	lw $t3, raq_x
	move $t4, $t2
bv_passo:
	addi $t2, $t2, 1
	addi $t5, $t2, 8
	blt $t5, RAQ_Y, bv_prox
	addi $t6, $t1, 8
	blt $t6, $t3, bv_prox
	addi $t6, $t3, 19
	bgt $t1, $t6, bv_prox
	j bv_pegou
bv_prox:
	bgt $t2, BOLA_YMAX, bv_sumiu
	addi $t0, $t0, -1
	bgtz $t0, bv_passo
	sw $t2, bv_y
	sw $t4, bv_yant
	move $a0, $t1
	move $a1, $t4
	la $a2, spr_bolha_vida
	jal apagar_sprite
	lw $a0, bv_x
	lw $a1, bv_yant
	jal redesenhar_inimigos_sob
	lw $a0, bv_x
	lw $a1, bv_y
	la $a2, spr_bolha_vida
	jal desenhar_sprite_transp
	j bv_fim
bv_pegou:
	move $a0, $t1
	move $a1, $t4
	la $a2, spr_bolha_vida
	jal apagar_sprite
	jal desenhar_jogador
	sw $zero, bv_ativa
	li $t0, BV_ESPERA
	sw $t0, bv_cd
	lw $t0, vida_jogador
	addi $t0, $t0, 1
	li $t1, VIDAS_MAX
	ble $t0, $t1, bv_vida_ok
	li $t0, VIDAS_MAX
bv_vida_ok:
	sw $t0, vida_jogador
	j bv_fim
bv_sumiu:
	move $a0, $t1
	move $a1, $t4
	la $a2, spr_bolha_vida
	jal apagar_sprite
	sw $zero, bv_ativa
	li $t0, BV_ESPERA
	sw $t0, bv_cd
bv_fim:
	lw $ra, 0($sp)
	addi $sp, $sp, 4
	jr $ra

desenhar_vida:
	lw $t0, vida_jogador
	lw $t1, vida_desenhada
	bne $t0, $t1, dv_muda
	jr $ra
dv_muda:
	addi $sp, $sp, -4
	sw $ra, 0($sp)
	sw $t0, vida_desenhada
	li $s2, 0
dv_loop:
	beq $s2, 5, dv_fim
	li $a0, 10
	mul $a0, $s2, $a0
	addi $a0, $a0, ESTRELA_X0
	li $a1, ESTRELA_Y
	lw $t0, vida_jogador
	bge $s2, $t0, dv_apaga
	la $a2, spr_estrela
	li $a3, 0
	jal desenhar_sprite_opaco
	j dv_prox
dv_apaga:
	li $a2, 9
	li $a3, 9
	jal pintar_fundo_ret
dv_prox:
	addi $s2, $s2, 1
	j dv_loop
dv_fim:
	lw $ra, 0($sp)
	addi $sp, $sp, 4
	jr $ra

desenhar_placar:
	addi $sp, $sp, -4
	sw $ra, 0($sp)
	lw $t0, pontuacao
	li $t1, 9999
	ble $t0, $t1, dp_ok
	move $t0, $t1
dp_ok:
	li $t2, 10
	div $t0, $t2
	mfhi $s4
	mflo $t0
	div $t0, $t2
	mfhi $s5
	mflo $t0
	div $t0, $t2
	mfhi $s6
	mflo $s7
	move $a0, $s7
	li $a1, 236
	jal desenhar_digito
	move $a0, $s6
	li $a1, 240
	jal desenhar_digito
	move $a0, $s5
	li $a1, 244
	jal desenhar_digito
	move $a0, $s4
	li $a1, 248
	jal desenhar_digito
	lw $ra, 0($sp)
	addi $sp, $sp, 4
	jr $ra

desenhar_digito:
	la $t0, font_digitos
	sll $t1, $a0, 2
	add $t0, $t0, $t1
	lw $t2, 0($t0)
	li $t3, 3
	sll $t3, $t3, 10
	sll $t4, $a1, 2
	add $t3, $t3, $t4
	lui $t4, 0x1004
	add $t3, $t3, $t4
	li $t5, 14
	li $t6, 0
dd_linha:
	beq $t6, 5, dd_fim
	addi $t0, $t6, 3
	sll $t0, $t0, 2
	lw $t0, bg_cor($t0)
	li $t7, 0
	move $t8, $t3
dd_coluna:
	beq $t7, 3, dd_prox_lin
	srlv $t9, $t2, $t5
	andi $t9, $t9, 1
	move $v0, $t0
	beqz $t9, dd_pinta
	li $v0, 0xFFFFFF
dd_pinta:
	sw $v0, 0($t8)
	addi $t8, $t8, 4
	addi $t5, $t5, -1
	addi $t7, $t7, 1
	j dd_coluna
dd_prox_lin:
	addi $t3, $t3, 1024
	addi $t6, $t6, 1
	j dd_linha
dd_fim:
	jr $ra

mira_atirar:
	lw $t0, tempo_seg
	blt $t0, TEMPO_MIRA, ma_fim
	lw $t0, cd_mira
	blez $t0, ma_pode
	addi $t0, $t0, -1
	sw $t0, cd_mira
	jr $ra

ma_pode:
	li $t1, 0
ma_slot:
	beq $t1, 10, ma_fim
	sll $t2, $t1, 2
	lw $t3, mira_est($t2)
	beqz $t3, ma_sorteia
	addi $t1, $t1, 1
	j ma_slot

ma_sorteia:
	li $v0, 42
	li $a0, 0
	lw $a1, inim_npl
	syscall
	move $t6, $a0
	li $t7, 0
	lw $t9, inim_npl
ma_busca:
	beq $t7, $t9, ma_fim
	sll $t0, $t6, 2
	lw $t3, inimigos_ativo($t0)
	bnez $t3, ma_atira
	addi $t6, $t6, 1
	blt $t6, $t9, ma_prox
	li $t6, 0
ma_prox:
	addi $t7, $t7, 1
	j ma_busca

ma_atira:
	sll $t0, $t6, 2
	lw $t4, inimigos_x($t0)
	lw $t5, inimigos_y($t0)
	addi $t4, $t4, INIM_MEIO
	addi $t5, $t5, INIM_H
	sll $t4, $t4, 8
	sll $t5, $t5, 8
	sw $t4, mira_x($t2)
	sw $t5, mira_y($t2)
	li $t3, 1
	sw $t3, mira_est($t2)
	lw $t0, cd_val_mira
	sw $t0, cd_mira
ma_fim:
	jr $ra

mira_atualizar:
	lw $t0, passos_mira
	bnez $t0, mu_anda
	jr $ra
mu_anda:
	addi $sp, $sp, -4
	sw $ra, 0($sp)
	li $t1,0
mu_loop:
	beq $t1, 10, mu_fim
	sll $t2, $t1, 2
	lw $t3, mira_est($t2)
	beqz $t3, mu_prox
	lw $t4, mira_x($t2)
	lw $t5, mira_y($t2)

	sra $t6, $t4, 8
	sra $t7, $t5, 8
	sll $t8, $t7, 10
	sll $t9, $t6, 2
	add $t8, $t8, $t9
	lui $t9, 0x1004
	add $t8, $t8, $t9
	move $v0, $t8
	li $v1, 0x8080FF
	la $a3, forma_mira
	jal proj_apagar

	lw $t0, passos_mira
mu_passo:
	lw $t3, mira_est($t2)
	li $a0, 2
	beq $t3, $a0, mu_vetor

	addi $t5, $t5, 256
	sra $t7, $t5, 8
	blt $t7, Y_MIRA, mu_checa

	sra $t6, $t4, 8
	lw $t8, raq_x
	addi $t8, $t8, 10
	sub $t8, $t8, $t6
	li $t9, RAQ_Y
	sub $t9, $t9, $t7
	move $a0, $t8
	bgez $a0, mu_abs
	neg $a0, $a0
mu_abs:
	move $a1, $t9
	bge $a1, $a0, mu_n_ok
	move $a1, $a0
mu_n_ok:
	sll $t8, $t8, 8
	div $t8, $a1
	mflo $t8
	sll $t9, $t9, 8
	div $t9, $a1
	mflo $t9
	sw $t9, mira_vy($t2)
	sw $t8, mira_vx($t2)
	li $t3, 2
	sw $t3, mira_est($t2)
	j mu_checa

mu_vetor:
	lw $t8, mira_vx($t2)
	lw $t9, mira_vy($t2)
	add $t4, $t4, $t8
	add $t5, $t5, $t9

mu_checa:
	sra $t6, $t4, 8
	sra $t7, $t5, 8
	bltz $t6, mu_desativa
	bgt $t6, 254, mu_desativa
	bge $t7, ALT_MAX, mu_desativa

	addi $t8, $t7, 1
	blt $t8, RAQ_Y, mu_passo_prox
	bgt $t7, RAQ_Y, mu_passo_prox
	lw $t8, raq_x
	addi $t9, $t6, 1
	blt $t9, $t8, mu_passo_prox
	addi $t8, $t8, 19
	bgt $t6, $t8, mu_passo_prox
	lw $t8, vida_jogador
	addi $t8, $t8, -1
	sw $t8, vida_jogador
	blez $t8, fim_jogador
	j mu_desativa

mu_passo_prox:
	addi $t0, $t0, -1
	bgtz $t0, mu_passo
	sw $t4, mira_x($t2)
	sw $t5, mira_y($t2)
	sll $t8, $t7, 10
	sll $t9, $t6, 2
	add $t8, $t8, $t9
	lui $t9, 0x1004
	add $t8, $t9, $t8
	move $v0, $t8
	li $v1, 0x8080FF
	la $a3, forma_mira
	jal proj_desenhar
	j mu_prox

mu_desativa:
	sw $zero, mira_est($t2)
mu_prox:
	addi $t1, $t1, 1
	j mu_loop
mu_fim:
	lw $ra, 0($sp)
	addi $sp, $sp, 4
	jr $ra

proj_desenhar:
	addi $sp, $sp, -12
	sw $s5, 0($sp)
	sw $s6, 4($sp)
	sw $s7, 8($sp)
	lw $s5, 0($a3)
	addi $s6, $a3, 4
pj_d_loop:
	blez $s5, pj_d_fim
	lw $s7, 0($s6)
	add $s7, $s7, $v0
	lw $t9, 0($s7)
	cor_fundo($t8, $s7)
	bne $t9, $t8, pj_d_prox
	sw $v1, 0($s7)
pj_d_prox:
	addi $s6, $s6, 4
	addi $s5, $s5, -1
	j pj_d_loop
pj_d_fim:
	lw $s5, 0($sp)
	lw $s6, 4($sp)
	lw $s7, 8($sp)
	addi $sp, $sp, 12
	jr $ra

proj_apagar:
	addi $sp, $sp, -12
	sw $s5, 0($sp)
	sw $s6, 4($sp)
	sw $s7, 8($sp)
	lw $s5, 0($a3)
	addi $s6, $a3, 4
pj_a_loop:
	blez $s5, pj_a_fim
	lw $s7, 0($s6)
	add $s7, $s7, $v0
	lw $t9, 0($s7)
	bne $t9, $v1, pj_a_prox
	cor_fundo($t8, $s7)
	sw $t8, 0($s7)
pj_a_prox:
	addi $s6, $s6, 4
	addi $s5, $s5, -1
	j pj_a_loop
pj_a_fim:
	lw $s5, 0($sp)
	lw $s6, 4($sp)
	lw $s7, 8($sp)
	addi $sp, $sp, 12
	jr $ra

laser_pintar:
	lw $t0, laser_y0
	sll $t1, $t0, 10
	sll $t2, $a0, 2
	add $t1,$t1,$t2
	lui $t2,0x1004
	add $t1,$t1,$t2
	li $t2, RAQ_Y
	sub $t2, $t2, $t0

lp_lin:
	blez $t2, lp_fim
	move $t3, $t1
	move $t4, $a2

lp_col:
	lw $t5, 0($t3)
	beqz $a3, lp_apaga
	cor_fundo($t6, $t3)
	bne $t5, $t6, lp_prox
	sw $a1, 0($t3)
	j lp_prox
lp_apaga:
	bne $t5,$a1, lp_prox
	cor_fundo($t6,$t3)
	sw $t6, 0($t3)

lp_prox:
	addi $t3, $t3, 4
	addi $t4, $t4, -1
	bgtz $t4, lp_col
 	addi $t1, $t1, 1024
 	addi $t2, $t2, -1
 	j lp_lin
 lp_fim:
 	jr $ra

 laser_atualizar:
 	addi $sp, $sp, -4
 	sw $ra, 0($sp)
 	li $v0, 30
 	syscall
 	move $t9, $a0
 	lw $t8, laser_est
 	lw $t7, laser_t
 	sub $t7, $t9, $t7

 	bnez $t8, la_est1
 	lw $t0, tempo_seg
 	blt $t0, TEMPO_LASER, la_fim
 	lw $t0, inim_vivos
 	blez $t0, la_fim
 	lw $t0, horda
 	bgt $t0, 1, la_fim
 	blt $t7, LASER_CD_MS, la_fim
 	li $v0, 42
 	li $a0, 0
 	lw $t1, inim_npl
 	sll $t2, $t1, 1
 	move $a1, $t1
 	syscall
 	add $t0, $a0, $t2
 	add $t1, $t2, $t1
 	li $t5, 0
 la_busca:
 	beq $t5, 6, la_fim
 	sll $t3, $t0, 2
 	lw $t4, inimigos_ativo($t3)
 	bnez $t4, la_achou
 	addi $t5, $t5, 1
 	addi $t0 $t0, 1
 	blt $t0, $t1, la_busca
 	move $t0,$t2
 	j la_busca

 la_achou:
 	sw $t0, laser_sh
 	lw $t5, inimigos_x($t3)
 	lw $t6, inimigos_y($t3)
 	addi $t5, $t5, 3
 	addi $t6, $t6, INIM_H
 	sw $t5, laser_x
 	sw $t6, laser_y0
 	sw $zero, laser_acertou
 	li $t0,1
 	sw $t0, laser_est
 	sw $t9,laser_t
 	j la_fim
 la_est1:
 	bne $t8, 1, la_est2
 	lw $a0, laser_x
 	li $a1, COR_AVISO
 	li $a2, 3
 	li $a3, 0
 	jal laser_pintar
 	li $t0, LASER_AVISO_MS
 	bge $t7, $t0, la_dispara
 	li $t0, LASER_TRAVA_INI
 	bge $t7, $t0, la_trava
 	lw $t1, laser_sh
 	sll $t1, $t1, 2
 	lw $t2, inimigos_ativo($t1)
 	beqz $t2, la_cancela
 	lw $t2, inimigos_x($t1)
 	addi $t2, $t2, 3
 	sw $t2, laser_x

 la_seg_ok:
 	srl $t0, $t7, 8
 	andi $t0, $t0, 1
 	bnez $t0, la_fim
 	lw $a0, laser_x
 	addi $a0, $a0, 1
 	li $a1, COR_AVISO
 	li $a2, 1
 	li $a3,1
 	jal laser_pintar
 	 j la_fim
 la_trava:
 	srl $t0, $t7, 5
 	andi $t0, $t0, 1
 	bnez $t0, la_fim
 	lw $a0, laser_x
 	li $a1, COR_AVISO
 	li $a2, 3
 	li $a3, 1
 	jal laser_pintar
 	j la_fim
 la_dispara:
 	li $t0, 2
 	sw $t0, laser_est
 	sw $t9, laser_t
 	li $t7, 0
 la_est2:
 	lw $t1, laser_sh
 	sll $t1, $t1, 2
 	lw $t2, inimigos_ativo($t1)
 	beqz $t2, la_cancela
 	lw $a0, laser_x
 	li $a1, COR_LASER
 	li $a2, LASER_W
 	li $a3, 1
 	jal laser_pintar
 	lw $t0, laser_acertou
 	bnez $t0, la_dur
 	lw $t1, raq_x
 	lw $t2, laser_x
 	addi $t3, $t2, 2
 	addi $t4, $t1, 19
 	blt $t4, $t2, la_dur
 	bgt $t1, $t3, la_dur
 	li $t0, 1
 	sw $t0, laser_acertou
 	lw $t0, vida_jogador
 	addi $t0, $t0, -1
 	sw $t0, vida_jogador
 	blez $t0, fim_jogador

 la_dur:
 	li $t0, LASER_DISP_MS
 	blt $t7, $t0, la_fim
 	lw $a0, laser_x
 	li $a1, COR_LASER
 	li $a2, LASER_W
 	li $a3, 0
 	jal laser_pintar
 	sw $zero, laser_est
 	sw $t9, laser_t

  la_cancela:
 	lw $a0, laser_x
 	li $a1, COR_AVISO
 	li $a2, 3
 	li $a3, 0
 	jal laser_pintar
 	lw $a0, laser_x
 	li $a1, COR_LASER
 	li $a2, LASER_W
 	li $a3, 0
 	jal laser_pintar
 	sw $zero, laser_est
 	sw $t9, laser_t
 	j la_fim
 la_fim:
 	lw $ra, 0($sp)
 	addi $sp, $sp, 4
 	jr $ra

timer_iniciar:
	li $v0, 30
	syscall
	sw $a0, laser_t
	sw $zero, laser_est
	sw $a0, t_inicio
	addi $t0, $a0, -10000
	sw $t0, t_tiro_jog
	sw $zero, tempo_seg
	jr $ra

atualizar_timer:
	addi $sp, $sp, -4
	sw $ra, 0($sp)
	li $v0, 30
	syscall
	lw $t0, t_inicio
	sub $t0, $a0, $t0
	li $t1, 1000
	div $t0, $t1
	mflo $t0
	li $t1, 5999
	ble $t0, $t1, at_ok
	move $t0, $t1
at_ok:
	sw $t0, tempo_seg
	li $t1, 60
	div $t0, $t1
	mflo $t2
	mfhi $t3
	li $t4, 10
	div $t2, $t4
	mflo $s4
	mfhi $s5
	div $t3, $t4
	mflo $s6
	mfhi $s7
	move $a0, $s4
	li $a1, 120
	jal desenhar_digito
	move $a0, $s5
	li $a1, 124
	jal desenhar_digito
	move $a0, $s6
	li $a1, 130
	jal desenhar_digito
	move $a0, $s7
	li $a1, 134
	jal desenhar_digito
	li $t0, 0xFFFFFF
	lui $t1, 0x1004
	sw $t0, 4608($t1)
	sw $t0, 6656($t1)
	lw $ra, 0($sp)
	addi $sp, $sp, 4
	jr $ra

desenhar_simbolo_pausa:
	addi $sp, $sp, -4
	sw $ra, 0($sp)
	li $a0, 226
	li $a1, 3
	li $a2, 2
	li $a3, 5
	li $v1, 0xFFFFFF
	jal mn_retangulo
	li $a0, 230
	li $a1, 3
	li $a2, 2
	li $a3, 5
	li $v1, 0xFFFFFF
	jal mn_retangulo
	lw $ra, 0($sp)
	addi $sp, $sp, 4
	jr $ra

# =====================================================================================
# PARTE 2 - MENU INICIAL E ESCRITA DE TEXTO (usados por todos os modos)
# =====================================================================================
# REGISTRADORES NESTE MODO:
#   $a0 = x / texto / letra, $a1 = x ou y, $a2 = largura ou y, $a3 = altura ou escala, $v1 = cor
#   mn_texto: $s6 = ponteiro na letra atual do texto, $s7 = x da próxima letra
#   menu: $t2 = tecla lida (ESPAÇO/ENTER começa)
#
# CONSTANTES (.eqv) USADAS AQUI:
#   COR_RAQ = 0x00FFFF: cor da raquete (corrente de água ciano)
#   COR_TITULO = 0xFF9EC4: rosa do título BUNNY
#
# VARIÁVEIS E TABELAS (.data) USADAS AQUI:
#   spr_bolha: SPRITE [AQUA PONG]: bolha = a bola do Aqua Pong (também aparece no menu de modos)
#   font_letras: letras 5 x 5 (25 bits por letra): 0=P 1=O 2=N 3=G 4=W 5=R 6=L 7=D 8=A 9=Y 10=E
#                11=S 12=C 13=U 14=M 15=I 16=T 17=V 18=B 19=F 20=H 21=X 22=Q 23=espaço 24=J
#   txt_play: texto "PLAY"
#   txt_espaco: texto "ESPACO"
#   skin_atual: coelho escolhido no guarda-roupa (0..4)
#   skin_tab: endereço do sprite de cada coelho do guarda-roupa
#   txt_bunny: BUNNY
#   txt_inbits: IN BITS
# =====================================================================================
menu:
	addi $sp, $sp, -4
	sw $ra, 0($sp)
	jal pintar_fundo

	la $a0, txt_bunny
	li $a1, 70
	li $a2, 24
	li $a3, 4
	li $v1, COR_TITULO
	jal mn_texto
	la $a0, txt_inbits
	li $a1, 46
	li $a2, 50
	li $a3, 4
	li $v1, 0x7ADDE3
	jal mn_texto

	li $a0, 88
	li $a1, 86
	li $a2, 80
	li $a3, 28
	li $v1, 0x808080
	jal mn_retangulo
	li $a0, 90
	li $a1, 88
	li $a2, 76
	li $a3, 24
	li $v1, 0xFFA07A
	jal mn_retangulo
	la $a0, txt_play
	li $a1, 105
	li $a2, 95
	li $a3, 2
	li $v1, 0x000000
	jal mn_texto

	la $a0, txt_espaco
	li $a1, 110
	li $a2, 121
	li $a3, 1
	li $v1, 0xC0C0C0
	jal mn_texto

	li $a0, 124
	li $a1, 136
	la $a2, spr_bolha
	jal desenhar_sprite_transp
	li $a0, 118
	li $a1, 150
	li $a2, 20
	li $a3, 1
	li $v1, COR_RAQ
	jal mn_retangulo
	li $a0, 121
	li $a1, 151
	lw $a2, skin_atual
	sll $a2, $a2, 2
	lw $a2, skin_tab($a2)
	li $a3, 0
	jal desenhar_sprite_opaco

mn_espera:
	li $a0, 30
	li $v0, 32
	syscall
	lui $t0, 0xFFFF
	lw $t1, 0($t0)
	andi $t1, $t1, 1
	beqz $t1, mn_espera
	lw $t2, 4($t0)
	beq $t2, 32, mn_comecar
	beq $t2, 10, mn_comecar
	beq $t2, 13, mn_comecar
	j mn_espera

mn_comecar:
	jal pintar_fundo
	lw $ra, 0($sp)
	addi $sp, $sp, 4
	jr $ra

mn_retangulo:
	sll $t0, $a1, 10
	sll $t1, $a0, 2
	add $t0, $t0, $t1
	lui $t1, 0x1004
	add $t0, $t0, $t1
	move $t2, $a3
mnr_linha:
	blez $t2, mnr_fim
	move $t3, $t0
	move $t4, $a2
mnr_coluna:
	blez $t4, mnr_prox
	sw $v1, 0($t3)
	addi $t3, $t3, 4
	addi $t4, $t4, -1
	j mnr_coluna
mnr_prox:
	addi $t0, $t0, 1024
	addi $t2, $t2, -1
	j mnr_linha
mnr_fim:
	jr $ra

mn_letra:
	la $t0, font_letras
	sll $t1, $a0, 2
	add $t0, $t0, $t1
	lw $t2, 0($t0)
	sll $t3, $a2, 10
	sll $t4, $a1, 2
	add $t3, $t3, $t4
	lui $t4, 0x1004
	add $t3, $t3, $t4
	li $t5, 0
	li $t0, 24
mnl_linha:
	beq $t5, 5, mnl_fim
	li $t6, 0
mnl_sub:
	beq $t6, $a3, mnl_proxlinha
	move $t4, $t3
	move $t8, $t0
	li $t7, 0
mnl_col:
	beq $t7, 5, mnl_subfim
	srlv $t1, $t2, $t8
	andi $t1, $t1, 1
	beqz $t1, mnl_vazio
	li $t9, 0
mnl_pix:
	beq $t9, $a3, mnl_colprox
	sw $v1, 0($t4)
	addi $t4, $t4, 4
	addi $t9, $t9, 1
	j mnl_pix
mnl_vazio:
	sll $t1, $a3, 2
	add $t4, $t4, $t1
mnl_colprox:
	addi $t8, $t8, -1
	addi $t7, $t7, 1
	j mnl_col
mnl_subfim:
	addi $t3, $t3, 1024
	addi $t6, $t6, 1
	j mnl_sub
mnl_proxlinha:
	addi $t0, $t0, -5
	addi $t5, $t5, 1
	j mnl_linha
mnl_fim:
	jr $ra

mn_texto:
	addi $sp, $sp, -4
	sw $ra, 0($sp)
	move $s6, $a0
	move $s7, $a1
mnt_loop:
	lb $a0, 0($s6)
	bltz $a0, mnt_fim
	move $a1, $s7
	jal mn_letra
	sll $t0, $a3, 2
	sll $t1, $a3, 1
	add $t0, $t0, $t1
	add $s7, $s7, $t0
	addi $s6, $s6, 1
	j mnt_loop
mnt_fim:
	lw $ra, 0($sp)
	addi $sp, $sp, 4
	jr $ra

# =====================================================================================
# PARTE 3 - PAUSA, TELA DE VITÓRIA/DERROTA E REINÍCIO (3 modos)
# =====================================================================================
# REGISTRADORES NESTE MODO:
#   pausa_copiar: $a0 = 0 salva / 1 restaura; pausar: $t2 = tecla lida, $t0 = ms que ficou pausado
#   tela de fim (tela_derrota/tela_vitoria): $s4 = cor da borda e $s5 = cor do fundo do botão, $t2 = tecla lida
#   reiniciar_jogo / tela_fim: $sp volta para 0x7FFFEFFC; $t0 = modo_atual
#
# CONSTANTES (.eqv) USADAS AQUI:
#   H1_VEL_JOG = 100: velocidade dos tiros do jogador na 1ª horda (px/s)
#   H1_VEL_INIM = 66: velocidade dos tiros retos dos inimigos na 1ª horda (px/s)
#   H1_VEL_MIRA = 66: velocidade dos teleguiados na 1ª horda (px/s)
#   CD_TIRO_RETO = 40: frames entre os tiros retos da 2ª fileira na 1ª horda (era 50)
#   CD_TIRO_MIRA = 80: frames entre os tiros teleguiados na 1ª horda (era 100)
#   BV_ESPERA = 300: quadros (~9 s) até cair a próxima bolha de vida (só conta com vida <
#                    VIDAS_MAX)
#   H1_VEL = 33: velocidade da 1ª horda em pixels por segundo (= 1 px a cada 30 ms)
#   H1_PASSO_MIN = 2: a 1ª horda anda de 2 em 2 pixels
#   INIM_X0 = 43: X da 1ª coluna (formação centralizada: (256 - (5*32 + 9)) / 2)
#   INIM_DX = 32: distância entre colunas (sprite de 9 px + 23 px de espaço)
#   CD_TIRO_RETO3 = 48: frames entre os tiros retos da 3ª fileira na 1ª horda (era 60)
#   MODO_BITFALL = 1: 1 = Bit Fall (chuva de meteoros)
#   MODO_BOUNCE = 2: 2 = Bunny Bounce (equilibrar bolas)
#
# VARIÁVEIS E TABELAS (.data) USADAS AQUI:
#   laser_est: estado do laser: 0 = espera, 1 = aviso, 2 = atirando
#   laser_t: relógio (ms) do início do estado atual do laser
#   horda: número da horda
#   inim_npl: inimigos por fileira
#   inim_total: total de inimigos (3 fileiras)
#   inim_x0: X da 1ª coluna
#   inim_dxcol: distância entre colunas
#   inim_vel: velocidade da formação (pixels por segundo)
#   inim_passo_min: só anda quando acumulou pelo menos esse tanto de pixels
#   inim_t_ult: relógio (ms) do último passo da formação
#   horda_espera: contagem regressiva (quadros) até a próxima horda; 0 = sem espera
#   spr_tab: sprite de cada fileira na horda atual
#   inimigos_sen: sentido da formação: -1 = esquerda, 1 = direita
#   spr_inim: sprites da 1ª horda: baiacu, água-viva, lula
#   bolas_x: x de cada bola (bola 1, bola 2)
#   bolas_y: y de cada bola (bola 1, bola 2)
#   bolas_dx: dx em ponto fixo 8.8: +256 = 1 px para a direita (módulo 1,0 / 1,25 / 1,5)
#   bolas_xf: X em ponto fixo 8.8 (124 * 256 + 128 = meio do pixel 124)
#   bolas_dy: -1 = sobe, 1 = desce
#   bolas_ativa: 1 = bola em jogo, 0 = inexistente/caiu
#   contador_dup: quadros até a bola duplicar (667 = ~20 s)
#   vida_jogador: vidas restantes do jogador
#   vida_desenhada: vida que está desenhada no HUD (-1 = redesenhar)
#   bv_ativa: 1 = tem uma bolha de vida caindo
#   bv_cd: contagem regressiva (quadros) até a próxima bolha
#   cd_inim: quadros até o próximo tiro da 2ª fileira
#   cd_inim3: quadros até o próximo tiro da 3ª fileira
#   raq_x: x da ponta esquerda da raquete
#   coelho_dir: 0 = coelho olhando para a direita, 1 = olhando para a esquerda (espelhado)
#   pontuacao: pontuação do Aqua Pong
#   contador_5s: quadros até o próximo bônus de +5 pontos (167 = 5 s)
#   mira_est: 0 = livre, 1 = descendo reto, 2 = seguindo o vetor
#   cd_mira: quadros até o próximo teleguiado poder nascer
#   t_inicio: relógio do sistema (ms) no começo da partida, já descontando o tempo pausado
#   t_pausa: relógio do sistema (ms) no instante em que pausou
#   tempo_seg: segundos de partida (usado no timer e para liberar os teleguiados)
#   pausa_sel: opção da tela de pausa: 0 = RESUME, 1 = REINICIAR
#   vel_jog: velocidade dos tiros do jogador (px/s)
#   vel_inim: velocidade dos tiros retos dos inimigos (px/s)
#   vel_mira: velocidade dos teleguiados (px/s)
#   cd_val_reto2: quadros entre tiros retos da 2ª fileira (na horda atual)
#   cd_val_reto3: quadros entre tiros retos da 3ª fileira (na horda atual)
#   cd_val_mira: quadros entre teleguiados (na horda atual)
#   derrota_sel: 0 = REINICIAR, 1 = MENU INICIAL
#   fim_tipo: 0 = tela de derrota, 1 = tela de vitória
#   txt_espaco: texto "ESPACO"
#   txt_pausa: texto "PAUSA"
#   txt_resume: texto "RESUME"
#   txt_reiniciar: texto "REINICIAR"
#   txt_ws: texto "WS"
#   txt_derrota: DERROTA
#   txt_vitoria: VITORIA
#   txt_menu_ini: MENU
#   pausa_buf: guarda o fundo que fica embaixo do painel de pausa
#   modo_atual: MODO_AQUA / MODO_BITFALL / MODO_BOUNCE
# =====================================================================================
pausa_copiar:
	la $t0, pausa_buf
	lui $t1, 0x1004
	li $t2, 55536
	add $t1, $t1, $t2
	li $t3, 76
pcp_linha:
	beqz $t3, pcp_fim
	move $t4, $t1
	li $t5, 136
pcp_col:
	beqz $t5, pcp_prox
	bnez $a0, pcp_restaura
	lw $t6, 0($t4)
	sw $t6, 0($t0)
	j pcp_avanca
pcp_restaura:
	lw $t6, 0($t0)
	sw $t6, 0($t4)
pcp_avanca:
	addi $t0, $t0, 4
	addi $t4, $t4, 4
	addi $t5, $t5, -1
	j pcp_col
pcp_prox:
	addi $t1, $t1, 1024
	addi $t3, $t3, -1
	j pcp_linha
pcp_fim:
	jr $ra

pausa_desenhar:
	addi $sp, $sp, -4
	sw $ra, 0($sp)
	li $a0, 60
	li $a1, 54
	li $a2, 136
	li $a3, 76
	li $v1, 0xFFFFFF
	jal mn_retangulo
	li $a0, 62
	li $a1, 56
	li $a2, 132
	li $a3, 72
	li $v1, 0x001830
	jal mn_retangulo
	la $a0, txt_pausa
	li $a1, 99
	li $a2, 61
	li $a3, 2
	li $v1, 0xFFFF00
	jal mn_texto

	lw $t0, pausa_sel
	li $s4, 0x808080
	li $s5, 0x202020
	bnez $t0, pd_b1
	li $s4, 0xFFFF00
	li $s5, 0x008000
pd_b1:
	li $a0, 88
	li $a1, 78
	li $a2, 80
	li $a3, 14
	move $v1, $s4
	jal mn_retangulo
	li $a0, 90
	li $a1, 80
	li $a2, 76
	li $a3, 10
	move $v1, $s5
	jal mn_retangulo
	la $a0, txt_resume
	li $a1, 110
	li $a2, 82
	li $a3, 1
	li $v1, 0xFFFFFF
	jal mn_texto

	lw $t0, pausa_sel
	li $s4, 0x808080
	li $s5, 0x202020
	beqz $t0, pd_b2
	li $s4, 0xFFFF00
	li $s5, 0x008000
pd_b2:
	li $a0, 88
	li $a1, 96
	li $a2, 80
	li $a3, 14
	move $v1, $s4
	jal mn_retangulo
	li $a0, 90
	li $a1, 98
	li $a2, 76
	li $a3, 10
	move $v1, $s5
	jal mn_retangulo
	la $a0, txt_reiniciar
	li $a1, 101
	li $a2, 100
	li $a3, 1
	li $v1, 0xFFFFFF
	jal mn_texto

	la $a0, txt_ws
	li $a1, 98
	li $a2, 116
	li $a3, 1
	li $v1, 0x808080
	jal mn_texto
	la $a0, txt_espaco
	li $a1, 124
	li $a2, 116
	li $a3, 1
	li $v1, 0x808080
	jal mn_texto
	lw $ra, 0($sp)
	addi $sp, $sp, 4
	jr $ra

pausar:
	addi $sp, $sp, -4
	sw $ra, 0($sp)
	li $v0, 30
	syscall
	sw $a0, t_pausa
	li $a0, 0
	jal pausa_copiar
	sw $zero, pausa_sel
	jal pausa_desenhar
pz_espera:
	li $a0, 30
	li $v0, 32
	syscall
	lui $t0, 0xFFFF
	lw $t1, 0($t0)
	andi $t1, $t1, 1
	beqz $t1, pz_espera
	lw $t2, 4($t0)
	beq $t2, 119, pz_cima
	beq $t2, 87, pz_cima
	beq $t2, 115, pz_baixo
	beq $t2, 83, pz_baixo
	beq $t2, 112, pz_resume
	beq $t2, 80, pz_resume
	beq $t2, 32, pz_confirma
	beq $t2, 10, pz_confirma
	beq $t2, 13, pz_confirma
	j pz_espera
pz_cima:
	sw $zero, pausa_sel
	jal pausa_desenhar
	j pz_espera
pz_baixo:
	li $t0, 1
	sw $t0, pausa_sel
	jal pausa_desenhar
	j pz_espera
pz_confirma:
	lw $t0, pausa_sel
	bnez $t0, pz_reiniciar
pz_resume:
	li $a0, 1
	jal pausa_copiar
	li $v0, 30
	syscall
	lw $t0, t_pausa
	sub $t0, $a0, $t0
	lw $t1, t_inicio
	add $t1, $t1, $t0
	sw $t1, t_inicio
	lw $t1, inim_t_ult
	add $t1, $t1, $t0
	sw $t1, inim_t_ult
	lw $t1, laser_t
	add $t1, $t1, $t0
	sw $t1, laser_t
	lw $ra, 0($sp)
	addi $sp, $sp, 4
	jr $ra
pz_reiniciar:
	j reiniciar_jogo

reiniciar_jogo:
	li $sp, 0x7FFFEFFC
	lw $t0, modo_atual
	beq $t0, MODO_BITFALL, bf_inicio
	beq $t0, MODO_BOUNCE, bb_inicio
	jal resetar_estado_jogo
	j inicio

tela_vitoria:
	li $t0, 1
	sw $t0, fim_tipo
	j tela_fim
tela_derrota:
	sw $zero, fim_tipo
tela_fim:
	li $sp, 0x7FFFEFFC
	sw $zero, derrota_sel

td_desenhar:
	li $a0, 48
	li $a1, 37
	li $a2, 160
	li $a3, 110
	li $v1, 0xFF0000
	lw $t0, fim_tipo
	beqz $t0, td_borda
	li $v1, 0xFFD700
td_borda:
	jal mn_retangulo
	li $a0, 50
	li $a1, 39
	li $a2, 156
	li $a3, 106
	li $v1, 0x001830
	jal mn_retangulo

	la $a0, txt_derrota
	li $v1, 0xFF0000
	lw $t0, fim_tipo
	beqz $t0, td_titulo
	la $a0, txt_vitoria
	li $v1, 0xFFD700
td_titulo:
	li $a1, 66
	li $a2, 47
	li $a3, 3
	jal mn_texto

	lw $t0, derrota_sel
	li $s4, 0x808080
	li $s5, 0x202020
	bnez $t0, td_btn_menu
	li $s4, 0xFFFF00
	li $s5, 0x008000
td_btn_menu:
	li $a0, 78
	li $a1, 77
	li $a2, 100
	li $a3, 16
	move $v1, $s4
	jal mn_retangulo
	li $a0, 80
	li $a1, 79
	li $a2, 96
	li $a3, 12
	move $v1, $s5
	jal mn_retangulo
	la $a0, txt_reiniciar
	li $a1, 101
	li $a2, 82
	li $a3, 1
	li $v1, 0xFFFFFF
	jal mn_texto

	lw $t0, derrota_sel
	li $s4, 0x808080
	li $s5, 0x202020
	beqz $t0, td_desenha_btn2
	li $s4, 0xFFFF00
	li $s5, 0x008000
td_desenha_btn2:
	li $a0, 78
	li $a1, 99
	li $a2, 100
	li $a3, 16
	move $v1, $s4
	jal mn_retangulo
	li $a0, 80
	li $a1, 101
	li $a2, 96
	li $a3, 12
	move $v1, $s5
	jal mn_retangulo
	la $a0, txt_menu_ini
	li $a1, 116
	li $a2, 104
	li $a3, 1
	li $v1, 0xFFFFFF
	jal mn_texto

	la $a0, txt_ws
	li $a1, 98
	li $a2, 127
	li $a3, 1
	li $v1, 0x808080
	jal mn_texto
	la $a0, txt_espaco
	li $a1, 124
	li $a2, 127
	li $a3, 1
	li $v1, 0x808080
	jal mn_texto

td_espera:
	li $a0, 30
	li $v0, 32
	syscall
	lui $t0, 0xFFFF
	lw $t1, 0($t0)
	andi $t1, $t1, 1
	beqz $t1, td_espera
	lw $t2, 4($t0)
	beq $t2, 119, td_cima
	beq $t2, 87, td_cima
	beq $t2, 115, td_baixo
	beq $t2, 83, td_baixo
	beq $t2, 32, td_confirma
	beq $t2, 10, td_confirma
	beq $t2, 13, td_confirma
	j td_espera

td_cima:
	sw $zero, derrota_sel
	j td_desenhar
td_baixo:
	li $t0, 1
	sw $t0, derrota_sel
	j td_desenhar
td_confirma:
	lw $t0, derrota_sel
	beqz $t0, reiniciar_jogo
	jal resetar_estado_jogo
	j main

resetar_estado_jogo:
	sw $zero, laser_est
	addi $sp, $sp, -4
	sw $ra, 0($sp)
	jal pintar_fundo
	li $t0, 124
	sw $t0, bolas_x
	sw $zero, bolas_x+4
	li $t0, 31872
	sw $t0, bolas_xf
	sw $zero, bolas_xf+4
	li $t0, 150
	sw $t0, bolas_y
	sw $zero, bolas_y+4
	li $t0, 256
	sw $t0, bolas_dx
	sw $zero, bolas_dx+4
	li $t0, 1
	sw $t0, bolas_ativa
	sw $zero, bolas_ativa+4
	li $t0, -1
	sw $t0, bolas_dy
	sw $zero, bolas_dy+4
	li $t0, 667
	sw $t0, contador_dup
	li $t0, 1
	sw $t0, inimigos_sen
	li $t0, 1
	sw $t0, horda
	li $t0, 6
	sw $t0, inim_npl
	li $t0, 18
	sw $t0, inim_total
	li $t0, INIM_X0
	sw $t0, inim_x0
	li $t0, INIM_DX
	sw $t0, inim_dxcol
	li $t0, H1_VEL
	sw $t0, inim_vel
	li $t0, H1_PASSO_MIN
	sw $t0, inim_passo_min
	li $t0, H1_VEL_JOG
	sw $t0, vel_jog
	li $t0, H1_VEL_INIM
	sw $t0, vel_inim
	li $t0, H1_VEL_MIRA
	sw $t0, vel_mira
	li $t0, CD_TIRO_RETO
	sw $t0, cd_val_reto2
	li $t0, CD_TIRO_RETO3
	sw $t0, cd_val_reto3
	li $t0, CD_TIRO_MIRA
	sw $t0, cd_val_mira
	la $t0, spr_inim
	sw $t0, spr_tab
	sw $zero, horda_espera
	li $t0, 25
	sw $t0, cd_inim3
	li $t0, -1
	sw $t0, vida_desenhada
	li $t0, 5
	sw $t0, vida_jogador
	sw $zero, bv_ativa
	li $t0, BV_ESPERA
	sw $t0, bv_cd
	sw $zero, cd_inim
	sw $zero, cd_mira
	li $t0, 118
	sw $t0, raq_x
	sw $zero, coelho_dir
	sw $zero, pontuacao
	li $t0, 167
	sw $t0, contador_5s
	sw $zero, tempo_seg
	la $t0, mira_est
	li $t1, 10
rsj_mira:
	sw $zero, 0($t0)
	addi $t0, $t0, 4
	addi $t1, $t1, -1
	bgtz $t1, rsj_mira
	lw $ra, 0($sp)
	addi $sp, $sp, 4
	jr $ra

# =====================================================================================
# PARTE 4 - MENU DE OPÇÕES, ESCOLHA DE MODO E GUARDA-ROUPA
# =====================================================================================
# REGISTRADORES NESTE MODO:
#   tecla_menu: devolve $v0 = código ASCII da tecla
#   mo_botao: $a0 = y, $a1 = texto, $a2 = letra da tecla (R ou T)
#   menu_modos: $s0 = botão sendo desenhado (0..2), $s4/$s5 = cores do botão; devolve $v0 = 1 escolheu / 0 voltou
#   guarda_roupa: $s0 = coelho sendo desenhado (0..4)
#   desenhar_sprite_escala: $a0 = x, $a1 = y, $a2 = sprite, $a3 = escala
#
# CONSTANTES (.eqv) USADAS AQUI:
#   NUM_SKINS = 5: coelhos do guarda-roupa
#   FUNDO_DELTA = 0x40000: distância (bytes) entre um pixel da tela e o mesmo pixel na cópia do
#                          cenário
#   COR_PAINEL = 0x001830: fundo dos painéis dos menus novos
#   COR_TITULO = 0xFF9EC4: rosa do título BUNNY
#
# VARIÁVEIS E TABELAS (.data) USADAS AQUI:
#   txt_espaco: texto "ESPACO"
#   txt_ws: texto "WS"
#   memoria_ok: 1 = a cópia do cenário já foi reservada com sbrk
#   modo_atual: MODO_AQUA / MODO_BITFALL / MODO_BOUNCE
#   skin_atual: coelho escolhido no guarda-roupa (0..4)
#   skin_tab: endereço do sprite de cada coelho do guarda-roupa
#   skin_nomes: nome de cada coelho
#   skin_nomes_x: x para centralizar cada nome (escala 2: 12 px por letra)
#   gr_sel: coelho selecionado no guarda-roupa
#   gr_x: x do coelho sendo desenhado
#   mm_sel: botão selecionado na escolha de modo
#   mm_y: y do botão sendo desenhado
#   mm_nomes: botões da escolha de modo
#   mm_nomes_x: x para centralizar cada nome no botão
#   mm_icones: ícone ao lado de cada botão
#   mm_desc: descrição embaixo dos botões
#   mm_desc_x: x para centralizar cada descrição
#   mm_modos: botão -> modo
#   txt_titulo: BUNNY IN BITS
#   txt_modos_jogo: MODOS DE JOGO
#   txt_guarda_roupa: GUARDA ROUPA
#   txt_aperte: APERTE R OU T
#   txt_v_volta: V VOLTA
#   txt_ad: texto "AD"
# =====================================================================================
reservar_memoria:
	lw $t0, memoria_ok
	bnez $t0, rm_fim
	li $v0, 9
	li $a0, FUNDO_DELTA
	syscall
	li $v0, 9
	li $a0, 188416
	syscall
	li $t0, 1
	sw $t0, memoria_ok
rm_fim:
	jr $ra

painel_menu:
	addi $sp, $sp, -4
	sw $ra, 0($sp)
	jal pintar_fundo
	li $a0, 8
	li $a1, 8
	li $a2, 240
	li $a3, 168
	li $v1, 0xFFFFFF
	jal mn_retangulo
	li $a0, 10
	li $a1, 10
	li $a2, 236
	li $a3, 164
	li $v1, COR_PAINEL
	jal mn_retangulo
	lw $ra, 0($sp)
	addi $sp, $sp, 4
	jr $ra

tecla_menu:
	li $a0, 30
	li $v0, 32
	syscall
	lui $t0, 0xFFFF
	lw $t1, 0($t0)
	andi $t1, $t1, 1
	beqz $t1, tecla_menu
	lw $v0, 4($t0)
	jr $ra

mo_botao:
	addi $sp, $sp, -16
	sw $ra, 0($sp)
	sw $a0, 4($sp)
	sw $a1, 8($sp)
	sw $a2, 12($sp)
	move $a1, $a0
	li $a0, 48
	li $a2, 160
	li $a3, 20
	li $v1, 0x808080
	jal mn_retangulo
	li $a0, 50
	lw $a1, 4($sp)
	addi $a1, $a1, 2
	li $a2, 156
	li $a3, 16
	li $v1, 0x202020
	jal mn_retangulo
	li $a0, 53
	lw $a1, 4($sp)
	addi $a1, $a1, 3
	li $a2, 14
	li $a3, 14
	li $v1, 0xFFD700
	jal mn_retangulo
	lw $a0, 12($sp)
	li $a1, 58
	lw $a2, 4($sp)
	addi $a2, $a2, 8
	li $a3, 1
	li $v1, 0x000000
	jal mn_letra
	lw $a0, 8($sp)
	li $a1, 76
	lw $a2, 4($sp)
	addi $a2, $a2, 8
	li $a3, 1
	li $v1, 0xFFFFFF
	jal mn_texto
	lw $ra, 0($sp)
	addi $sp, $sp, 16
	jr $ra

menu_opcoes:
	addi $sp, $sp, -4
	sw $ra, 0($sp)
mo_desenhar:
	jal painel_menu
	la $a0, txt_titulo
	li $a1, 51
	li $a2, 18
	li $a3, 2
	li $v1, COR_TITULO
	jal mn_texto
	lw $a2, skin_atual
	sll $a2, $a2, 2
	lw $a2, skin_tab($a2)
	li $a0, 103
	li $a1, 36
	li $a3, 3
	jal desenhar_sprite_escala
	li $a0, 96
	la $a1, txt_modos_jogo
	li $a2, 5
	jal mo_botao
	li $a0, 122
	la $a1, txt_guarda_roupa
	li $a2, 16
	jal mo_botao
	la $a0, txt_aperte
	li $a1, 89
	li $a2, 156
	li $a3, 1
	li $v1, 0x808080
	jal mn_texto
mo_espera:
	jal tecla_menu
	beq $v0, 114, mo_modos
	beq $v0, 82, mo_modos
	beq $v0, 116, mo_roupa
	beq $v0, 84, mo_roupa
	j mo_espera
mo_modos:
	jal menu_modos
	beqz $v0, mo_desenhar
	lw $ra, 0($sp)
	addi $sp, $sp, 4
	jr $ra
mo_roupa:
	jal guarda_roupa
	j mo_desenhar

menu_modos:
	addi $sp, $sp, -8
	sw $ra, 0($sp)
	sw $s0, 4($sp)
	jal painel_menu
	la $a0, txt_modos_jogo
	li $a1, 51
	li $a2, 18
	li $a3, 2
	li $v1, 0xFFD700
	jal mn_texto
	la $a0, txt_ws
	li $a1, 98
	li $a2, 146
	li $a3, 1
	li $v1, 0x808080
	jal mn_texto
	la $a0, txt_espaco
	li $a1, 124
	li $a2, 146
	li $a3, 1
	li $v1, 0x808080
	jal mn_texto
	la $a0, txt_v_volta
	li $a1, 107
	li $a2, 158
	li $a3, 1
	li $v1, 0x808080
	jal mn_texto
mm_desenhar:
	li $s0, 0
mm_botao:
	li $t0, 28
	mul $t0, $s0, $t0
	addi $t0, $t0, 40
	sw $t0, mm_y
	lw $t1, mm_sel
	li $s4, 0x808080
	li $s5, 0x202020
	bne $t1, $s0, mm_cores
	li $s4, 0xFFFF00
	li $s5, 0x008000
mm_cores:
	li $a0, 48
	lw $a1, mm_y
	li $a2, 160
	li $a3, 22
	move $v1, $s4
	jal mn_retangulo
	li $a0, 50
	lw $a1, mm_y
	addi $a1, $a1, 2
	li $a2, 156
	li $a3, 18
	move $v1, $s5
	jal mn_retangulo
	sll $t0, $s0, 2
	lw $a0, mm_nomes($t0)
	lw $a1, mm_nomes_x($t0)
	lw $a2, mm_y
	addi $a2, $a2, 6
	li $a3, 2
	li $v1, 0xFFFFFF
	jal mn_texto
	sll $t0, $s0, 2
	li $a0, 34
	lw $a1, mm_y
	addi $a1, $a1, 6
	li $a2, 22
	li $a3, 11
	li $v1, COR_PAINEL
	addi $a0, $a0, -6
	jal mn_retangulo
	sll $t0, $s0, 2
	lw $a2, mm_icones($t0)
	li $a0, 34
	lw $a1, mm_y
	addi $a1, $a1, 6
	bnez $s0, mm_icone_y
	addi $a1, $a1, -1
mm_icone_y:
	jal desenhar_sprite_transp
	addi $s0, $s0, 1
	blt $s0, 3, mm_botao
	li $a0, 12
	li $a1, 128
	li $a2, 232
	li $a3, 7
	li $v1, COR_PAINEL
	jal mn_retangulo
	lw $t0, mm_sel
	sll $t0, $t0, 2
	lw $a0, mm_desc($t0)
	lw $a1, mm_desc_x($t0)
	li $a2, 129
	li $a3, 1
	li $v1, 0x7ADDE3
	jal mn_texto
mm_espera:
	jal tecla_menu
	beq $v0, 119, mm_cima
	beq $v0, 87, mm_cima
	beq $v0, 115, mm_baixo
	beq $v0, 83, mm_baixo
	beq $v0, 32, mm_confirma
	beq $v0, 10, mm_confirma
	beq $v0, 13, mm_confirma
	beq $v0, 118, mm_volta
	beq $v0, 86, mm_volta
	j mm_espera
mm_cima:
	lw $t0, mm_sel
	addi $t0, $t0, -1
	bgez $t0, mm_cima_ok
	li $t0, 2
mm_cima_ok:
	sw $t0, mm_sel
	j mm_desenhar
mm_baixo:
	lw $t0, mm_sel
	addi $t0, $t0, 1
	blt $t0, 3, mm_baixo_ok
	li $t0, 0
mm_baixo_ok:
	sw $t0, mm_sel
	j mm_desenhar
mm_confirma:
	lw $t0, mm_sel
	sll $t0, $t0, 2
	lw $t0, mm_modos($t0)
	sw $t0, modo_atual
	li $v0, 1
	j mm_fim
mm_volta:
	li $v0, 0
mm_fim:
	lw $ra, 0($sp)
	lw $s0, 4($sp)
	addi $sp, $sp, 8
	jr $ra

guarda_roupa:
	addi $sp, $sp, -8
	sw $ra, 0($sp)
	sw $s0, 4($sp)
	lw $t0, skin_atual
	sw $t0, gr_sel
	jal painel_menu
	la $a0, txt_guarda_roupa
	li $a1, 57
	li $a2, 18
	li $a3, 2
	li $v1, COR_TITULO
	jal mn_texto
	la $a0, txt_ad
	li $a1, 98
	li $a2, 146
	li $a3, 1
	li $v1, 0x808080
	jal mn_texto
	la $a0, txt_espaco
	li $a1, 124
	li $a2, 146
	li $a3, 1
	li $v1, 0x808080
	jal mn_texto
gr_desenhar:
	li $a0, 12
	li $a1, 38
	li $a2, 232
	li $a3, 78
	li $v1, COR_PAINEL
	jal mn_retangulo
	li $s0, 0
gr_item:
	li $t0, 44
	mul $t0, $s0, $t0
	addi $t0, $t0, 23
	sw $t0, gr_x
	lw $t1, gr_sel
	bne $t1, $s0, gr_sem_moldura
	addi $a0, $t0, -4
	li $a1, 40
	li $a2, 42
	li $a3, 42
	li $v1, 0xFFD700
	jal mn_retangulo
	lw $a0, gr_x
	addi $a0, $a0, -2
	li $a1, 42
	li $a2, 38
	li $a3, 38
	li $v1, 0x0A3A5C
	jal mn_retangulo
gr_sem_moldura:
	sll $t0, $s0, 2
	lw $a2, skin_tab($t0)
	lw $a0, gr_x
	li $a1, 44
	li $a3, 2
	jal desenhar_sprite_escala
	addi $s0, $s0, 1
	blt $s0, NUM_SKINS, gr_item
	lw $t0, gr_sel
	sll $t0, $t0, 2
	lw $a0, skin_nomes($t0)
	lw $a1, skin_nomes_x($t0)
	li $a2, 98
	li $a3, 2
	li $v1, 0xFFFFFF
	jal mn_texto
gr_espera:
	jal tecla_menu
	beq $v0, 97, gr_esq
	beq $v0, 65, gr_esq
	beq $v0, 100, gr_dir
	beq $v0, 68, gr_dir
	beq $v0, 32, gr_veste
	beq $v0, 10, gr_veste
	beq $v0, 13, gr_veste
	j gr_espera
gr_esq:
	lw $t0, gr_sel
	addi $t0, $t0, -1
	bgez $t0, gr_esq_ok
	li $t0, 4
gr_esq_ok:
	sw $t0, gr_sel
	j gr_desenhar
gr_dir:
	lw $t0, gr_sel
	addi $t0, $t0, 1
	blt $t0, NUM_SKINS, gr_dir_ok
	li $t0, 0
gr_dir_ok:
	sw $t0, gr_sel
	j gr_desenhar
gr_veste:
	lw $t0, gr_sel
	sw $t0, skin_atual
	lw $ra, 0($sp)
	lw $s0, 4($sp)
	addi $sp, $sp, 8
	jr $ra

desenhar_sprite_escala:
	lw $t0, 0($a2)
	lw $t1, 4($a2)
	addi $t2, $a2, 8
	sll $t3, $a1, 10
	sll $t4, $a0, 2
	add $t3, $t3, $t4
	lui $t4, 0x1004
	add $t3, $t3, $t4
	sll $t9, $a3, 2
dse_lin:
	blez $t1, dse_fim
	move $t4, $t3
	move $t5, $t0
dse_col:
	lw $t6, 0($t2)
	beqz $t6, dse_prox
	move $t7, $t4
	move $t8, $a3
dse_bl:
	move $v1, $t7
	move $v0, $a3
dse_bc:
	sw $t6, 0($v1)
	addi $v1, $v1, 4
	addi $v0, $v0, -1
	bgtz $v0, dse_bc
	addi $t7, $t7, 1024
	addi $t8, $t8, -1
	bgtz $t8, dse_bl
dse_prox:
	addi $t2, $t2, 4
	add $t4, $t4, $t9
	addi $t5, $t5, -1
	bgtz $t5, dse_col
	sll $t7, $a3, 10
	add $t3, $t3, $t7
	addi $t1, $t1, -1
	j dse_lin
dse_fim:
	jr $ra

# =====================================================================================
# PARTE 5 - ROTINAS bx_ COMPARTILHADAS PELO BIT FALL E PELO BUNNY BOUNCE
# =====================================================================================
# REGISTRADORES NESTE MODO:
#   $a0 = x, $a1 = y, $a2 = sprite ou largura, $a3 = espelhar ou altura (conforme a rotina)
#   endereço do cenário = endereço da tela + FUNDO_DELTA (os $t guardam os dois endereços)
#   bx_mover: $a0 = deslocamento; bx_placar: $a0 = pontos, $s7..$s4 = milhar..unidade; bx_digito: $a0 = dígito, $a1 = x
#   bx_tiro_desenhar / bx_tiro_apagar: $a0 = endereço da cabeça do tiro
#   bx_ceu: $a0 = tabela de cores; bx_estrelas: $a0/$a1 = cores do centro/ponta, $a2 = passo; bx_perfil: $a0 = tabela, $a1 = cor
#
# CONSTANTES (.eqv) USADAS AQUI:
#   COELHO_H = 17: altura do sprite do coelho (17)
#   FRAME_MS = 30: duração de cada quadro (~33 quadros por segundo)
#   COELHO_W = 17: todos os coelhos do guarda-roupa têm 17 x 17
#   FUNDO_DELTA = 0x40000: distância (bytes) entre um pixel da tela e o mesmo pixel na cópia do
#                          cenário
#   FUNDO_BASE = 0x10080000: cópia do cenário completo (0x10040000 + FUNDO_DELTA), pedida com sbrk
#   BX_RAQ_Y = 158: linha da raquete
#   BX_COELHO_Y = 159: coelho embaixo da raquete (linhas 159..175)
#   BX_JOG_H = 18: altura raquete + coelho
#   BX_CHAO_Y = 176: primeira linha do chão (linhas 176..183)
#   COR_TIRO_BF = 0xFFFF00: tiro amarelo
#
# VARIÁVEIS E TABELAS (.data) USADAS AQUI:
#   font_digitos: dígitos 0..9 em 3 x 5 (15 bits por dígito, 3 bits por linha)
#   skin_atual: coelho escolhido no guarda-roupa (0..4)
#   skin_tab: endereço do sprite de cada coelho do guarda-roupa
#   bx_raq_x: x da raquete
#   bx_raq_w: largura da raquete
#   bx_raq_cor: cor da raquete
#   bx_dir: 0 = coelho olhando para a direita, 1 = esquerda
#   bx_cor_hud: cor do placar
#   bx_t_quadro: ms do início do quadro
#   estrelas: estrelas dos cenários: x, y, tipo (0 pequena, 1 grande); -1 = fim
# =====================================================================================
bx_copiar_fundo:
	lui $t0, 0x1004
	li $t1, FUNDO_BASE
	li $t2, 47104
bcf_loop:
	lw $t3, 0($t1)
	sw $t3, 0($t0)
	addi $t0, $t0, 4
	addi $t1, $t1, 4
	addi $t2, $t2, -1
	bgtz $t2, bcf_loop
	jr $ra

bx_restaurar:
	blez $a2, brs_fim
	blez $a3, brs_fim
	sll $t0, $a1, 10
	sll $t1, $a0, 2
	add $t0, $t0, $t1
	lui $t1, 0x1004
	add $t0, $t0, $t1
	li $t1, FUNDO_DELTA
	move $t2, $a3
brs_lin:
	move $t3, $t0
	move $t4, $a2
brs_col:
	add $t5, $t3, $t1
	lw $t5, 0($t5)
	sw $t5, 0($t3)
	addi $t3, $t3, 4
	addi $t4, $t4, -1
	bgtz $t4, brs_col
	addi $t0, $t0, 1024
	addi $t2, $t2, -1
	bgtz $t2, brs_lin
brs_fim:
	jr $ra

bx_sprite:
	lw $t0, 0($a2)
	lw $t1, 4($a2)
	addi $t2, $a2, 8
	sll $t3, $a1, 10
	sll $t4, $a0, 2
	add $t3, $t3, $t4
	lui $t4, 0x1004
	add $t3, $t3, $t4
	li $t4, FUNDO_DELTA
	sll $t6, $t0, 2
	li $v0, 4
	beqz $a3, bsp_lin
	li $v0, -4
bsp_lin:
	blez $t1, bsp_fim
	move $t7, $t3
	move $t8, $t2
	beqz $a3, bsp_ini
	add $t8, $t2, $t6
	addi $t8, $t8, -4
bsp_ini:
	move $v1, $t0
bsp_col:
	lw $t9, 0($t8)
	bnez $t9, bsp_pinta
	add $t9, $t7, $t4
	lw $t9, 0($t9)
bsp_pinta:
	sw $t9, 0($t7)
	add $t8, $t8, $v0
	addi $t7, $t7, 4
	addi $v1, $v1, -1
	bgtz $v1, bsp_col
	add $t2, $t2, $t6
	addi $t3, $t3, 1024
	addi $t1, $t1, -1
	j bsp_lin
bsp_fim:
	jr $ra

bx_carimbar:
	lw $t0, 0($a2)
	lw $t1, 4($a2)
	addi $t2, $a2, 8
	sll $t3, $a1, 10
	sll $t4, $a0, 2
	add $t3, $t3, $t4
	li $t4, FUNDO_BASE
	add $t3, $t3, $t4
bxc_lin:
	blez $t1, bxc_fim
	move $t7, $t3
	move $t8, $t0
bxc_col:
	lw $t9, 0($t2)
	beqz $t9, bxc_pula
	sw $t9, 0($t7)
bxc_pula:
	addi $t2, $t2, 4
	addi $t7, $t7, 4
	addi $t8, $t8, -1
	bgtz $t8, bxc_col
	addi $t3, $t3, 1024
	addi $t1, $t1, -1
	j bxc_lin
bxc_fim:
	jr $ra

bx_ceu:
	li $t0, FUNDO_BASE
	li $t1, 0
bxe_lin:
	sll $t2, $t1, 2
	add $t2, $t2, $a0
	lw $t2, 0($t2)
	li $t3, 256
bxe_col:
	sw $t2, 0($t0)
	addi $t0, $t0, 4
	addi $t3, $t3, -1
	bgtz $t3, bxe_col
	addi $t1, $t1, 1
	blt $t1, BX_CHAO_Y, bxe_lin
	jr $ra

bx_estrelas:
	la $t0, estrelas
bxs_loop:
	lw $t1, 0($t0)
	bltz $t1, bxs_fim
	lw $t2, 4($t0)
	lw $t3, 8($t0)
	sll $t2, $t2, 10
	sll $t1, $t1, 2
	add $t1, $t1, $t2
	li $t2, FUNDO_BASE
	add $t1, $t1, $t2
	lw $t4, 0($a0)
	lw $t5, 0($a1)
	sw $t4, 0($t1)
	move $t6, $t5
	beqz $t3, bxs_raio1
	move $t6, $t4
bxs_raio1:
	sw $t6, -4($t1)
	sw $t6, 4($t1)
	sw $t6, -1024($t1)
	sw $t6, 1024($t1)
	beqz $t3, bxs_prox
	sw $t5, -8($t1)
	sw $t5, 8($t1)
	sw $t5, -2048($t1)
	sw $t5, 2048($t1)
bxs_prox:
	addi $t0, $t0, 12
	add $a0, $a0, $a2
	add $a1, $a1, $a2
	j bxs_loop
bxs_fim:
	jr $ra

bx_perfil:
	li $t0, 0
bxp_col:
	sll $t1, $t0, 2
	add $t1, $a0, $t1
	lw $t1, 0($t1)
	sll $t2, $t1, 10
	sll $t3, $t0, 2
	add $t2, $t2, $t3
	li $t3, FUNDO_BASE
	add $t2, $t2, $t3
bxp_lin:
	bge $t1, BX_CHAO_Y, bxp_prox
	sw $a1, 0($t2)
	addi $t2, $t2, 1024
	addi $t1, $t1, 1
	j bxp_lin
bxp_prox:
	addi $t0, $t0, 1
	blt $t0, 256, bxp_col
	jr $ra

bx_digito:
	la $t0, font_digitos
	sll $t1, $a0, 2
	add $t0, $t0, $t1
	lw $t2, 0($t0)
	sll $t3, $a1, 2
	lui $t4, 0x1004
	add $t3, $t3, $t4
	addi $t3, $t3, 3072
	li $t5, 14
	li $t6, 0
	lw $t0, bx_cor_hud
	li $t1, FUNDO_DELTA
bxd_lin:
	beq $t6, 5, bxd_fim
	li $t7, 0
	move $t8, $t3
bxd_col:
	beq $t7, 3, bxd_prox_lin
	srlv $t9, $t2, $t5
	andi $t9, $t9, 1
	move $v0, $t0
	bnez $t9, bxd_pinta
	add $v0, $t8, $t1
	lw $v0, 0($v0)
bxd_pinta:
	sw $v0, 0($t8)
	addi $t8, $t8, 4
	addi $t5, $t5, -1
	addi $t7, $t7, 1
	j bxd_col
bxd_prox_lin:
	addi $t3, $t3, 1024
	addi $t6, $t6, 1
	j bxd_lin
bxd_fim:
	jr $ra

bx_placar:
	addi $sp, $sp, -20
	sw $ra, 0($sp)
	sw $s4, 4($sp)
	sw $s5, 8($sp)
	sw $s6, 12($sp)
	sw $s7, 16($sp)
	li $t1, 9999
	ble $a0, $t1, bxpl_ok
	move $a0, $t1
bxpl_ok:
	li $t2, 10
	div $a0, $t2
	mfhi $s4
	mflo $t0
	div $t0, $t2
	mfhi $s5
	mflo $t0
	div $t0, $t2
	mfhi $s6
	mflo $s7
	move $a0, $s7
	li $a1, 236
	jal bx_digito
	move $a0, $s6
	li $a1, 240
	jal bx_digito
	move $a0, $s5
	li $a1, 244
	jal bx_digito
	move $a0, $s4
	li $a1, 248
	jal bx_digito
	lw $ra, 0($sp)
	lw $s4, 4($sp)
	lw $s5, 8($sp)
	lw $s6, 12($sp)
	lw $s7, 16($sp)
	addi $sp, $sp, 20
	jr $ra

bx_simbolo_pausa:
	addi $sp, $sp, -4
	sw $ra, 0($sp)
	li $a0, 226
	li $a1, 3
	li $a2, 2
	li $a3, 5
	lw $v1, bx_cor_hud
	jal mn_retangulo
	li $a0, 230
	li $a1, 3
	li $a2, 2
	li $a3, 5
	lw $v1, bx_cor_hud
	jal mn_retangulo
	lw $ra, 0($sp)
	addi $sp, $sp, 4
	jr $ra

bx_inicio_quadro:
	li $v0, 30
	syscall
	sw $a0, bx_t_quadro
	jr $ra

bx_esperar_quadro:
	li $v0, 30
	syscall
	lw $t0, bx_t_quadro
	sub $t0, $a0, $t0
	li $a0, FRAME_MS
	sub $a0, $a0, $t0
	bgtz $a0, bxq_dorme
	li $a0, 1
bxq_dorme:
	li $v0, 32
	syscall
	jr $ra

bx_desenhar_jogador:
	addi $sp, $sp, -8
	sw $ra, 0($sp)
	lw $t0, bx_raq_x
	lw $t1, bx_raq_w
	lw $t2, bx_raq_cor
	li $t3, BX_RAQ_Y
	sll $t3, $t3, 10
	sll $t4, $t0, 2
	add $t3, $t3, $t4
	lui $t4, 0x1004
	add $t3, $t3, $t4
bdj_raq:
	sw $t2, 0($t3)
	addi $t3, $t3, 4
	addi $t1, $t1, -1
	bgtz $t1, bdj_raq
	lw $t1, bx_raq_w
	srl $t1, $t1, 1
	addi $t6, $t1, -7
	lw $t5, bx_dir
	beqz $t5, bdj_off
	addi $t6, $t1, -10
bdj_off:
	sw $t6, 4($sp)
	lw $a0, bx_raq_x
	li $a1, BX_COELHO_Y
	move $a2, $t6
	li $a3, COELHO_H
	jal bx_restaurar
	lw $t6, 4($sp)
	lw $a0, bx_raq_x
	add $a0, $a0, $t6
	addi $a0, $a0, COELHO_W
	lw $a2, bx_raq_w
	sub $a2, $a2, $t6
	addi $a2, $a2, -17
	li $a1, BX_COELHO_Y
	li $a3, COELHO_H
	jal bx_restaurar
	lw $a0, bx_raq_x
	lw $t6, 4($sp)
	add $a0, $a0, $t6
	li $a1, BX_COELHO_Y
	lw $a2, skin_atual
	sll $a2, $a2, 2
	lw $a2, skin_tab($a2)
	lw $a3, bx_dir
	jal bx_sprite
	lw $ra, 0($sp)
	addi $sp, $sp, 8
	jr $ra

bx_mover:
	addi $sp, $sp, -12
	sw $ra, 0($sp)
	lw $t0, bx_raq_x
	add $t1, $t0, $a0
	bgez $t1, bxm_okesq
	li $t1, 0
bxm_okesq:
	li $t4, 256
	lw $t5, bx_raq_w
	sub $t4, $t4, $t5
	ble $t1, $t4, bxm_okdir
	move $t1, $t4
bxm_okdir:
	li $t2, 0
	bgez $a0, bxm_dir_ok
	li $t2, 1
bxm_dir_ok:
	lw $t3, bx_dir
	bne $t1, $t0, bxm_redesenha
	beq $t2, $t3, bxm_fim
bxm_redesenha:
	sw $t1, 4($sp)
	sw $t2, 8($sp)
	move $a0, $t0
	li $a1, BX_RAQ_Y
	lw $a2, bx_raq_w
	li $a3, BX_JOG_H
	jal bx_restaurar
	lw $t1, 4($sp)
	lw $t2, 8($sp)
	sw $t1, bx_raq_x
	sw $t2, bx_dir
	jal bx_desenhar_jogador
bxm_fim:
	lw $ra, 0($sp)
	addi $sp, $sp, 12
	jr $ra

bx_tiro_desenhar:
	li $t0, FUNDO_DELTA
	li $t1, 3
	move $t2, $a0
btd_loop:
	lw $t3, 0($t2)
	add $t4, $t2, $t0
	lw $t4, 0($t4)
	bne $t3, $t4, btd_prox
	li $t3, COR_TIRO_BF
	sw $t3, 0($t2)
btd_prox:
	addi $t2, $t2, 1024
	addi $t1, $t1, -1
	bgtz $t1, btd_loop
	jr $ra

bx_tiro_apagar:
	li $t0, FUNDO_DELTA
	li $t1, 3
	move $t2, $a0
bta_loop:
	lw $t3, 0($t2)
	bne $t3, COR_TIRO_BF, bta_prox
	add $t4, $t2, $t0
	lw $t4, 0($t4)
	sw $t4, 0($t2)
bta_prox:
	addi $t2, $t2, 1024
	addi $t1, $t1, -1
	bgtz $t1, bta_loop
	jr $ra

# =====================================================================================
# PARTE 6 - MODO BIT FALL
# =====================================================================================
# REGISTRADORES NESTE MODO:
#   $sp volta para 0x7FFFEFFC em bf_inicio; bf_loop: $t2 = tecla lida (d, a, espaço, p), $t0/$t1 = contadores
#   bf_atirar: $t0 = deslocamento do tiro livre, $t1 = endereço do tiro novo
#   bf_atualizar_tiros: $s0 = deslocamento do tiro (0, 4, ...), $s1 = endereço do tiro, $s2 = linhas que ainda faltam subir
#   bf_checar_colisao: $a1 = x, $a0 = y do tiro, devolve $v0 = 1 se acertou
#   meteoros, explosões e corações (bf_atualizar_meteoros, bf_checar_jogador, bf_atualizar_explosoes,
#         bf_desenhar_vida): $s0 = deslocamento do meteoro/explosão/coração nos vetores
#   bf_meteoro_no_jogador: $a0 = deslocamento do meteoro; bf_criar_explosao: $a0 = x, $a1 = y
#
# CONSTANTES (.eqv) USADAS AQUI:
#   VIDAS_MAX = 5: máximo de vidas (as 5 estrelas-do-mar do HUD)
#   MODO_BITFALL = 1: 1 = Bit Fall (chuva de meteoros)
#   FUNDO_BASE = 0x10080000: cópia do cenário completo (0x10040000 + FUNDO_DELTA), pedida com sbrk
#   BX_RAQ_Y = 158: linha da raquete
#   BX_CHAO_Y = 176: primeira linha do chão (linhas 176..183)
#   BF_RAQ_W = 20: largura da raquete
#   BF_COR_RAQ = 0x00FFFF: raquete ciano
#   BF_MET_TAM = 6: largura do meteoro (= passo da raquete: sempre dá para ficar embaixo dele)
#   BF_MET_H = 10: altura do sprite do meteoro (4 de rastro + 6 de corpo)
#   BF_MET_Y0 = 14: linha onde o meteoro nasce (abaixo do placar)
#   BF_Y_CHAO = 170: y do sprite quando o corpo encosta no chão (170 + 10 = 180 > 176)
#   BF_VEL_INI = 3: quadros entre cada passo dos meteoros no começo (menor = mais rápido)
#   BF_PTS_NIVEL = 60: a cada 60 pontos os meteoros ficam mais rápidos e mais frequentes
#   BF_SPAWN_INI = 60: quadros entre meteoros no começo
#   BF_SPAWN_MIN = 15: limite de frequência
#   BF_CD_TIRO = 4: recarga do tiro (quadros)
#   BF_VEL_TIRO = 2: pixels por quadro que o tiro sobe
#   BF_TIRO_Y0 = 155: linha onde o tiro nasce (logo acima da raquete)
#   BF_TIRO_TOPO = 0x10042800: endereço da linha 10: tiro que passa daqui some
#   BF_META = 250: pontos para vencer o Bit Fall (diminua para facilitar)
#   BF_EXP_T = 6: quadros que a explosão fica na tela
#   BF_COR_MONTANHA = 0x1F2078: montanhas só um pouco mais claras que o céu
#
# VARIÁVEIS E TABELAS (.data) USADAS AQUI:
#   modo_atual: MODO_AQUA / MODO_BITFALL / MODO_BOUNCE
#   bx_raq_x: x da raquete
#   bx_raq_w: largura da raquete
#   bx_raq_cor: cor da raquete
#   bx_dir: 0 = coelho olhando para a direita, 1 = esquerda
#   bx_cor_hud: cor do placar
#   bf_tiro_end: endereço (na tela) de até 20 tiros
#   bf_tiro_ativo: 1 = tiro ativo
#   bf_met_x: x de cada meteoro (até 8)
#   bf_met_y: y de cada meteoro
#   bf_met_hp: vida de cada meteoro (2 = forte, 1 = normal)
#   bf_met_ativo: 1 = meteoro ativo
#   bf_exp_x: x de cada explosão (até 8)
#   bf_exp_y: y de cada explosão
#   bf_exp_t: quadros que faltam para cada explosão sumir
#   bf_cd_spawn: quadros até o próximo meteoro
#   bf_cd_mov: quadros até o próximo passo dos meteoros
#   bf_cd_tiro: quadros de recarga que faltam para poder atirar
#   bf_vida: corações restantes
#   bf_vida_desenhada: vida que está desenhada no HUD (-1 = redesenhar)
#   bf_pontos: pontuação do Bit Fall
#   bf_cont_5s: quadros até o próximo bônus de +5 pontos
#   bf_cratera_x: x da cratera que está sendo criada (guardado entre duas chamadas)
#   bf_cor_estrela: centro das estrelas (lilás)
#   bf_cor_estrela_ponta: pontas das estrelas
#   bf_chao_cor: chão roxo: cor de cada linha (176..183)
#   bf_ceu: cor de cada linha do céu noturno (0..175)
#   spr_coracao: SPRITE [BIT FALL]: coração cheio = 1 vida
#   spr_coracao_vazio: SPRITE [BIT FALL]: coração vazio = vida perdida
#   spr_meteoro: SPRITE [BIT FALL]: meteoro normal, 1 tiro (também aparece no menu de modos)
#   spr_meteoro_forte: SPRITE [BIT FALL]: meteoro forte, 2 tiros
#   spr_explosao: SPRITE [BIT FALL]: explosão do meteoro
#   spr_cratera: SPRITE [BIT FALL]: cratera que o meteoro deixa no chão
#   bf_montanha: linha do topo da montanha em cada coluna (176 = sem montanha)
# =====================================================================================
bf_inicio:
	li $sp, 0x7FFFEFFC
	li $t0, MODO_BITFALL
	sw $t0, modo_atual
	li $t0, 0
bfi_zera:
	sw $zero, bf_tiro_ativo($t0)
	addi $t0, $t0, 4
	blt $t0, 80, bfi_zera
	li $t0, 0
bfi_zera2:
	sw $zero, bf_met_ativo($t0)
	sw $zero, bf_exp_t($t0)
	addi $t0, $t0, 4
	blt $t0, 32, bfi_zera2
	li $t0, 30
	sw $t0, bf_cd_spawn
	sw $zero, bf_cd_mov
	sw $zero, bf_cd_tiro
	li $t0, VIDAS_MAX
	sw $t0, bf_vida
	li $t0, -1
	sw $t0, bf_vida_desenhada
	sw $zero, bf_pontos
	li $t0, 167
	sw $t0, bf_cont_5s
	li $t0, 118
	sw $t0, bx_raq_x
	li $t0, BF_RAQ_W
	sw $t0, bx_raq_w
	li $t0, BF_COR_RAQ
	sw $t0, bx_raq_cor
	sw $zero, bx_dir
	li $t0, 0xFFFFFF
	sw $t0, bx_cor_hud
	jal bf_montar_cenario
	jal bx_copiar_fundo
	jal bx_desenhar_jogador
	jal bx_simbolo_pausa
	jal bx_inicio_quadro

bf_loop:
	jal bx_inicio_quadro
	jal bf_atualizar_tiros
	jal bf_criar_meteoro
	jal bf_atualizar_meteoros
	jal bf_atualizar_explosoes
	jal bf_desenhar_vida
	lw $t0, bf_cont_5s
	addi $t0, $t0, -1
	bgtz $t0, bf_salva_5s
	lw $t1, bf_pontos
	addi $t1, $t1, 5
	sw $t1, bf_pontos
	li $t0, 167
bf_salva_5s:
	sw $t0, bf_cont_5s
	lw $a0, bf_pontos
	jal bx_placar
	lw $t0, bf_pontos
	bge $t0, BF_META, bf_vitoria
	lw $t0, bf_cd_tiro
	blez $t0, bf_sem_recarga
	addi $t0, $t0, -1
	sw $t0, bf_cd_tiro
bf_sem_recarga:
	jal bx_esperar_quadro
	lui $t0, 0xFFFF
	lw $t1, 0($t0)
	andi $t1, $t1, 1
	beqz $t1, bf_loop
	lw $t2, 4($t0)
	beq $t2, 100, bf_direita
	beq $t2, 97, bf_esquerda
	beq $t2, 32, bf_atirar
	beq $t2, 112, bf_pausa
	beq $t2, 80, bf_pausa
	j bf_loop
bf_direita:
	li $a0, 6
	jal bx_mover
	jal bf_checar_jogador
	j bf_loop
bf_esquerda:
	li $a0, -6
	jal bx_mover
	jal bf_checar_jogador
	j bf_loop
bf_pausa:
	jal pausar
	j bf_loop
bf_vitoria:
	jal bf_desenhar_vida
	j tela_vitoria

bf_atirar:
	lw $t0, bf_cd_tiro
	bgtz $t0, bf_loop
	li $t0, 0
bfa_slot:
	beq $t0, 80, bf_loop
	lw $t1, bf_tiro_ativo($t0)
	beqz $t1, bfa_achou
	addi $t0, $t0, 4
	j bfa_slot
bfa_achou:
	lw $t1, bx_raq_x
	addi $t1, $t1, 10
	sll $t1, $t1, 2
	li $t2, BF_TIRO_Y0
	sll $t2, $t2, 10
	add $t1, $t1, $t2
	lui $t2, 0x1004
	add $t1, $t1, $t2
	sw $t1, bf_tiro_end($t0)
	li $t2, 1
	sw $t2, bf_tiro_ativo($t0)
	li $t2, BF_CD_TIRO
	sw $t2, bf_cd_tiro
	move $a0, $t1
	jal bx_tiro_desenhar
	j bf_loop

bf_atualizar_tiros:
	addi $sp, $sp, -16
	sw $ra, 0($sp)
	sw $s0, 4($sp)
	sw $s1, 8($sp)
	sw $s2, 12($sp)
	li $s0, 0
bft_loop:
	beq $s0, 80, bft_fim
	lw $t0, bf_tiro_ativo($s0)
	beqz $t0, bft_prox
	lw $a0, bf_tiro_end($s0)
	jal bx_tiro_apagar
	lw $s1, bf_tiro_end($s0)
	li $s2, BF_VEL_TIRO
bft_passo:
	addi $s1, $s1, -1024
	li $t0, BF_TIRO_TOPO
	blt $s1, $t0, bft_desativa
	li $t0, 0x10040000
	sub $t0, $s1, $t0
	srl $a0, $t0, 10
	andi $a1, $t0, 1023
	srl $a1, $a1, 2
	jal bf_checar_colisao
	bnez $v0, bft_desativa
	addi $s2, $s2, -1
	bgtz $s2, bft_passo
	sw $s1, bf_tiro_end($s0)
	move $a0, $s1
	jal bx_tiro_desenhar
	j bft_prox
bft_desativa:
	sw $zero, bf_tiro_ativo($s0)
bft_prox:
	addi $s0, $s0, 4
	j bft_loop
bft_fim:
	lw $ra, 0($sp)
	lw $s0, 4($sp)
	lw $s1, 8($sp)
	lw $s2, 12($sp)
	addi $sp, $sp, 16
	jr $ra

bf_checar_colisao:
	addi $sp, $sp, -8
	sw $ra, 0($sp)
	li $t4, 0
bfc_loop:
	beq $t4, 32, bfc_nada
	lw $t6, bf_met_ativo($t4)
	beqz $t6, bfc_prox
	lw $t8, bf_met_x($t4)
	lw $t9, bf_met_y($t4)
	blt $a1, $t8, bfc_prox
	addi $t6, $t8, BF_MET_TAM
	bge $a1, $t6, bfc_prox
	blt $a0, $t9, bfc_prox
	addi $t6, $t9, BF_MET_TAM
	bge $a0, $t6, bfc_prox
	lw $t6, bf_pontos
	addi $t6, $t6, 10
	sw $t6, bf_pontos
	lw $t6, bf_met_hp($t4)
	addi $t6, $t6, -1
	sw $t6, bf_met_hp($t4)
	sw $t4, 4($sp)
	move $a0, $t8
	addi $a1, $t9, -4
	blez $t6, bfc_explode
	la $a2, spr_meteoro
	li $a3, 0
	jal bx_sprite
	j bfc_sim
bfc_explode:
	sw $zero, bf_met_ativo($t4)
	li $a2, BF_MET_TAM
	li $a3, BF_MET_H
	jal bx_restaurar
	lw $t4, 4($sp)
	lw $a0, bf_met_x($t4)
	addi $a0, $a0, -1
	lw $a1, bf_met_y($t4)
	addi $a1, $a1, -1
	jal bf_criar_explosao
bfc_sim:
	li $v0, 1
	j bfc_fim
bfc_prox:
	addi $t4, $t4, 4
	j bfc_loop
bfc_nada:
	li $v0, 0
bfc_fim:
	lw $ra, 0($sp)
	addi $sp, $sp, 8
	jr $ra

bf_criar_meteoro:
	lw $t0, bf_cd_spawn
	blez $t0, bfm_pode
	addi $t0, $t0, -1
	sw $t0, bf_cd_spawn
	jr $ra
bfm_pode:
	li $t1, 0
bfm_slot:
	beq $t1, 32, bfm_cheio
	lw $t3, bf_met_ativo($t1)
	beqz $t3, bfm_achou
	addi $t1, $t1, 4
	j bfm_slot
bfm_cheio:
	jr $ra
bfm_achou:
	addi $sp, $sp, -8
	sw $ra, 0($sp)
	sw $t1, 4($sp)
	li $v0, 42
	li $a0, 0
	li $a1, 251
	syscall
	lw $t1, 4($sp)
	sw $a0, bf_met_x($t1)
	li $t3, BF_MET_Y0
	sw $t3, bf_met_y($t1)
	li $v0, 42
	li $a0, 0
	li $a1, 4
	syscall
	lw $t1, 4($sp)
	li $t5, 1
	la $a2, spr_meteoro
	bnez $a0, bfm_hp_ok
	li $t5, 2
	la $a2, spr_meteoro_forte
bfm_hp_ok:
	sw $t5, bf_met_hp($t1)
	li $t3, 1
	sw $t3, bf_met_ativo($t1)
	lw $a0, bf_met_x($t1)
	li $a1, BF_MET_Y0
	addi $a1, $a1, -4
	li $a3, 0
	jal bx_sprite
	lw $t0, bf_pontos
	li $t1, 10
	div $t0, $t1
	mflo $t0
	li $t1, BF_SPAWN_INI
	sub $t0, $t1, $t0
	bge $t0, BF_SPAWN_MIN, bfm_cd_ok
	li $t0, BF_SPAWN_MIN
bfm_cd_ok:
	sw $t0, bf_cd_spawn
	lw $ra, 0($sp)
	addi $sp, $sp, 8
	jr $ra

bf_atualizar_meteoros:
	lw $t0, bf_cd_mov
	blez $t0, bfu_mover
	addi $t0, $t0, -1
	sw $t0, bf_cd_mov
	jr $ra
bfu_mover:
	addi $sp, $sp, -8
	sw $ra, 0($sp)
	sw $s0, 4($sp)
	lw $t0, bf_pontos
	li $t1, BF_PTS_NIVEL
	div $t0, $t1
	mflo $t0
	li $t1, BF_VEL_INI
	sub $t0, $t1, $t0
	bgez $t0, bfu_cd_ok
	li $t0, 0
bfu_cd_ok:
	sw $t0, bf_cd_mov
	li $s0, 0
bfu_loop:
	beq $s0, 32, bfu_fim
	lw $t0, bf_met_ativo($s0)
	beqz $t0, bfu_prox
	lw $t8, bf_met_x($s0)
	lw $t9, bf_met_y($s0)
	addi $t9, $t9, 1
	addi $t1, $t9, 5
	blt $t1, BX_RAQ_Y, bfu_chao
	lw $t2, bx_raq_x
	addi $t3, $t8, 5
	blt $t3, $t2, bfu_chao
	lw $t3, bx_raq_w
	add $t3, $t2, $t3
	bge $t8, $t3, bfu_chao
	move $a0, $s0
	jal bf_meteoro_no_jogador
	j bfu_prox
bfu_chao:
	bge $t9, BF_Y_CHAO, bfu_caiu
	sw $t9, bf_met_y($s0)
	move $a0, $t8
	addi $a1, $t9, -5
	li $a2, BF_MET_TAM
	li $a3, 1
	jal bx_restaurar
	lw $a0, bf_met_x($s0)
	lw $a1, bf_met_y($s0)
	addi $a1, $a1, -4
	lw $t0, bf_met_hp($s0)
	la $a2, spr_meteoro
	blt $t0, 2, bfu_cor
	la $a2, spr_meteoro_forte
bfu_cor:
	li $a3, 0
	jal bx_sprite
	j bfu_prox
bfu_caiu:
	sw $zero, bf_met_ativo($s0)
	move $a0, $t8
	addi $a1, $t9, -5
	li $a2, BF_MET_TAM
	li $a3, BF_MET_H
	jal bx_restaurar
	lw $a0, bf_met_x($s0)
	addi $a0, $a0, -1
	bgez $a0, bfu_cr_esq
	li $a0, 0
bfu_cr_esq:
	ble $a0, 248, bfu_cr_dir
	li $a0, 248
bfu_cr_dir:
	sw $a0, bf_cratera_x
	li $a1, BX_CHAO_Y
	la $a2, spr_cratera
	jal bx_carimbar
	lw $a0, bf_cratera_x
	li $a1, BX_CHAO_Y
	li $a2, 8
	li $a3, 3
	jal bx_restaurar
	lw $a0, bf_met_x($s0)
	addi $a0, $a0, -1
	li $a1, 169
	jal bf_criar_explosao
	jal bf_perder_vida
bfu_prox:
	addi $s0, $s0, 4
	j bfu_loop
bfu_fim:
	lw $ra, 0($sp)
	lw $s0, 4($sp)
	addi $sp, $sp, 8
	jr $ra

bf_checar_jogador:
	addi $sp, $sp, -8
	sw $ra, 0($sp)
	sw $s0, 4($sp)
	li $s0, 0
bcj_loop:
	beq $s0, 32, bcj_fim
	lw $t0, bf_met_ativo($s0)
	beqz $t0, bcj_prox
	lw $t8, bf_met_x($s0)
	lw $t9, bf_met_y($s0)
	addi $t1, $t9, 5
	blt $t1, BX_RAQ_Y, bcj_prox
	lw $t2, bx_raq_x
	addi $t3, $t8, 5
	blt $t3, $t2, bcj_prox
	lw $t3, bx_raq_w
	add $t3, $t2, $t3
	bge $t8, $t3, bcj_prox
	move $a0, $s0
	jal bf_meteoro_no_jogador
bcj_prox:
	addi $s0, $s0, 4
	j bcj_loop
bcj_fim:
	lw $ra, 0($sp)
	lw $s0, 4($sp)
	addi $sp, $sp, 8
	jr $ra

bf_meteoro_no_jogador:
	addi $sp, $sp, -8
	sw $ra, 0($sp)
	sw $a0, 4($sp)
	sw $zero, bf_met_ativo($a0)
	lw $t0, bf_met_y($a0)
	lw $a0, bf_met_x($a0)
	addi $a1, $t0, -4
	li $a2, BF_MET_TAM
	li $a3, BF_MET_H
	jal bx_restaurar
	jal bx_desenhar_jogador
	lw $t0, 4($sp)
	lw $a0, bf_met_x($t0)
	addi $a0, $a0, -1
	li $a1, 151
	jal bf_criar_explosao
	jal bf_perder_vida
	lw $ra, 0($sp)
	addi $sp, $sp, 8
	jr $ra

bf_perder_vida:
	lw $t0, bf_vida
	addi $t0, $t0, -1
	sw $t0, bf_vida
	bgtz $t0, bpv_fim
	sw $zero, bf_vida
	jal bf_desenhar_vida
	j tela_derrota
bpv_fim:
	jr $ra

bf_criar_explosao:
	bgez $a0, bce_x1
	li $a0, 0
bce_x1:
	ble $a0, 249, bce_x2
	li $a0, 249
bce_x2:
	li $t0, 0
bce_slot:
	beq $t0, 32, bce_fim
	lw $t1, bf_exp_t($t0)
	beqz $t1, bce_achou
	addi $t0, $t0, 4
	j bce_slot
bce_achou:
	sw $a0, bf_exp_x($t0)
	sw $a1, bf_exp_y($t0)
	li $t1, BF_EXP_T
	sw $t1, bf_exp_t($t0)
	la $a2, spr_explosao
	j desenhar_sprite_transp
bce_fim:
	jr $ra

bf_atualizar_explosoes:
	addi $sp, $sp, -8
	sw $ra, 0($sp)
	sw $s0, 4($sp)
	li $s0, 0
bae_loop:
	beq $s0, 32, bae_fim
	lw $t0, bf_exp_t($s0)
	beqz $t0, bae_prox
	addi $t0, $t0, -1
	sw $t0, bf_exp_t($s0)
	bgtz $t0, bae_prox
	lw $a0, bf_exp_x($s0)
	lw $a1, bf_exp_y($s0)
	li $a2, 7
	li $a3, 7
	jal bx_restaurar
	lw $t0, bf_exp_y($s0)
	addi $t0, $t0, 6
	blt $t0, BX_RAQ_Y, bae_prox
	jal bx_desenhar_jogador
bae_prox:
	addi $s0, $s0, 4
	j bae_loop
bae_fim:
	lw $ra, 0($sp)
	lw $s0, 4($sp)
	addi $sp, $sp, 8
	jr $ra

bf_desenhar_vida:
	lw $t0, bf_vida
	lw $t1, bf_vida_desenhada
	bne $t0, $t1, bdv_muda
	jr $ra
bdv_muda:
	addi $sp, $sp, -8
	sw $ra, 0($sp)
	sw $s0, 4($sp)
	sw $t0, bf_vida_desenhada
	li $s0, 0
bdv_loop:
	beq $s0, 5, bdv_fim
	li $a0, 10
	mul $a0, $s0, $a0
	addi $a0, $a0, 2
	li $a1, 1
	la $a2, spr_coracao
	lw $t0, bf_vida
	blt $s0, $t0, bdv_des
	la $a2, spr_coracao_vazio
bdv_des:
	li $a3, 0
	jal bx_sprite
	addi $s0, $s0, 1
	j bdv_loop
bdv_fim:
	lw $ra, 0($sp)
	lw $s0, 4($sp)
	addi $sp, $sp, 8
	jr $ra

bf_montar_cenario:
	addi $sp, $sp, -4
	sw $ra, 0($sp)
	la $a0, bf_ceu
	jal bx_ceu
	la $a0, bf_cor_estrela
	la $a1, bf_cor_estrela_ponta
	li $a2, 0
	jal bx_estrelas
	la $a0, bf_montanha
	li $a1, BF_COR_MONTANHA
	jal bx_perfil
	li $t0, FUNDO_BASE
	li $t1, 180224
	add $t0, $t0, $t1
	li $t1, 0
bfmc_lin:
	sll $t2, $t1, 2
	lw $t2, bf_chao_cor($t2)
	li $t3, 0
bfmc_col:
	move $t4, $t2
	bne $t1, 4, bfmc_pinta
	li $t5, 13
	mul $t5, $t3, $t5
	li $t6, 17
	div $t5, $t6
	mfhi $t5
	bge $t5, 4, bfmc_pinta
	lw $t4, bf_chao_cor+12
bfmc_pinta:
	sw $t4, 0($t0)
	addi $t0, $t0, 4
	addi $t3, $t3, 1
	blt $t3, 256, bfmc_col
	addi $t1, $t1, 1
	blt $t1, 8, bfmc_lin
	lw $ra, 0($sp)
	addi $sp, $sp, 4
	jr $ra

# =====================================================================================
# PARTE 7 - MODO BUNNY BOUNCE
# =====================================================================================
# REGISTRADORES NESTE MODO:
#   $sp volta para 0x7FFFEFFC em bb_inicio; bb_loop: $s2 = deslocamento da bola atual (0, 4, ..., 24),
#         $s3 = bb_num * 4 (limite do laço), $t2 = tecla lida (d, a, p)
#   bb_passo: devolve $a0 = passo da raquete
#   bb_atualizar_bola: $a3 = deslocamento da bola; $t0 = x, $t1 = y, $t2 = dx, $t3 = dy, $t5 = x novo,
#         $t6 = y novo, $t9 = x novo limitado a 0..247
#   bx_apagar_dif: $a0/$a1 = canto antigo, $a2/$a3 = canto novo; bb_sortearmag: $t2 = dx
#   bb_criar_bola: $t0 = limite, $t1 = bola i, $t6 = bola j, $t2 = fase de i, $t7 = fase/distância de j,
#         $t5 = menor distância, $t8 = maior intervalo, $t9 = fase onde ele começa; devolve $v0 = 1 criou / 0 não
#   bb_hud_bolas: $s0 = bola i do HUD; bb_desenhar_tempo: $s0 = unidade; bb_montar_cenario: $s0 = ponteiro em bb_objetos
#
# CONSTANTES (.eqv) USADAS AQUI:
#   MODO_BOUNCE = 2: 2 = Bunny Bounce (equilibrar bolas)
#   FUNDO_BASE = 0x10080000: cópia do cenário completo (0x10040000 + FUNDO_DELTA), pedida com sbrk
#   BX_RAQ_Y = 158: linha da raquete
#   BB_RAQ_W = 30: largura da raquete (como no equilibrar_bolas v3)
#   BB_COR_RAQ = 0x7A4A22: raquete de madeira (combina com o torii)
#   BB_COR_HUD = 0x5A4630: placar marrom no céu claro
#   BB_T1 = 10: bola que bate nos 10 primeiros px da raquete vai para a esquerda
#   BB_T2 = 20: a partir do px 20 vai para a direita; no meio mantém a direção
#   BB_PASSO = 10: passo da raquete com 1 bola
#   BB_EXTRA = 2: +2 px de passo a cada bola nova
#   BB_XMAX = 247: x máximo da bola (256 - 9)
#   BB_TOPO = 12: y mínimo da bola (abaixo do placar)
#   BB_YMAX = 149: y da bola encostando na raquete (BX_RAQ_Y - 9)
#   BB_Y_RAQ = 150: y a partir do qual a bola pode bater na raquete
#   BB_Y_CHAO = 167: y da bola encostando no chão = derrota
#   BB_MEIO = 137: metade do ciclo vertical (subida + descida), em quadros
#   BB_PERIODO = 274: ciclo vertical completo de uma bola, em quadros
#   BB_FASE_SOBE = 125: fase do ciclo em que a bola começa a subir
#   BB_MAX_BOLAS = 7: máximo de bolas
#   BB_FRAMES_1 = 667: quadros (~20 s) com 1 bola antes da primeira duplicar
#   BB_FRAMES_F = 1000: quadros (~30 s) entre duplicações e da última fase até a vitória
#   BB_COR_MORRO_CLARO = 0x978B59: morro de trás (oliva claro)
#   BB_COR_MORRO_ESCURO = 0x6C6E3D: morro da frente (oliva escuro)
#   BB_COR_RISCO = 0xE0C496: falhas nos riscos da areia rastelada
#
# VARIÁVEIS E TABELAS (.data) USADAS AQUI:
#   modo_atual: MODO_AQUA / MODO_BITFALL / MODO_BOUNCE
#   bx_raq_x: x da raquete
#   bx_raq_w: largura da raquete
#   bx_raq_cor: cor da raquete
#   bx_dir: 0 = coelho olhando para a direita, 1 = esquerda
#   bx_cor_hud: cor do placar
#   bb_x: x de cada bola (até 7)
#   bb_y: y de cada bola
#   bb_dx: velocidade horizontal de cada bola (±1 ou ±2)
#   bb_dy: velocidade vertical de cada bola (-1 sobe, 1 desce)
#   bb_num: bolas em jogo
#   bb_cont_fase: quadros até a próxima bola (ou até a vitória)
#   bb_pontos: pontuação do Bunny Bounce
#   bb_cont_5s: quadros até o próximo bônus de 5 s
#   bb_hud_desenhado: número de bolas desenhado no HUD (-1 = redesenhar)
#   bb_redesenha: 1 = alguma bola encostou no coelho/raquete: redesenhar o jogador no fim do quadro
#   bb_chao_cor: areia rastelada: cor de cada linha (176..183)
#   bb_cor_estrela: cor de cada estrela no céu do jardim
#   bb_ceu: cor de cada linha do céu do jardim zen (0..175)
#   bb_objetos: objetos do jardim: sprite, x, y (0 = fim)
#   spr_bola_vermelha: SPRITE [BUNNY BOUNCE]: bola do Bunny Bounce (também aparece no menu de
#                      modos)
#   spr_mini_bola: SPRITE [BUNNY BOUNCE]: mini-bola do HUD: bola em jogo
#   spr_mini_vazia: SPRITE [BUNNY BOUNCE]: mini-bola do HUD: bola que ainda vai aparecer
#   bb_morro_claro: linha do topo do morro claro em cada coluna
#   bb_morro_escuro: linha do topo do morro escuro em cada coluna
# =====================================================================================
bb_inicio:
	li $sp, 0x7FFFEFFC
	li $t0, MODO_BOUNCE
	sw $t0, modo_atual
	li $t0, 124
	sw $t0, bb_x
	li $t0, 135
	sw $t0, bb_y
	li $t0, 1
	sw $t0, bb_dx
	li $t0, -1
	sw $t0, bb_dy
	li $t0, 1
	sw $t0, bb_num
	li $t0, BB_FRAMES_1
	sw $t0, bb_cont_fase
	sw $zero, bb_pontos
	li $t0, 167
	sw $t0, bb_cont_5s
	li $t0, -1
	sw $t0, bb_hud_desenhado
	sw $zero, bb_redesenha
	li $t0, 113
	sw $t0, bx_raq_x
	li $t0, BB_RAQ_W
	sw $t0, bx_raq_w
	li $t0, BB_COR_RAQ
	sw $t0, bx_raq_cor
	sw $zero, bx_dir
	li $t0, BB_COR_HUD
	sw $t0, bx_cor_hud
	jal bb_montar_cenario
	jal bx_copiar_fundo
	jal bx_desenhar_jogador
	jal bx_simbolo_pausa
	lw $a0, bb_x
	lw $a1, bb_y
	la $a2, spr_bola_vermelha
	li $a3, 0
	jal bx_sprite

bb_loop:
	jal bx_inicio_quadro
	lw $t0, bb_cont_fase
	blez $t0, bb_tenta_dup
	addi $t0, $t0, -1
	sw $t0, bb_cont_fase
	bgtz $t0, bb_sem_dup
bb_tenta_dup:
	lw $t1, bb_num
	bge $t1, BB_MAX_BOLAS, bb_vitoria
	jal bb_criar_bola
	beqz $v0, bb_sem_dup
	li $t0, BB_FRAMES_F
	sw $t0, bb_cont_fase
bb_sem_dup:
	li $s2, 0
bb_bolas:
	lw $s3, bb_num
	sll $s3, $s3, 2
	bge $s2, $s3, bb_bolas_fim
	move $a3, $s2
	jal bb_atualizar_bola
	addi $s2, $s2, 4
	j bb_bolas
bb_bolas_fim:
	lw $t0, bb_redesenha
	beqz $t0, bb_hud
	sw $zero, bb_redesenha
	jal bx_desenhar_jogador
bb_hud:
	jal bb_hud_bolas
	jal bb_desenhar_tempo
	lw $t0, bb_cont_5s
	addi $t0, $t0, -1
	bgtz $t0, bb_salva_5s
	lw $t1, bb_pontos
	addi $t1, $t1, 5
	sw $t1, bb_pontos
	li $t0, 167
bb_salva_5s:
	sw $t0, bb_cont_5s
	lw $a0, bb_pontos
	jal bx_placar
	jal bx_esperar_quadro
	lui $t0, 0xFFFF
	lw $t1, 0($t0)
	andi $t1, $t1, 1
	beqz $t1, bb_loop
	lw $t2, 4($t0)
	beq $t2, 100, bb_direita
	beq $t2, 97, bb_esquerda
	beq $t2, 112, bb_pausa
	beq $t2, 80, bb_pausa
	j bb_loop
bb_direita:
	jal bb_passo
	jal bx_mover
	j bb_loop
bb_esquerda:
	jal bb_passo
	sub $a0, $zero, $a0
	jal bx_mover
	j bb_loop
bb_pausa:
	jal pausar
	j bb_loop
bb_vitoria:
	j tela_vitoria

bb_perdeu:
	j tela_derrota

bb_passo:
	lw $t0, bb_num
	addi $t0, $t0, -1
	li $t1, BB_EXTRA
	mul $t0, $t0, $t1
	addi $a0, $t0, BB_PASSO
	jr $ra

bb_atualizar_bola:
	addi $sp, $sp, -16
	sw $ra, 0($sp)
	sw $a3, 4($sp)
	lw $t0, bb_x($a3)
	lw $t1, bb_y($a3)
	lw $t2, bb_dx($a3)
	lw $t3, bb_dy($a3)
	sw $t0, 8($sp)
	sw $t1, 12($sp)
	add $t5, $t0, $t2
	add $t6, $t1, $t3
	blez $t3, bbb_semraq
	bne $t6, BB_Y_RAQ, bbb_semraq
	move $t9, $t5
	bgez $t9, bbb_x1
	li $t9, 0
bbb_x1:
	ble $t9, BB_XMAX, bbb_x2
	li $t9, BB_XMAX
bbb_x2:
	lw $t7, bx_raq_x
	addi $t8, $t9, 8
	blt $t8, $t7, bbb_semraq
	addi $t8, $t7, BB_RAQ_W
	bge $t9, $t8, bbb_semraq
	li $t3, -1
	lw $t4, bb_pontos
	addi $t4, $t4, 1
	sw $t4, bb_pontos
	addi $t9, $t9, 4
	addi $t8, $t7, BB_T1
	blt $t9, $t8, bbb_raqesq
	addi $t8, $t7, BB_T2
	bge $t9, $t8, bbb_raqdir
	j bbb_raqfim
bbb_raqesq:
	li $t2, -1
	j bbb_raqfim
bbb_raqdir:
	li $t2, 1
bbb_raqfim:
	jal bb_sortearmag
	add $t5, $t0, $t2
	add $t6, $t1, $t3
bbb_semraq:
	bgez $t5, bbb_pdir
	li $t2, 1
	jal bb_sortearmag
	add $t5, $t0, $t2
	j bbb_teto
bbb_pdir:
	ble $t5, BB_XMAX, bbb_teto
	li $t2, -1
	jal bb_sortearmag
	add $t5, $t0, $t2
bbb_teto:
	bge $t6, BB_TOPO, bbb_lim
	li $t3, 1
	add $t6, $t1, $t3
	jal bb_sortearmag
	add $t5, $t0, $t2
bbb_lim:
	bgez $t5, bbb_lim2
	li $t5, 0
bbb_lim2:
	ble $t5, BB_XMAX, bbb_chao
	li $t5, BB_XMAX
bbb_chao:
	bgt $t6, BB_Y_CHAO, bb_perdeu
	lw $a3, 4($sp)
	sw $t5, bb_x($a3)
	sw $t6, bb_y($a3)
	sw $t2, bb_dx($a3)
	sw $t3, bb_dy($a3)
	addi $t7, $t6, 8
	blt $t7, BX_RAQ_Y, bbb_desenha
	li $t7, 1
	sw $t7, bb_redesenha
bbb_desenha:
	lw $a0, 8($sp)
	lw $a1, 12($sp)
	move $a2, $t5
	move $a3, $t6
	jal bx_apagar_dif
	lw $a3, 4($sp)
	lw $a0, bb_x($a3)
	lw $a1, bb_y($a3)
	la $a2, spr_bola_vermelha
	li $a3, 0
	jal bx_sprite
	lw $ra, 0($sp)
	addi $sp, $sp, 16
	jr $ra

bx_apagar_dif:
	addi $sp, $sp, -20
	sw $ra, 0($sp)
	sw $a0, 4($sp)
	sw $a1, 8($sp)
	sw $a2, 12($sp)
	sw $a3, 16($sp)
	sub $t0, $a3, $a1
	beqz $t0, bad_lados
	bgtz $t0, bad_desceu
	add $a1, $a3, 9
	sub $a3, $zero, $t0
	li $a2, 9
	jal bx_restaurar
	j bad_lados
bad_desceu:
	move $a3, $t0
	li $a2, 9
	jal bx_restaurar
bad_lados:
	lw $t0, 8($sp)
	lw $t1, 16($sp)
	move $a1, $t0
	bge $t0, $t1, bad_y0
	move $a1, $t1
bad_y0:
	sub $t2, $t1, $t0
	bgez $t2, bad_abs
	sub $t2, $zero, $t2
bad_abs:
	li $a3, 9
	sub $a3, $a3, $t2
	lw $t3, 4($sp)
	lw $t4, 12($sp)
	sub $t5, $t4, $t3
	beqz $t5, bad_fim
	bgtz $t5, bad_direita
	addi $a0, $t4, 9
	sub $a2, $zero, $t5
	jal bx_restaurar
	j bad_fim
bad_direita:
	move $a0, $t3
	move $a2, $t5
	jal bx_restaurar
bad_fim:
	lw $ra, 0($sp)
	addi $sp, $sp, 20
	jr $ra

bb_sortearmag:
	li $v0, 42
	li $a0, 0
	li $a1, 3
	syscall
	li $v1, 1
	bnez $a0, bbs_magok
	li $v1, 2
bbs_magok:
	bgtz $t2, bbs_sinalok
	sub $v1, $zero, $v1
bbs_sinalok:
	move $t2, $v1
	jr $ra

bb_criar_bola:
	lw $t0, bb_num
	sll $t0, $t0, 2
	li $t1, 0
	li $t8, -1
	li $t9, 0
bcb_i:
	bge $t1, $t0, bcb_escolhe
	lw $t3, bb_y($t1)
	lw $t4, bb_dy($t1)
	addi $t2, $t3, BB_FASE_SOBE
	blez $t4, bcb_fi_ok
	li $t2, BB_YMAX
	sub $t2, $t2, $t3
bcb_fi_ok:
	li $t5, BB_PERIODO
	li $t6, 0
bcb_j:
	bge $t6, $t0, bcb_jfim
	beq $t6, $t1, bcb_jprox
	lw $t3, bb_y($t6)
	lw $t4, bb_dy($t6)
	addi $t7, $t3, BB_FASE_SOBE
	blez $t4, bcb_fj_ok
	li $t7, BB_YMAX
	sub $t7, $t7, $t3
bcb_fj_ok:
	sub $t7, $t7, $t2
	bgez $t7, bcb_dist_ok
	addi $t7, $t7, BB_PERIODO
bcb_dist_ok:
	beqz $t7, bcb_jprox
	bge $t7, $t5, bcb_jprox
	move $t5, $t7
bcb_jprox:
	addi $t6, $t6, 4
	j bcb_j
bcb_jfim:
	ble $t5, $t8, bcb_iprox
	move $t8, $t5
	move $t9, $t2
bcb_iprox:
	addi $t1, $t1, 4
	j bcb_i
bcb_escolhe:
	srl $t8, $t8, 1
	add $t9, $t9, $t8
	blt $t9, BB_PERIODO, bcb_fase_ok
	li $t4, BB_PERIODO
	sub $t9, $t9, $t4
bcb_fase_ok:
	bge $t9, BB_MEIO, bcb_cria
	li $v0, 0
	jr $ra
bcb_cria:
	li $t4, BB_FASE_SOBE
	sub $t9, $t9, $t4
	addi $t3, $t0, -4
	lw $t4, bb_x($t3)
	lw $t5, bb_dx($t3)
	sub $t5, $zero, $t5
	sw $t4, bb_x($t0)
	sw $t9, bb_y($t0)
	sw $t5, bb_dx($t0)
	li $t6, -1
	sw $t6, bb_dy($t0)
	lw $t1, bb_num
	addi $t1, $t1, 1
	sw $t1, bb_num
	li $v0, 1
	jr $ra

bb_hud_bolas:
	lw $t0, bb_num
	lw $t1, bb_hud_desenhado
	bne $t0, $t1, bhb_muda
	jr $ra
bhb_muda:
	addi $sp, $sp, -8
	sw $ra, 0($sp)
	sw $s0, 4($sp)
	sw $t0, bb_hud_desenhado
	li $s0, 0
bhb_loop:
	beq $s0, BB_MAX_BOLAS, bhb_fim
	li $a0, 7
	mul $a0, $s0, $a0
	addi $a0, $a0, 3
	li $a1, 3
	la $a2, spr_mini_bola
	lw $t0, bb_num
	blt $s0, $t0, bhb_des
	la $a2, spr_mini_vazia
bhb_des:
	li $a3, 0
	jal bx_sprite
	addi $s0, $s0, 1
	j bhb_loop
bhb_fim:
	lw $ra, 0($sp)
	lw $s0, 4($sp)
	addi $sp, $sp, 8
	jr $ra

bb_desenhar_tempo:
	addi $sp, $sp, -8
	sw $ra, 0($sp)
	sw $s0, 4($sp)
	lw $t0, bb_cont_fase
	li $t1, 3
	mul $t0, $t0, $t1
	li $t1, 100
	div $t0, $t1
	mflo $t0
	li $t1, 10
	div $t0, $t1
	mflo $a0
	mfhi $s0
	li $a1, 124
	jal bx_digito
	move $a0, $s0
	li $a1, 128
	jal bx_digito
	lw $ra, 0($sp)
	lw $s0, 4($sp)
	addi $sp, $sp, 8
	jr $ra

bb_montar_cenario:
	addi $sp, $sp, -8
	sw $ra, 0($sp)
	sw $s0, 4($sp)
	la $a0, bb_ceu
	jal bx_ceu
	la $a0, bb_cor_estrela
	la $a1, bb_cor_estrela
	li $a2, 4
	jal bx_estrelas
	la $a0, bb_morro_claro
	li $a1, BB_COR_MORRO_CLARO
	jal bx_perfil
	la $a0, bb_morro_escuro
	li $a1, BB_COR_MORRO_ESCURO
	jal bx_perfil
	li $t0, FUNDO_BASE
	li $t1, 180224
	add $t0, $t0, $t1
	li $t1, 0
bbmc_lin:
	sll $t2, $t1, 2
	lw $t2, bb_chao_cor($t2)
	li $t3, 0
bbmc_col:
	move $t4, $t2
	beq $t1, 3, bbmc_risco
	beq $t1, 5, bbmc_risco
	beq $t1, 7, bbmc_risco
	j bbmc_pinta
bbmc_risco:
	li $t5, 29
	mul $t5, $t1, $t5
	add $t5, $t5, $t3
	li $t6, 53
	div $t5, $t6
	mfhi $t5
	bge $t5, 2, bbmc_pinta
	li $t4, BB_COR_RISCO
bbmc_pinta:
	sw $t4, 0($t0)
	addi $t0, $t0, 4
	addi $t3, $t3, 1
	blt $t3, 256, bbmc_col
	addi $t1, $t1, 1
	blt $t1, 8, bbmc_lin
	la $s0, bb_objetos
bbmc_obj:
	lw $a2, 0($s0)
	beqz $a2, bbmc_fim
	lw $a0, 4($s0)
	lw $a1, 8($s0)
	jal bx_carimbar
	addi $s0, $s0, 12
	j bbmc_obj
bbmc_fim:
	lw $ra, 0($sp)
	lw $s0, 4($sp)
	addi $sp, $sp, 8
	jr $ra

