import DkLaw.Basic

namespace DkLaw.D.B20250083205
open DkLaw

def law : Law :=
  ⟨"B20250083205", "/eli/lta/2025/832", "BEKH",
   "Bekendtgørelse om nedsættelse af boligstøtten som følge af boligstøtteloftet efter § 25 b i lov om aktiv socialpolitik", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf)) "3" ⟨"active", 6, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 2, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "16", 1⟩, ⟨"§ 2, stk. 3", "16", 2⟩, ⟨"§ 3, stk. 2", "2", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 4", "3", 2⟩, ⟨"§ 5, stk. 1", "3", 2⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 6, stk. 1", "3", 2⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 7, stk. 1", "3", 4⟩, ⟨"§ 7, stk. 1", "3", 5⟩, ⟨"§ 9, stk. 1", "2", 0⟩, ⟨"§ 9, stk. 1", "4", 0⟩, ⟨"§ 9, stk. 1", "5", 0⟩, ⟨"§ 9, stk. 1", "6", 0⟩, ⟨"§ 9, stk. 1", "7", 0⟩, ⟨"§ 9, stk. 2", "3", 2⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 10, stk. 2", "2", 0⟩, ⟨"§ 10, stk. 3", "25 b", 6⟩, ⟨"§ 11", "5", 0⟩, ⟨"§ 11", "7", 0⟩, ⟨"§ 13, stk. 3", "13", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2, stk. 1", "§ 16", "missing_para"⟩, ⟨"§ 2, stk. 3", "§ 16", "missing_para"⟩, ⟨"§ 10, stk. 3", "§ 25 b", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250083205
