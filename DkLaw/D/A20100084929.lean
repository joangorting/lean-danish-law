import DkLaw.Basic

namespace DkLaw.D.A20100084929
open DkLaw

def law : Law :=
  ⟨"A20100084929", "/eli/lta/2010/849", "LBKH",
   "Bekendtgørelse af lov om bemyndigelse til optagelse af statslån", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 5, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "3 a" ⟨"repealed", 0, []⟩ .leaf)) "3 b" ⟨"repealed", 0, []⟩ (.node (.node .leaf "3 c" ⟨"repealed", 0, []⟩ .leaf) "3 d" ⟨"repealed", 0, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 2, stk. 5", "2", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20100084929
