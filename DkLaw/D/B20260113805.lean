import DkLaw.Basic

namespace DkLaw.D.B20260113805
open DkLaw

def law : Law :=
  ⟨"B20260113805", "/eli/lta/2026/1138", "BEKH",
   "Bekendtgørelse om finansiering af driften af kvalitetskontrol, undersøgelser, Revisornævnet samt hvidvasktilsyn med revisorer og revisionsvirksomheder", "",
   (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 5, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "1", 1⟩, ⟨"§ 3, stk. 1", "1", 2⟩, ⟨"§ 3, stk. 1", "1", 3⟩, ⟨"§ 3, stk. 1", "1", 4⟩, ⟨"§ 3, stk. 2", "1", 1⟩, ⟨"§ 3, stk. 2", "1", 2⟩, ⟨"§ 3, stk. 2", "1", 3⟩, ⟨"§ 3, stk. 2", "1", 4⟩, ⟨"§ 3, stk. 3", "1", 1⟩, ⟨"§ 3, stk. 3", "1", 2⟩, ⟨"§ 3, stk. 3", "1", 3⟩, ⟨"§ 3, stk. 3", "1", 4⟩, ⟨"§ 3, stk. 3", "1", 5⟩, ⟨"§ 3, stk. 5", "3", 1⟩, ⟨"§ 3, stk. 5", "3", 2⟩, ⟨"§ 3, stk. 5", "3", 3⟩, ⟨"§ 3, stk. 5", "3", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260113805
