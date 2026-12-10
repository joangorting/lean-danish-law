import DkLaw.Basic

namespace DkLaw.D.B20090076505
open DkLaw

def law : Law :=
  ⟨"B20090076505", "/eli/lta/2009/765", "BEKH",
   "Bekendtgørelse om teknisk forskrift om skibsberedskabsplaner ved forureningsulykker forårsaget af farlige eller giftige stoffer", "",
   (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 2, stk. 2", "1", 3⟩, ⟨"§ 3, stk. 1", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20090076505
