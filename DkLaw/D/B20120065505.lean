import DkLaw.Basic

namespace DkLaw.D.B20120065505
open DkLaw

def law : Law :=
  ⟨"B20120065505", "/eli/lta/2012/655", "BEKH",
   "Bekendtgørelse om energimærkning m.v. af nye person- og varebiler", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 4, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 4, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 5", "1", 1⟩, ⟨"§ 4, stk. 1", "4", 2⟩, ⟨"§ 4, stk. 1", "4", 3⟩, ⟨"§ 7, stk. 1", "2", 0⟩, ⟨"§ 7, stk. 2", "5", 0⟩, ⟨"§ 7, stk. 3", "3", 0⟩, ⟨"§ 7, stk. 4", "4", 0⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 11, stk. 1", "6", 0⟩, ⟨"§ 11, stk. 1", "7", 0⟩, ⟨"§ 13, stk. 1", "4", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20120065505
