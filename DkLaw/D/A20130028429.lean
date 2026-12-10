import DkLaw.Basic

namespace DkLaw.D.A20130028429
open DkLaw

def law : Law :=
  ⟨"A20130028429", "/eli/lta/2013/284", "LBKH",
   "Bekendtgørelse af lov om erstatning til tilskadekomne værnepligtige m.fl.", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "1 a" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 4, []⟩ (.node .leaf "8" ⟨"active", 8, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1 a, stk. 1", "1", 1⟩, ⟨"§ 1 a, stk. 2", "1 a", 1⟩, ⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 2, stk. 2", "1", 0⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 5, stk. 1", "1", 0⟩, ⟨"§ 7, stk. 4", "7", 3⟩, ⟨"§ 8, stk. 5", "8", 1⟩, ⟨"§ 8, stk. 5", "8", 2⟩, ⟨"§ 8, stk. 5", "8", 3⟩, ⟨"§ 8, stk. 5", "8", 4⟩, ⟨"§ 8, stk. 6", "8", 1⟩, ⟨"§ 8, stk. 6", "8", 2⟩, ⟨"§ 8, stk. 6", "8", 3⟩, ⟨"§ 8, stk. 6", "8", 4⟩, ⟨"§ 8, stk. 8", "8", 7⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20130028429
