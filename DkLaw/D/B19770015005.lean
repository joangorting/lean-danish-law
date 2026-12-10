import DkLaw.Basic

namespace DkLaw.D.B19770015005
open DkLaw

def law : Law :=
  ⟨"B19770015005", "/eli/lta/1977/150", "BEKH",
   "Bekendtgørelse om opretholdelse af visse bekendtgørelser udstedt i henhold til tidligere færdselslovgivning. (* 1)", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "5", 0⟩, ⟨"§ 2", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1", "§ 5", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19770015005
