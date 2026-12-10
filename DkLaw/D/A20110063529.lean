import DkLaw.Basic

namespace DkLaw.D.A20110063529
open DkLaw

def law : Law :=
  ⟨"A20110063529", "/eli/lta/2011/635", "LBKH",
   "Bekendtgørelse af lov om anvendelsen af visse af Den Europæiske Unions retsakter om økonomiske forbindelser til tredjelande m.v.", "Eksportkontrolloven",
   (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "1 a" ⟨"active", 5, []⟩ (.node .leaf "1 b" ⟨"active", 4, []⟩ .leaf)) "2" ⟨"active", 11, []⟩ (.node (.node .leaf "2 a" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1 a, stk. 1", "1 a", 2⟩, ⟨"§ 1 a, stk. 1", "1 a", 3⟩, ⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 2, stk. 2", "1", 0⟩, ⟨"§ 2, stk. 7", "1 a", 1⟩, ⟨"§ 2, stk. 8", "1 b", 1⟩, ⟨"§ 2, stk. 8", "1 b", 2⟩, ⟨"§ 2, stk. 10", "1 a", 0⟩, ⟨"§ 2, stk. 11", "1", 1⟩, ⟨"§ 2, stk. 11", "1 a", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20110063529
