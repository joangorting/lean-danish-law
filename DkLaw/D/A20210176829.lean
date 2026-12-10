import DkLaw.Basic

namespace DkLaw.D.A20210176829
open DkLaw

def law : Law :=
  ⟨"A20210176829", "/eli/lta/2021/1768", "LBKH",
   "Bekendtgørelse af lov om Det Økonomiske Råd og Det Miljøøkonomiske Råd", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "1 a" ⟨"active", 1, []⟩ (.node .leaf "2" ⟨"active", 5, []⟩ .leaf)) "3" ⟨"active", 7, []⟩ (.node (.node .leaf "3 a" ⟨"active", 1, []⟩ .leaf) "3 b" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 5", "2", 3⟩, ⟨"§ 2, stk. 5", "2", 4⟩, ⟨"§ 3 a", "3", 5⟩, ⟨"§ 3 b", "3", 7⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20210176829
