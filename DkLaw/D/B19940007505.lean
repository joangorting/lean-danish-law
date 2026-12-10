import DkLaw.Basic

namespace DkLaw.D.B19940007505
open DkLaw

def law : Law :=
  ⟨"B19940007505", "/eli/lta/1994/75", "BEKH",
   "Bekendtgørelse om færdsel mv. på Hald Sø", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 4, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ (.node .leaf "7" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 6", "2", 1⟩, ⟨"§ 6", "2", 3⟩, ⟨"§ 6", "3", 1⟩, ⟨"§ 6", "4", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19940007505
