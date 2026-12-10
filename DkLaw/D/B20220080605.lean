import DkLaw.Basic

namespace DkLaw.D.B20220080605
open DkLaw

def law : Law :=
  ⟨"B20220080605", "/eli/lta/2022/806", "BEKH",
   "Bekendtgørelse om indberetning af dækningskrav, overdækningskrav og likviditetsbuffer", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 5, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 4, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "2 c", 1⟩, ⟨"§ 4, stk. 4", "4", 3⟩, ⟨"§ 6, stk. 2", "21", 3⟩, ⟨"§ 8, stk. 1", "2", 0⟩, ⟨"§ 8, stk. 1", "3", 1⟩, ⟨"§ 8, stk. 1", "4", 1⟩, ⟨"§ 8, stk. 1", "5", 1⟩, ⟨"§ 8, stk. 1", "6", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1", "§ 2 c", "missing_para"⟩, ⟨"§ 6, stk. 2", "§ 21", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220080605
