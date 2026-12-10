import DkLaw.Basic

namespace DkLaw.D.B20030047805
open DkLaw

def law : Law :=
  ⟨"B20030047805", "/eli/lta/2003/478", "BEKH",
   "Bekendtgørelse om arbejde i forbindelse med eksplosiv atmosfære", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf))) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 5, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 1", "4", 0⟩, ⟨"§ 4, stk. 1", "6", 0⟩, ⟨"§ 4, stk. 1", "6 a", 0⟩, ⟨"§ 5", "4", 3⟩, ⟨"§ 6", "4", 3⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 11, stk. 1", "4", 0⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 14, stk. 1", "4", 0⟩, ⟨"§ 14, stk. 1", "5", 0⟩, ⟨"§ 14, stk. 1", "6", 0⟩, ⟨"§ 14, stk. 1", "7", 0⟩, ⟨"§ 14, stk. 1", "8", 0⟩, ⟨"§ 14, stk. 1", "9", 0⟩, ⟨"§ 14, stk. 1", "10", 0⟩, ⟨"§ 14, stk. 1", "11", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 4, stk. 1", "§ 6 a", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20030047805
