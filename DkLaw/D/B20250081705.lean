import DkLaw.Basic

namespace DkLaw.D.B20250081705
open DkLaw

def law : Law :=
  ⟨"B20250081705", "/eli/lta/2025/817", "BEKH",
   "Bekendtgørelse om konvertering af realkreditlån i støttet byggeri", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 4, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 3, []⟩ .leaf) "15" ⟨"active", 2, []⟩ (.node .leaf "16" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 4, []⟩ (.node .leaf "5" ⟨"active", 8, []⟩ .leaf)) "6" ⟨"active", 4, []⟩ (.node (.node .leaf "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 1⟩, ⟨"§ 2, stk. 2", "1", 1⟩, ⟨"§ 4, stk. 1", "1", 1⟩, ⟨"§ 4, stk. 2", "1", 1⟩, ⟨"§ 4, stk. 3", "1", 1⟩, ⟨"§ 4, stk. 4", "1", 1⟩, ⟨"§ 5, stk. 4", "1", 1⟩, ⟨"§ 5, stk. 6", "5", 3⟩, ⟨"§ 5, stk. 7", "1", 1⟩, ⟨"§ 5, stk. 8", "1", 1⟩, ⟨"§ 6, stk. 1", "1", 1⟩, ⟨"§ 7, stk. 1", "1", 1⟩, ⟨"§ 7, stk. 4", "7", 2⟩, ⟨"§ 8", "1", 1⟩, ⟨"§ 12, stk. 1", "5", 0⟩, ⟨"§ 12, stk. 1", "10", 0⟩, ⟨"§ 12, stk. 1", "12", 2⟩, ⟨"§ 12, stk. 1", "12", 3⟩, ⟨"§ 12, stk. 1", "12", 4⟩, ⟨"§ 12, stk. 2", "5", 0⟩, ⟨"§ 12, stk. 3", "5", 0⟩, ⟨"§ 12, stk. 4", "5", 0⟩, ⟨"§ 12, stk. 4", "91", 0⟩, ⟨"§ 13", "14", 0⟩, ⟨"§ 14, stk. 1", "1", 1⟩, ⟨"§ 15, stk. 2", "6", 0⟩, ⟨"§ 15, stk. 2", "7", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 12, stk. 4", "§ 91", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250081705
