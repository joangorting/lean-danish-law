import DkLaw.Basic

namespace DkLaw.D.A19860074529
open DkLaw

def law : Law :=
  ⟨"A19860074529", "/eli/lta/1986/745", "LBKH",
   "Bekendtgørelse af lov om tilvejebringelse af lokaler for Østre landsret, Sø- og handelsretten i København og Københavns byret m.m.", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 4, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 4, stk. 2", "9", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A19860074529
