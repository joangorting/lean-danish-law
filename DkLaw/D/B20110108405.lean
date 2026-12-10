import DkLaw.Basic

namespace DkLaw.D.B20110108405
open DkLaw

def law : Law :=
  ⟨"B20110108405", "/eli/lta/2011/1084", "BEKH",
   "Bekendtgørelse om teknisk forskrift om forholdsregler til forebyggelse af pirateri og væbnede overfald på danske skibe", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 4, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 5, []⟩ .leaf) "14" ⟨"active", 5, []⟩ (.node .leaf "15" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "2", 0⟩, ⟨"§ 4", "2", 0⟩, ⟨"§ 4", "3", 0⟩, ⟨"§ 5", "3", 0⟩, ⟨"§ 5", "4", 0⟩, ⟨"§ 6, stk. 1", "2", 0⟩, ⟨"§ 6, stk. 1", "5", 0⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 8", "2", 0⟩, ⟨"§ 8", "6", 0⟩, ⟨"§ 9", "6", 1⟩, ⟨"§ 10, stk. 3", "10", 2⟩, ⟨"§ 13, stk. 3", "13", 2⟩, ⟨"§ 14, stk. 2", "9", 2⟩, ⟨"§ 14, stk. 2", "9", 3⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 14, stk. 2", "§ 9, stk. 2", "stk_out_of_range"⟩, ⟨"§ 14, stk. 2", "§ 9, stk. 3", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20110108405
