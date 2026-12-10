import DkLaw.Basic

namespace DkLaw.D.B20230166405
open DkLaw

def law : Law :=
  ⟨"B20230166405", "/eli/lta/2023/1664", "BEKH",
   "Bekendtgørelse om indbetaling af ATP-bidrag ved udbetaling af dagpenge efter lov om sygedagpenge og efter barselsloven", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 5", "1", 1⟩, ⟨"§ 1, stk. 5", "1", 3⟩, ⟨"§ 1, stk. 5", "1", 4⟩, ⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 3", "1", 2⟩, ⟨"§ 4, stk. 1", "1", 3⟩, ⟨"§ 5", "1", 2⟩, ⟨"§ 6", "5", 0⟩, ⟨"§ 7, stk. 1", "1", 3⟩, ⟨"§ 8", "7", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230166405
