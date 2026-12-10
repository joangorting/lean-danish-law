import DkLaw.Basic

namespace DkLaw.D.B20190089705
open DkLaw

def law : Law :=
  ⟨"B20190089705", "/eli/lta/2019/897", "BEKH",
   "Bekendtgørelse om beregning af emissions- og indløsningspriser ved tegning og indløsning af andele i danske UCITS", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 5, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "6", 2⟩, ⟨"§ 2, stk. 1", "4", 0⟩, ⟨"§ 2, stk. 1", "5", 0⟩, ⟨"§ 2, stk. 1", "6", 0⟩, ⟨"§ 2, stk. 2", "5", 0⟩, ⟨"§ 2, stk. 2", "6", 0⟩, ⟨"§ 2, stk. 3", "4", 0⟩, ⟨"§ 6, stk. 2", "2", 4⟩, ⟨"§ 6, stk. 3", "2", 4⟩, ⟨"§ 6, stk. 4", "6", 2⟩, ⟨"§ 6, stk. 4", "6", 3⟩, ⟨"§ 7, stk. 1", "6", 0⟩, ⟨"§ 8", "2", 1⟩, ⟨"§ 8", "2", 2⟩, ⟨"§ 8", "2", 3⟩, ⟨"§ 8", "3", 0⟩, ⟨"§ 8", "7", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190089705
