import DkLaw.Basic

namespace DkLaw.D.B20100145505
open DkLaw

def law : Law :=
  ⟨"B20100145505", "/eli/lta/2010/1455", "BEKH",
   "Bekendtgørelse om regulering pr. 1. januar 2011 af beløb i henhold til repatrieringsloven og Kosovonødloven", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "7", 2⟩, ⟨"§ 1", "7", 3⟩, ⟨"§ 1", "7", 4⟩, ⟨"§ 2", "15", 2⟩, ⟨"§ 2", "17", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1", "§ 7", "missing_para"⟩, ⟨"§ 1", "§ 7", "missing_para"⟩, ⟨"§ 1", "§ 7", "missing_para"⟩, ⟨"§ 2", "§ 15", "missing_para"⟩, ⟨"§ 2", "§ 17", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20100145505
