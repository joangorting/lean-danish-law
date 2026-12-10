import DkLaw.Basic

namespace DkLaw.D.B20060041105
open DkLaw

def law : Law :=
  ⟨"B20060041105", "/eli/lta/2006/411", "BEKH",
   "Bekendtgørelse om præsteembedernes faste ejendomme", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 7", "5", 1⟩, ⟨"§ 7", "6", 1⟩, ⟨"§ 8", "3", 1⟩, ⟨"§ 8", "4", 0⟩, ⟨"§ 8", "5", 0⟩, ⟨"§ 8", "6", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20060041105
