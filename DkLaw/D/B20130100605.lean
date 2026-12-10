import DkLaw.Basic

namespace DkLaw.D.B20130100605
open DkLaw

def law : Law :=
  ⟨"B20130100605", "/eli/lta/2013/1006", "BEKH",
   "Bekendtgørelse om fravigelser fra lov om søfarendes ansættelsesforhold m.v. for fiskeskibe", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 4, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "2", 0⟩, ⟨"§ 1", "11", 0⟩, ⟨"§ 11", "1", 2⟩, ⟨"§ 11", "3", 3⟩, ⟨"§ 11", "3", 4⟩, ⟨"§ 11", "4", 2⟩, ⟨"§ 11", "6", 1⟩, ⟨"§ 11", "6", 2⟩, ⟨"§ 11", "6", 3⟩, ⟨"§ 11", "6", 4⟩, ⟨"§ 11", "7", 1⟩, ⟨"§ 11", "39", 0⟩, ⟨"§ 11", "8", 0⟩, ⟨"§ 11", "10 a", 1⟩, ⟨"§ 11", "10 a", 2⟩, ⟨"§ 11", "14", 1⟩, ⟨"§ 11", "15", 0⟩, ⟨"§ 11", "18 a", 0⟩, ⟨"§ 11", "18 b", 0⟩, ⟨"§ 11", "18 c", 0⟩, ⟨"§ 11", "18 d", 0⟩, ⟨"§ 11", "21", 0⟩, ⟨"§ 11", "22", 0⟩, ⟨"§ 11", "24", 0⟩, ⟨"§ 11", "26", 0⟩, ⟨"§ 11", "27", 0⟩, ⟨"§ 11", "3", 0⟩, ⟨"§ 11", "28", 0⟩, ⟨"§ 11", "29", 0⟩, ⟨"§ 11", "30", 0⟩, ⟨"§ 11", "35", 0⟩, ⟨"§ 11", "40", 0⟩, ⟨"§ 11", "41", 0⟩, ⟨"§ 11", "4", 0⟩, ⟨"§ 11", "6", 0⟩, ⟨"§ 11", "31", 0⟩, ⟨"§ 11", "32", 0⟩, ⟨"§ 11", "34", 0⟩, ⟨"§ 11", "33", 0⟩, ⟨"§ 11", "55", 1⟩, ⟨"§ 11", "7", 0⟩, ⟨"§ 11", "55", 2⟩, ⟨"§ 11", "57", 0⟩, ⟨"§ 11", "61", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 11", "§ 1, stk. 2", "stk_out_of_range"⟩, ⟨"§ 11", "§ 3, stk. 3", "stk_out_of_range"⟩, ⟨"§ 11", "§ 3, stk. 4", "stk_out_of_range"⟩, ⟨"§ 11", "§ 4, stk. 2", "stk_out_of_range"⟩, ⟨"§ 11", "§ 6, stk. 2", "stk_out_of_range"⟩, ⟨"§ 11", "§ 6, stk. 3", "stk_out_of_range"⟩, ⟨"§ 11", "§ 6, stk. 4", "stk_out_of_range"⟩, ⟨"§ 11", "§ 39", "missing_para"⟩, ⟨"§ 11", "§ 10 a", "missing_para"⟩, ⟨"§ 11", "§ 10 a", "missing_para"⟩, ⟨"§ 11", "§ 14", "missing_para"⟩, ⟨"§ 11", "§ 15", "missing_para"⟩, ⟨"§ 11", "§ 18 a", "missing_para"⟩, ⟨"§ 11", "§ 18 b", "missing_para"⟩, ⟨"§ 11", "§ 18 c", "missing_para"⟩, ⟨"§ 11", "§ 18 d", "missing_para"⟩, ⟨"§ 11", "§ 21", "missing_para"⟩, ⟨"§ 11", "§ 22", "missing_para"⟩, ⟨"§ 11", "§ 24", "missing_para"⟩, ⟨"§ 11", "§ 26", "missing_para"⟩, ⟨"§ 11", "§ 27", "missing_para"⟩, ⟨"§ 11", "§ 28", "missing_para"⟩, ⟨"§ 11", "§ 29", "missing_para"⟩, ⟨"§ 11", "§ 30", "missing_para"⟩, ⟨"§ 11", "§ 35", "missing_para"⟩, ⟨"§ 11", "§ 40", "missing_para"⟩, ⟨"§ 11", "§ 41", "missing_para"⟩, ⟨"§ 11", "§ 31", "missing_para"⟩, ⟨"§ 11", "§ 32", "missing_para"⟩, ⟨"§ 11", "§ 34", "missing_para"⟩, ⟨"§ 11", "§ 33", "missing_para"⟩, ⟨"§ 11", "§ 55", "missing_para"⟩, ⟨"§ 11", "§ 55", "missing_para"⟩, ⟨"§ 11", "§ 57", "missing_para"⟩, ⟨"§ 11", "§ 61", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20130100605
