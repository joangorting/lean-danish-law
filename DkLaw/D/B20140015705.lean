import DkLaw.Basic

namespace DkLaw.D.B20140015705
open DkLaw

def law : Law :=
  ⟨"B20140015705", "/eli/lta/2014/157", "BEKH",
   "Bekendtgørelse for Færøerne om kompetencekrav til personer, der yder rådgivning om visse investeringsprodukter", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 7, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 5, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "4", 1⟩, ⟨"§ 3, stk. 1", "3", 2⟩, ⟨"§ 4, stk. 1", "4", 2⟩, ⟨"§ 4, stk. 1", "4", 3⟩, ⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 5", "4", 4⟩, ⟨"§ 5", "6", 0⟩, ⟨"§ 5", "3", 2⟩, ⟨"§ 6, stk. 1", "5", 0⟩, ⟨"§ 6, stk. 1", "6", 3⟩, ⟨"§ 6, stk. 1", "6", 5⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 6, stk. 6", "6", 3⟩, ⟨"§ 6, stk. 6", "6", 5⟩, ⟨"§ 7", "6", 0⟩, ⟨"§ 8, stk. 1", "3", 0⟩, ⟨"§ 8, stk. 1", "4", 1⟩, ⟨"§ 8, stk. 1", "5", 0⟩, ⟨"§ 9, stk. 2", "5", 0⟩, ⟨"§ 9, stk. 3", "4", 2⟩, ⟨"§ 9, stk. 3", "4", 3⟩, ⟨"§ 9, stk. 3", "4", 0⟩, ⟨"§ 9, stk. 4", "4", 4⟩, ⟨"§ 9, stk. 4", "5", 0⟩, ⟨"§ 9, stk. 5", "6", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 4, stk. 1", "§ 4, stk. 3", "stk_out_of_range"⟩, ⟨"§ 5", "§ 4, stk. 4", "stk_out_of_range"⟩, ⟨"§ 9, stk. 3", "§ 4, stk. 3", "stk_out_of_range"⟩, ⟨"§ 9, stk. 4", "§ 4, stk. 4", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20140015705
