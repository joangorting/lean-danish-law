import DkLaw.Basic

namespace DkLaw.D.A20130028229
open DkLaw

def law : Law :=
  ⟨"A20130028229", "/eli/lta/2013/282", "LBKH",
   "Bekendtgørelse af lov om tillæg til lov nr. 475 af 1. oktober 1945 om erstatning til besættelsestidens ofre", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "56", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1", "§ 56", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20130028229
