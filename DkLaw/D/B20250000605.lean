import DkLaw.Basic

namespace DkLaw.D.B20250000605
open DkLaw

def law : Law :=
  ⟨"B20250000605", "/eli/lta/2025/6", "BEKH",
   "Bekendtgørelse om prøver for lærere, der er dimitteret fra Den Frie Lærerskole i Ollerup", "Ollerupprøven",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 2, []⟩ (.node .leaf "7" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "5", 2⟩, ⟨"§ 3, stk. 1", "2", 4⟩, ⟨"§ 3, stk. 1", "5", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 3, stk. 1", "§ 2, stk. 4", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250000605
