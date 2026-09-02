local _G              = GLOBAL
local require         = _G.require
local resolvefilepath = _G.resolvefilepath

Assets =
{
    Asset("IMAGE", "images/inventoryimages/jes_inventoryimages.tex"),
    Asset("ATLAS", "images/inventoryimages/jes_inventoryimages.xml"),
    Asset("ATLAS_BUILD", "images/inventoryimages/jes_inventoryimages.xml", 256),
}

local JES_ICONS =
{
    "chesspiece_letter_a",
    "chesspiece_letter_a_moonglass",
    "chesspiece_letter_a_stone",

    "chesspiece_letter_b",
    "chesspiece_letter_b_moonglass",
    "chesspiece_letter_b_stone",

    "chesspiece_letter_c",
    "chesspiece_letter_c_moonglass",
    "chesspiece_letter_c_stone",

    "chesspiece_letter_d",
    "chesspiece_letter_d_moonglass",
    "chesspiece_letter_d_stone",

    "chesspiece_letter_e",
    "chesspiece_letter_e_moonglass",
    "chesspiece_letter_e_stone",

    "chesspiece_letter_f",
    "chesspiece_letter_f_moonglass",
    "chesspiece_letter_f_stone",

    "chesspiece_letter_g",
    "chesspiece_letter_g_moonglass",
    "chesspiece_letter_g_stone",

    "chesspiece_letter_h",
    "chesspiece_letter_h_moonglass",
    "chesspiece_letter_h_stone",

    "chesspiece_letter_i",
    "chesspiece_letter_i_moonglass",
    "chesspiece_letter_i_stone",

    "chesspiece_letter_j",
    "chesspiece_letter_j_moonglass",
    "chesspiece_letter_j_stone",

    "chesspiece_letter_k",
    "chesspiece_letter_k_moonglass",
    "chesspiece_letter_k_stone",

    "chesspiece_letter_l",
    "chesspiece_letter_l_moonglass",
    "chesspiece_letter_l_stone",

    "chesspiece_letter_m",
    "chesspiece_letter_m_moonglass",
    "chesspiece_letter_m_stone",

    "chesspiece_letter_n",
    "chesspiece_letter_n_moonglass",
    "chesspiece_letter_n_stone",

    "chesspiece_letter_o",
    "chesspiece_letter_o_moonglass",
    "chesspiece_letter_o_stone",

    "chesspiece_letter_p",
    "chesspiece_letter_p_moonglass",
    "chesspiece_letter_p_stone",

    "chesspiece_letter_q",
    "chesspiece_letter_q_moonglass",
    "chesspiece_letter_q_stone",

    "chesspiece_letter_r",
    "chesspiece_letter_r_moonglass",
    "chesspiece_letter_r_stone",

    "chesspiece_letter_s",
    "chesspiece_letter_s_moonglass",
    "chesspiece_letter_s_stone",

    "chesspiece_letter_t",
    "chesspiece_letter_t_moonglass",
    "chesspiece_letter_t_stone",

    "chesspiece_letter_u",
    "chesspiece_letter_u_moonglass",
    "chesspiece_letter_u_stone",

    "chesspiece_letter_v",
    "chesspiece_letter_v_moonglass",
    "chesspiece_letter_v_stone",

    "chesspiece_letter_w",
    "chesspiece_letter_w_moonglass",
    "chesspiece_letter_w_stone",

    "chesspiece_letter_x",
    "chesspiece_letter_x_moonglass",
    "chesspiece_letter_x_stone",

    "chesspiece_letter_y",
    "chesspiece_letter_y_moonglass",
    "chesspiece_letter_y_stone",

    "chesspiece_letter_z",
    "chesspiece_letter_z_moonglass",
    "chesspiece_letter_z_stone",

    "chesspiece_number_0",
    "chesspiece_number_0_moonglass",
    "chesspiece_number_0_stone",

    "chesspiece_number_1",
    "chesspiece_number_1_moonglass",
    "chesspiece_number_1_stone",

    "chesspiece_number_2",
    "chesspiece_number_2_moonglass",
    "chesspiece_number_2_stone",

    "chesspiece_number_3",
    "chesspiece_number_3_moonglass",
    "chesspiece_number_3_stone",

    "chesspiece_number_4",
    "chesspiece_number_4_moonglass",
    "chesspiece_number_4_stone",

    "chesspiece_number_5",
    "chesspiece_number_5_moonglass",
    "chesspiece_number_5_stone",

    "chesspiece_number_6",
    "chesspiece_number_6_moonglass",
    "chesspiece_number_6_stone",

    "chesspiece_number_7",
    "chesspiece_number_7_moonglass",
    "chesspiece_number_7_stone",

    "chesspiece_number_8",
    "chesspiece_number_8_moonglass",
    "chesspiece_number_8_stone",

    "chesspiece_number_9",
    "chesspiece_number_9_moonglass",
    "chesspiece_number_9_stone",

    "chesspiece_symbol_ampersand",
    "chesspiece_symbol_ampersand_moonglass",
    "chesspiece_symbol_ampersand_stone",

    "chesspiece_symbol_exclamation",
    "chesspiece_symbol_exclamation_moonglass",
    "chesspiece_symbol_exclamation_stone",

    "chesspiece_symbol_hash",
    "chesspiece_symbol_hash_moonglass",
    "chesspiece_symbol_hash_stone",

    "chesspiece_symbol_money",
    "chesspiece_symbol_money_moonglass",
    "chesspiece_symbol_money_stone",

    "chesspiece_symbol_percent",
    "chesspiece_symbol_percent_moonglass",
    "chesspiece_symbol_percent_stone",

    "chesspiece_symbol_question",
    "chesspiece_symbol_question_moonglass",
    "chesspiece_symbol_question_stone",

    "chesspiece_glommer",
    "chesspiece_glommer_moonglass",
    "chesspiece_glommer_stone",
    "chesspiece_glommer_sketch",

    "chesspiece_harp",
    "chesspiece_harp_moonglass",
    "chesspiece_harp_stone",
    "chesspiece_harp_sketch",

    "chesspiece_angel",
    "chesspiece_angel_moonglass",
    "chesspiece_angel_stone",
    "chesspiece_angel_sketch",

    "chesspiece_pillar",
    "chesspiece_pillar_moonglass",
    "chesspiece_pillar_stone",
    "chesspiece_pillar_sketch",

    "chesspiece_comedy",
    "chesspiece_comedy_moonglass",
    "chesspiece_comedy_stone",
    "chesspiece_comedy_sketch",

    "chesspiece_tragedy",
    "chesspiece_tragedy_moonglass",
    "chesspiece_tragedy_stone",
    "chesspiece_tragedy_sketch",

    "chesspiece_vase",
    "chesspiece_vase_moonglass",
    "chesspiece_vase_stone",
    "chesspiece_vase_sketch",

    "chesspiece_pawn2",
    "chesspiece_pawn2_moonglass",
    "chesspiece_pawn2_stone",
    "chesspiece_pawn2_sketch",

    "chesspiece_heart",
    "chesspiece_heart_moonglass",
    "chesspiece_heart_stone",
    "chesspiece_heart_sketch",

    "chesspiece_spike",
    "chesspiece_spike_moonglass",
    "chesspiece_spike_stone",
    "chesspiece_spike_sketch",

    "chesspiece_castle",
    "chesspiece_castle_moonglass",
    "chesspiece_castle_stone",
    "chesspiece_castle_sketch",

    "chesspiece_jawsbreaker",
    "chesspiece_jawsbreaker_moonglass",
    "chesspiece_jawsbreaker_stone",
    "chesspiece_jawsbreaker_sketch",

    "chesspiece_spiderqueen",
    "chesspiece_spiderqueen_moonglass",
    "chesspiece_spiderqueen_stone",
    "chesspiece_spiderqueen_sketch",

    "chesspiece_spat",
    "chesspiece_spat_moonglass",
    "chesspiece_spat_stone",
    "chesspiece_spat_sketch",

    "chesspiece_critters",
    "chesspiece_critters_moonglass",
    "chesspiece_critters_stone",
    "chesspiece_critters_sketch",

    "chesspiece_chester",
    "chesspiece_chester_moonglass",
    "chesspiece_chester_stone",
    "chesspiece_chester_sketch",

    "chesspiece_shadowchess",
    "chesspiece_shadowchess_moonglass",
    "chesspiece_shadowchess_stone",
    "chesspiece_shadowchess_sketch",
}

for k, v in pairs(JES_ICONS) do
    RegisterInventoryItemAtlas(resolvefilepath("images/inventoryimages/jes_inventoryimages.xml"), v..".tex")
    RegisterInventoryItemAtlas(resolvefilepath("images/inventoryimages/jes_inventoryimages.xml"), _G.hash(v..".tex"))
end