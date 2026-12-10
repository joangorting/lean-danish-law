import DkLaw.Basic

namespace DkLaw.D.A20180002929
open DkLaw

def law : Law :=
  ⟨"A20180002929", "/eli/lta/2018/29", "LBKH",
   "Bekendtgørelse af lov om fremskyndet tilbagebetaling af visse afgifter", "Fremskyndet tilbagebetalingsloven",
   (.node (.node (.node (.node .leaf "1" ⟨"repealed", 0, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 5, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "5 a" ⟨"repealed", 0, []⟩ .leaf) "5 b" ⟨"repealed", 0, []⟩ .leaf) "6" ⟨"active", 1, []⟩ (.node .leaf "7" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 3, stk. 1", "2", 0⟩, ⟨"§ 3, stk. 3", "2", 0⟩, ⟨"§ 3, stk. 4", "3", 3⟩, ⟨"§ 3, stk. 5", "2", 0⟩, ⟨"§ 4", "2", 0⟩, ⟨"§ 5, stk. 1", "2", 0⟩, ⟨"§ 5, stk. 3", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20180002929
