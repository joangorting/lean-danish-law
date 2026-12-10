import DkLaw.Basic

namespace DkLaw.D.A20140003129
open DkLaw

def law : Law :=
  ⟨"A20140003129", "/eli/lta/2014/31", "LBKH",
   "Bekendtgørelse af lov om litteratur", "Litteraturloven",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"repealed", 0, []⟩ .leaf) "3" ⟨"repealed", 0, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"repealed", 0, []⟩ (.node (.node (.node .leaf "6" ⟨"repealed", 0, []⟩ .leaf) "6 a" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node .leaf "8" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 6 a, stk. 1", "6 a", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20140003129
