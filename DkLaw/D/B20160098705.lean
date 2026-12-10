import DkLaw.Basic

namespace DkLaw.D.B20160098705
open DkLaw

def law : Law :=
  ⟨"B20160098705", "/eli/lta/2016/987", "BEKH",
   "Bekendtgørelse om sanktion til medlemmer af en arbejdsløshedskasse", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 6, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 5, []⟩ (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 4", "2", 0⟩, ⟨"§ 1, stk. 4", "7", 0⟩, ⟨"§ 1, stk. 5", "65 a", 5⟩, ⟨"§ 2, stk. 1", "5", 0⟩, ⟨"§ 2, stk. 5", "4", 0⟩, ⟨"§ 2, stk. 5", "6", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 5", "5", 1⟩, ⟨"§ 5, stk. 5", "5", 2⟩, ⟨"§ 5, stk. 5", "5", 3⟩, ⟨"§ 5, stk. 5", "5", 4⟩, ⟨"§ 5, stk. 5", "5", 5⟩, ⟨"§ 9, stk. 2", "5", 4⟩, ⟨"§ 9, stk. 2", "6", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1, stk. 5", "§ 65 a", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20160098705
