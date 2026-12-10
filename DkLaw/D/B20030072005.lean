import DkLaw.Basic

namespace DkLaw.D.B20030072005
open DkLaw

def law : Law :=
  ⟨"B20030072005", "/eli/lta/2003/720", "BEKH",
   "Bekendtgørelse om forhøjelse af ansvars- og erstatningsgrænserne for olieforurening fra skibe", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "194", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1", "§ 194", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20030072005
