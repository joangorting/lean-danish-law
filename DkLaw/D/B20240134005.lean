import DkLaw.Basic

namespace DkLaw.D.B20240134005
open DkLaw

def law : Law :=
  ⟨"B20240134005", "/eli/lta/2024/1340", "BEKH",
   "Bekendtgørelse om regulering af beløb i henhold til dødsboskifteloven", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "18", 1⟩, ⟨"§ 2", "18", 52⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2", "§ 18", "missing_para"⟩, ⟨"§ 2", "§ 18", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240134005
