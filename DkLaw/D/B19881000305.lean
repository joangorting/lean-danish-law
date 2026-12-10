import DkLaw.Basic

namespace DkLaw.D.B19881000305
open DkLaw

def law : Law :=
  ⟨"B19881000305", "/eli/retsinfo/1988/10003", "BEKH",
   "Bekendtgørelse om mærkning med nettomængde af færdigpakninger af vaske- og rengøringsmidler, pudse- og poleremidler, husholdningskemikalier, malevarer, strikkegarn og vat (* 1) (nettomængdebekendtgøre", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 4, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 1⟩, ⟨"§ 4, stk. 4", "4", 1⟩, ⟨"§ 6, stk. 2", "1", 1⟩, ⟨"§ 6, stk. 2", "4", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19881000305
