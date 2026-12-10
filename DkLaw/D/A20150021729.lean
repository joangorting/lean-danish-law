import DkLaw.Basic

namespace DkLaw.D.A20150021729
open DkLaw

def law : Law :=
  ⟨"A20150021729", "/eli/lta/2015/217", "LBKH",
   "Bekendtgørelse af lov om Dansk Sprognævn", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "4" ⟨"active", 4, []⟩ .leaf) "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ .leaf) "8 a" ⟨"active", 2, []⟩ (.node (.node .leaf "8 b" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 1", "6", 0⟩, ⟨"§ 6, stk. 4", "4", 2⟩, ⟨"§ 8", "7", 1⟩, ⟨"§ 9, stk. 2", "6", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20150021729
