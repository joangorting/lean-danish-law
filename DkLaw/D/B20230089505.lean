import DkLaw.Basic

namespace DkLaw.D.B20230089505
open DkLaw

def law : Law :=
  ⟨"B20230089505", "/eli/lta/2023/895", "BEKH",
   "Bekendtgørelse om trafiksikkerhedsrevision af naturnationalparker og andre områder", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "2", 1⟩, ⟨"§ 2, stk. 2", "8", 0⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 6", "1", 0⟩, ⟨"§ 6", "2", 0⟩, ⟨"§ 6", "7", 0⟩, ⟨"§ 6", "8", 0⟩, ⟨"§ 9, stk. 1", "7", 0⟩, ⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 9, stk. 1", "4", 0⟩, ⟨"§ 10, stk. 2", "10", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230089505
