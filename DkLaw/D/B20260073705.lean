import DkLaw.Basic

namespace DkLaw.D.B20260073705
open DkLaw

def law : Law :=
  ⟨"B20260073705", "/eli/lta/2026/737", "BEKH",
   "Bekendtgørelse om tilskud til midlertidig nedsættelse af huslejen i almene familieboliger til boligsøgende med et akut boligbehov og en lav betalingsevne", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 4, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf))) "3" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 6, []⟩ .leaf) "9" ⟨"active", 4, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 0⟩, ⟨"§ 3, stk. 1", "2", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 1", "3", 1⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5", "2", 0⟩, ⟨"§ 6", "5", 0⟩, ⟨"§ 7", "4", 0⟩, ⟨"§ 8, stk. 1", "5", 0⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 8, stk. 4", "61 a", 1⟩, ⟨"§ 8, stk. 4", "61 b", 0⟩, ⟨"§ 8, stk. 4", "8", 1⟩, ⟨"§ 8, stk. 5", "8", 1⟩, ⟨"§ 9, stk. 3", "9", 2⟩, ⟨"§ 9, stk. 4", "9", 2⟩, ⟨"§ 11, stk. 1", "5", 0⟩, ⟨"§ 11, stk. 2", "8", 1⟩, ⟨"§ 11, stk. 3", "11", 1⟩, ⟨"§ 11, stk. 3", "11", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 8, stk. 4", "§ 61 a", "missing_para"⟩, ⟨"§ 8, stk. 4", "§ 61 b", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260073705
