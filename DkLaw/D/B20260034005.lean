import DkLaw.Basic

namespace DkLaw.D.B20260034005
open DkLaw

def law : Law :=
  ⟨"B20260034005", "/eli/lta/2026/340", "BEKH",
   "Bekendtgørelse om afskæring af klageadgang for visse afgørelser i ansættelses- og personalesager for folkekirkens præster og provster", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "3", 2⟩, ⟨"§ 3", "3", 3⟩, ⟨"§ 3", "4", 1⟩, ⟨"§ 3", "4", 2⟩, ⟨"§ 3", "4", 3⟩, ⟨"§ 3", "4", 4⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 3", "§ 3, stk. 2", "stk_out_of_range"⟩, ⟨"§ 3", "§ 3, stk. 3", "stk_out_of_range"⟩, ⟨"§ 3", "§ 4, stk. 2", "stk_out_of_range"⟩, ⟨"§ 3", "§ 4, stk. 3", "stk_out_of_range"⟩, ⟨"§ 3", "§ 4, stk. 4", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260034005
