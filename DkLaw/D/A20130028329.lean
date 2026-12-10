import DkLaw.Basic

namespace DkLaw.D.A20130028329
open DkLaw

def law : Law :=
  ⟨"A20130028329", "/eli/lta/2013/283", "LBKH",
   "Bekendtgørelse af lov om tillæg til lov om erstatning til besættelsestidens ofre", "Tillægsloven",
   (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "26", 4⟩, ⟨"§ 1, stk. 3", "3", 0⟩, ⟨"§ 5", "4", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1, stk. 1", "§ 26", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20130028329
