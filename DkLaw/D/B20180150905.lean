import DkLaw.Basic

namespace DkLaw.D.B20180150905
open DkLaw

def law : Law :=
  ⟨"B20180150905", "/eli/lta/2018/1509", "BEKH",
   "Bekendtgørelse om energi- og miljøkrav til taxier m.v.", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 4", "1", 1⟩, ⟨"§ 4", "1", 2⟩, ⟨"§ 4", "6", 0⟩, ⟨"§ 6", "4", 0⟩, ⟨"§ 6", "5", 0⟩, ⟨"§ 7, stk. 2", "1", 1⟩, ⟨"§ 7, stk. 2", "1", 2⟩, ⟨"§ 8, stk. 1", "1", 1⟩, ⟨"§ 8, stk. 1", "1", 2⟩, ⟨"§ 8, stk. 2", "1", 1⟩, ⟨"§ 8, stk. 2", "1", 2⟩, ⟨"§ 10", "4", 0⟩, ⟨"§ 10", "5", 0⟩, ⟨"§ 10", "7", 0⟩, ⟨"§ 10", "8", 0⟩, ⟨"§ 12, stk. 1", "1", 1⟩, ⟨"§ 12, stk. 1", "1", 2⟩, ⟨"§ 12, stk. 2", "1", 1⟩, ⟨"§ 12, stk. 2", "1", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20180150905
