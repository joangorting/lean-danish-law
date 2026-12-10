import DkLaw.Basic

namespace DkLaw.D.B20220103705
open DkLaw

def law : Law :=
  ⟨"B20220103705", "/eli/lta/2022/1037", "BEKH",
   "Bekendtgørelse om kompetencekrav til ansatte, der yder investeringsrådgivning og formidler information om visse investeringsprodukter", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 3, []⟩ (.node .leaf "15" ⟨"active", 4, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 6, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 3, stk. 1", "1", 1⟩, ⟨"§ 3, stk. 1", "3", 2⟩, ⟨"§ 3, stk. 1", "3", 3⟩, ⟨"§ 3, stk. 1", "3", 4⟩, ⟨"§ 3, stk. 2", "1", 1⟩, ⟨"§ 3, stk. 3", "1", 1⟩, ⟨"§ 3, stk. 4", "1", 1⟩, ⟨"§ 3, stk. 6", "3", 1⟩, ⟨"§ 4", "3", 2⟩, ⟨"§ 4", "3", 3⟩, ⟨"§ 5", "4", 0⟩, ⟨"§ 5", "3", 4⟩, ⟨"§ 6", "4", 0⟩, ⟨"§ 6", "5", 0⟩, ⟨"§ 7, stk. 1", "8", 0⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 8, stk. 1", "7", 0⟩, ⟨"§ 8, stk. 1", "9", 1⟩, ⟨"§ 8, stk. 1", "10", 0⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 10", "9", 1⟩, ⟨"§ 11", "9", 0⟩, ⟨"§ 11", "10", 0⟩, ⟨"§ 12", "8", 0⟩, ⟨"§ 13", "3", 1⟩, ⟨"§ 13", "3", 2⟩, ⟨"§ 13", "4", 0⟩, ⟨"§ 13", "5", 0⟩, ⟨"§ 13", "7", 0⟩, ⟨"§ 14, stk. 1", "4", 0⟩, ⟨"§ 14, stk. 1", "5", 0⟩, ⟨"§ 14, stk. 1", "7", 0⟩, ⟨"§ 14, stk. 2", "13", 0⟩, ⟨"§ 15, stk. 2", "8", 0⟩, ⟨"§ 15, stk. 2", "11", 0⟩, ⟨"§ 15, stk. 4", "7", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220103705
