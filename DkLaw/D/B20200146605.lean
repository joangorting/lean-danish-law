import DkLaw.Basic

namespace DkLaw.D.B20200146605
open DkLaw

def law : Law :=
  ⟨"B20200146605", "/eli/lta/2020/1466", "BEKH",
   "Bekendtgørelse om biologiske agenser og arbejdsmiljø på luftfartsområdet", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 6, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 3", "6", 0⟩, ⟨"§ 3, stk. 3", "10", 0⟩, ⟨"§ 4", "1", 3⟩, ⟨"§ 4", "3", 0⟩, ⟨"§ 6, stk. 1", "3", 0⟩, ⟨"§ 8, stk. 2", "1", 2⟩, ⟨"§ 8, stk. 2", "3", 0⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 9, stk. 2", "1", 2⟩, ⟨"§ 9, stk. 2", "3", 0⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 11, stk. 1", "3", 0⟩, ⟨"§ 11, stk. 1", "10", 0⟩, ⟨"§ 11, stk. 2", "3", 0⟩, ⟨"§ 11, stk. 2", "5", 0⟩, ⟨"§ 11, stk. 2", "6", 0⟩, ⟨"§ 11, stk. 2", "10", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200146605
