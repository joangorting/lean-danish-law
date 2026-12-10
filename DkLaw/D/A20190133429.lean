import DkLaw.Basic

namespace DkLaw.D.A20190133429
open DkLaw

def law : Law :=
  ⟨"A20190133429", "/eli/lta/2019/1334", "LBKH",
   "Bekendtgørelse af lov om euforiserende stoffer", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 4, []⟩ .leaf) "2 a" ⟨"active", 1, []⟩ (.node .leaf "2 b" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 3, []⟩ (.node (.node .leaf "3 a" ⟨"active", 1, []⟩ .leaf) "3 b" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 2 a", "1", 0⟩, ⟨"§ 2 a", "2", 0⟩, ⟨"§ 3, stk. 1", "2", 0⟩, ⟨"§ 3, stk. 1", "2 a", 0⟩, ⟨"§ 3, stk. 2", "1", 0⟩, ⟨"§ 3, stk. 2", "2", 0⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 3 b, stk. 2", "3 b", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20190133429
