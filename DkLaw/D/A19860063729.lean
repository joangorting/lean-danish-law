import DkLaw.Basic

namespace DkLaw.D.A19860063729
open DkLaw

def law : Law :=
  ⟨"A19860063729", "/eli/lta/1986/637", "LBKH",
   "Bekendtgørelse af lov om familiefideikommissers overgang til fri ejendom", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 2, []⟩ (.node .leaf "16" ⟨"active", 2, []⟩ .leaf))) "17" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "6", 0⟩, ⟨"§ 3, stk. 1", "6", 0⟩, ⟨"§ 3, stk. 2", "6", 3⟩, ⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 5", "4", 0⟩, ⟨"§ 6, stk. 1", "3", 0⟩, ⟨"§ 6, stk. 1", "8", 0⟩, ⟨"§ 6, stk. 3", "14", 0⟩, ⟨"§ 9", "3", 0⟩, ⟨"§ 9", "4", 0⟩, ⟨"§ 9", "6", 0⟩, ⟨"§ 10, stk. 1", "3", 0⟩, ⟨"§ 14", "6", 1⟩, ⟨"§ 14", "6", 3⟩, ⟨"§ 15, stk. 2", "6", 1⟩, ⟨"§ 15, stk. 2", "6", 3⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 11", "1", 0⟩, ⟨"§ 11", "3", 0⟩, ⟨"§ 11", "6", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A19860063729
