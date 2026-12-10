import DkLaw.Basic

namespace DkLaw.D.A20130053229
open DkLaw

def law : Law :=
  ⟨"A20130053229", "/eli/lta/2013/532", "LBKH",
   "Bekendtgørelse af lov om sygehusvæsenets deltagelse i uddannelse inden for kliniske fag ved det lægevidenskabelige studium m.v.", "Lægeuddannelsesloven",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "2 a" ⟨"repealed", 0, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20130053229
