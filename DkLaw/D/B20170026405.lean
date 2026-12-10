import DkLaw.Basic

namespace DkLaw.D.B20170026405
open DkLaw

def law : Law :=
  ⟨"B20170026405", "/eli/lta/2017/264", "BEKH",
   "Bekendtgørelse for Grønland om opgørelse af det kombinerede kapitalbufferkrav, det maksimale udlodningsbeløb og indholdet af en kapitalbevaringsplan for visse finansielle virksomheder", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 5, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node .leaf "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node .leaf "8" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 0⟩, ⟨"§ 3, stk. 1", "3", 2⟩, ⟨"§ 3, stk. 1", "3", 3⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 1", "4", 3⟩, ⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 4, stk. 4", "4", 5⟩, ⟨"§ 6, stk. 1", "4", 2⟩, ⟨"§ 6, stk. 4", "6", 1⟩, ⟨"§ 7, stk. 1", "3", 1⟩, ⟨"§ 7, stk. 1", "3", 2⟩, ⟨"§ 7, stk. 1", "5", 0⟩, ⟨"§ 7, stk. 1", "6", 1⟩, ⟨"§ 7, stk. 1", "6", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20170026405
