import DkLaw.Basic

namespace DkLaw.D.A20100171129
open DkLaw

def law : Law :=
  ⟨"A20100171129", "/eli/lta/2010/1711", "LBKH",
   "Bekendtgørelse af lov om statsgaranti til lån til forsøgsbyggeri", "",
   (.node (.node (.node .leaf "1" ⟨"repealed", 0, []⟩ .leaf) "1 a" ⟨"active", 6, []⟩ (.node .leaf "2" ⟨"active", 2, []⟩ .leaf)) "3" ⟨"active", 2, []⟩ (.node (.node .leaf "4" ⟨"repealed", 0, []⟩ .leaf) "5" ⟨"active", 2, [2]⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1 a, stk. 1", "1 a", 2⟩, ⟨"§ 1 a, stk. 2", "1 a", 1⟩, ⟨"§ 1 a, stk. 4", "1 a", 1⟩, ⟨"§ 1 a, stk. 4", "1 a", 3⟩, ⟨"§ 1 a, stk. 6", "1 a", 1⟩, ⟨"§ 1 a, stk. 6", "1 a", 2⟩, ⟨"§ 1 a, stk. 6", "1 a", 3⟩, ⟨"§ 1 a, stk. 6", "1 a", 4⟩, ⟨"§ 1 a, stk. 6", "1 a", 5⟩, ⟨"§ 2, stk. 2", "2", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20100171129
